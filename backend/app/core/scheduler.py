"""Tâches planifiées de Pokou.

Trois boucles, sur UNE seule instance à la fois (verrou distribué, voir
core/distributed_lock.py) :

- ménage des appels : clôt les appels abandonnés, purge les jetons d'action ;
- Pokou Business : remise des webhooks des bots, facturation mensuelle ;
- purge des statuts expirés (24 h) et de leurs médias orphelins ;
- purge des évènements de synchronisation de plus de 30 jours ;
- relecture des paiements PayGate encore en attente (toutes les 2 minutes).
- purge du journal des demandes de code de plus de 90 jours ;
- envoi des indicateurs agrégés à Mahizu (pilotage et alertes) : les heures
  terminées chaque heure, la veille à 00 h 15 UTC (Twilio à 2 h), et le
  rattrapage de ce qui manque sur 30 jours.
"""
import asyncio
import logging
from datetime import datetime

from app.core import distributed_lock
from app.core.database import SessionLocal
from app.core.instance import process_instance_id

logger = logging.getLogger(__name__)


class Scheduler:
    def __init__(self):
        # Qui tient le verrou : un identifiant par PROCESSUS. Deux workers
        # uvicorn sur la même machine sont deux candidats distincts.
        self._owner = process_instance_id()
        self.stop_event = asyncio.Event()
        self.tasks: list[asyncio.Task] = []

    #: Le verrou qui garantit qu'UNE seule instance ordonnance.
    #:
    #: Sa durée dépasse largement l'intervalle de renouvellement : le tenir
    #: doit être le cas normal pour l'instance ordonnanceur, et sa perte
    #: doit être détectée vite par les autres si elle meurt.
    LOCK_NAME = "scheduler"
    LOCK_TTL_SECONDS = 120
    LOCK_RENEW_SECONDS = 45

    async def start(self):
        """Démarre les boucles planifiées — sur UNE seule instance.

        L'instance qui n'obtient pas le verrou ne démarre RIEN et le guette :
        si l'ordonnanceur meurt, son verrou expire et une autre prend le
        relais en moins de deux minutes.
        """
        if self.tasks:
            return

        if not distributed_lock.acquire(self.LOCK_NAME, self.LOCK_TTL_SECONDS, self._owner):
            logger.info("[Scheduler] Une autre instance ordonnance — surveillance du verrou")
            self.stop_event.clear()
            self.tasks = [asyncio.create_task(self._wait_for_lock_loop())]
            return

        logger.info("[Scheduler] Verrou obtenu — cette instance ordonnance")
        self.stop_event.clear()
        self.tasks = [
            asyncio.create_task(self._renew_lock_loop()),
            asyncio.create_task(self._calls_housekeeping_loop()),
            asyncio.create_task(self._business_loop()),
            asyncio.create_task(self._pharmacy_subscription_reminders_loop()),
            asyncio.create_task(self._status_purge_loop()),
            asyncio.create_task(self._kory_reminders_loop()),
            asyncio.create_task(self._certified_reminders_loop()),
            asyncio.create_task(self._sync_events_purge_loop()),
            asyncio.create_task(self._honam_dossier_loop()),
            asyncio.create_task(self._assime_expiry_reminders_loop()),
            asyncio.create_task(self._paygate_reconcile_loop()),
            asyncio.create_task(self._otp_journal_purge_loop()),
            asyncio.create_task(self._mahizu_pilotage_loop()),
            asyncio.create_task(self._medecin_loop()),
        ]

    async def stop(self):
        if not self.tasks:
            return

        self.stop_event.set()
        for task in self.tasks:
            task.cancel()

        await asyncio.gather(*self.tasks, return_exceptions=True)
        self.tasks = []
        logger.info("[Scheduler] Arrêté")

    async def _renew_lock_loop(self):
        """Garde le verrou tant que cette instance vit.

        Sans renouvellement, le verrou expirerait au bout de deux minutes et
        une seconde instance démarrerait ses propres boucles — on aurait
        alors DEUX ordonnanceurs, exactement ce qu'on voulait éviter.
        """
        while not self.stop_event.is_set():
            await asyncio.sleep(self.LOCK_RENEW_SECONDS)
            # `acquire` échoue si le verrou est tenu par quelqu'un d'autre ;
            # on le repose pour prolonger le nôtre.
            distributed_lock.release(self.LOCK_NAME, self._owner)
            distributed_lock.acquire(
                self.LOCK_NAME, self.LOCK_TTL_SECONDS, self._owner
            )

    async def _wait_for_lock_loop(self):
        """Guette la mort de l'ordonnanceur.

        Sans cette veille, une instance qui démarre en second ne reprendrait
        jamais le relais : les tâches planifiées s'arrêteraient avec
        l'instance qui les tenait.
        """
        while not self.stop_event.is_set():
            await asyncio.sleep(self.LOCK_TTL_SECONDS // 2)
            if distributed_lock.acquire(
                self.LOCK_NAME, self.LOCK_TTL_SECONDS, self._owner
            ):
                logger.info("[Scheduler] Verrou repris — cette instance ordonnance")
                self.tasks = []
                await self.start()
                return

    async def _calls_housekeeping_loop(self):
        """Clôt les appels abandonnés et purge les jetons d'action périmés."""
        from app.services.calls import call_housekeeping

        while not self.stop_event.is_set():
            db = SessionLocal()
            try:
                call_housekeeping.run(db)
                await call_housekeeping.close_deserted_group_calls(db)
            except Exception as exc:
                logger.error("Calls housekeeping error: %s", str(exc), exc_info=True)
            finally:
                db.close()
            await self._sleep_interval(60)

    async def _business_loop(self):
        """Pokou Business : remet les webhooks des bots, et une fois l'heure
        émet les relevés postpayés et suspend les impayés.

        Toutes les 20 s pour les webhooks : un message reçu par un bot doit
        arriver chez le développeur en quelques secondes, pas à la prochaine
        heure. Le cycle de facturation, lui, n'a rien à faire plus souvent."""
        await self._sleep_interval(20)
        tours = 0
        while not self.stop_event.is_set():
            try:
                from app.services.business import billing, webhooks

                db = SessionLocal()
                try:
                    bilan = await asyncio.to_thread(webhooks.remettre_en_attente, db)
                    if any(bilan.values()):
                        logger.info("[BUSINESS] webhooks %s", bilan)
                    if tours % 180 == 0:
                        cycle = billing.cycle_mensuel(db)
                        db.commit()
                        if any(cycle.values()):
                            logger.info("[BUSINESS] facturation %s", cycle)
                finally:
                    db.close()
            except Exception as exc:
                logger.error("Business loop error: %s", str(exc), exc_info=True)
            tours += 1
            await self._sleep_interval(20)

    async def _pharmacy_subscription_reminders_loop(self):
        """Relance les officines à J-7/J-1, sans doublons entre passages."""
        while not self.stop_event.is_set():
            try:
                sent = await asyncio.to_thread(self._send_pharmacy_subscription_reminders)
                if any(sent.values()):
                    logger.info("[HONAM] relances abonnement %s", sent)
            except Exception as exc:
                logger.error("Pharmacy subscription reminder error: %s", str(exc), exc_info=True)
            await self._sleep_interval(60)

    def _send_pharmacy_subscription_reminders(self):
        from app.services.honam.subscription_reminders import send_due_subscription_reminders

        db = SessionLocal()
        try:
            return send_due_subscription_reminders(db)
        finally:
            db.close()

    async def _kory_reminders_loop(self):
        """Kory : rappels J−2, jour J et J+1 des cotisations (KOR-21), une
        fois par échéance et par étape — vérifiés toutes les 15 minutes."""
        await self._sleep_interval(120)
        while not self.stop_event.is_set():
            try:
                sent = await asyncio.to_thread(self._send_kory_reminders)
                if sent:
                    logger.info("[KORY] rappels de cotisation envoyés : %d", sent)
            except Exception as exc:
                logger.error("Kory reminders error: %s", str(exc), exc_info=True)
            await self._sleep_interval(900)

    def _send_kory_reminders(self) -> int:
        from app.services.kory.cotisation import send_due_reminders

        db = SessionLocal()
        try:
            return send_due_reminders(db)
        finally:
            db.close()

    async def _assime_expiry_reminders_loop(self):
        """Assimé : rappel « expire dans 3 jours » (ASM-10), une fois par
        échéance — vérifié toutes les heures."""
        await self._sleep_interval(300)
        while not self.stop_event.is_set():
            try:
                sent = await asyncio.to_thread(self._send_assime_expiry_reminders)
                if sent:
                    logger.info("[ASSIME] rappels d'expiration envoyés : %d", sent)
            except Exception as exc:
                logger.error("Assimé expiry reminders error: %s", str(exc), exc_info=True)
            await self._sleep_interval(3600)

    def _send_assime_expiry_reminders(self) -> int:
        from app.services.marketplace.listing_reminders import send_due_expiry_reminders

        db = SessionLocal()
        try:
            return send_due_expiry_reminders(db)
        finally:
            db.close()

    async def _paygate_reconcile_loop(self):
        """PayGate : relit les paiements encore « en cours » (moins de 24 h)
        toutes les 2 minutes — l'IPN n'est pas signée et peut se perdre ; la
        relecture fait foi (services/payments/checkout.reconcile_paygate)."""
        await self._sleep_interval(90)
        while not self.stop_event.is_set():
            try:
                counts = await asyncio.to_thread(self._reconcile_paygate)
                if counts.get("confirmed") or counts.get("failed"):
                    logger.info("[PAYGATE] relecture : %s", counts)
            except Exception as exc:
                logger.error("PayGate reconcile error: %s", str(exc), exc_info=True)
            await self._sleep_interval(120)

    def _reconcile_paygate(self) -> dict:
        from app.services.payments import checkout, paygate_client

        db = SessionLocal()
        try:
            if not paygate_client.provider.is_configured(db):
                return {}
            return checkout.reconcile_paygate(db)
        finally:
            db.close()

    async def _certified_reminders_loop(self):
        """Pokou certifié : fin d'essai à J-3, renouvellement à J-7 et J-1,
        badge en pause (CERT-03, CERT-18) — une fois par échéance."""
        await self._sleep_interval(150)
        while not self.stop_event.is_set():
            try:
                sent = await asyncio.to_thread(self._send_certified_reminders)
                if sent:
                    logger.info("[CERTIFIED] rappels envoyés : %s", sent)
            except Exception as exc:
                logger.error("Certified reminders error: %s", str(exc), exc_info=True)
            await self._sleep_interval(1800)

    def _send_certified_reminders(self):
        from app.services.certified.reminders import purge_identity_documents, send_due_certified_reminders

        db = SessionLocal()
        try:
            sent = send_due_certified_reminders(db)
            # Les pièces d'identité ne restent que 30 jours après la décision.
            purged = purge_identity_documents(db)
            if purged:
                sent = {**sent, "identity_purged": purged}
            return sent
        finally:
            db.close()

    async def _status_purge_loop(self):
        """Purge les statuts expirés (TTL 24 h), toutes les heures — premier
        passage 30 min après le démarrage."""
        await self._sleep_interval(1800)

        while not self.stop_event.is_set():
            try:
                from app.models import DirectMessage, Group, GroupMessage, Status, User
                from app.services.media.media_storage import delete_content

                db = SessionLocal()
                try:
                    expired = db.query(Status).filter(Status.expires_at < datetime.utcnow()).all()
                    purged = 0
                    for status_row in expired:
                        # La photo ET son extrait musical éventuel : deux blocs à libérer.
                        assets = [a for a in (status_row.media_asset, status_row.audio_asset) if a is not None]
                        db.delete(status_row)
                        db.commit()
                        purged += 1

                        for media_asset in assets:
                            # Le même média peut avoir été partagé ailleurs : on
                            # vérifie TOUTES les tables qui peuvent le référencer
                            # avant de le supprimer. Oublier les messages de
                            # groupe ou les avatars casserait une pièce jointe
                            # encore affichée.
                            referenced = (
                                db.query(DirectMessage)
                                .filter(DirectMessage.media_asset_id == media_asset.id)
                                .first()
                                or db.query(GroupMessage)
                                .filter(GroupMessage.media_asset_id == media_asset.id)
                                .first()
                                or db.query(Status)
                                .filter(
                                    (Status.media_asset_id == media_asset.id)
                                    | (Status.audio_asset_id == media_asset.id)
                                )
                                .first()
                                or db.query(User)
                                .filter(User.avatar_media_id == media_asset.id)
                                .first()
                                or db.query(Group)
                                .filter(Group.avatar_media_id == media_asset.id)
                                .first()
                            )
                            if referenced:
                                continue

                            # delete_content et non un unlink() : le contenu vit
                            # peut-être dans le stockage objet, où un unlink de
                            # chemin local ne supprimerait rien du tout.
                            delete_content(media_asset)
                            db.delete(media_asset)
                            db.commit()

                    if purged > 0:
                        logger.info("[STATUS_PURGE] %d statut(s) expiré(s) supprimé(s)", purged)
                finally:
                    db.close()
            except Exception as exc:
                logger.error("Status purge error: %s", str(exc), exc_info=True)

            await self._sleep_interval(3600)

    async def _honam_dossier_loop(self):
        """Dossiers Honam (HON-59, HON-60) : ferme ceux restés 30 jours sans
        réponse du candidat, et supprime les pièces dont la décision date de
        30 jours. Une fois par jour."""
        await self._sleep_interval(1800)
        while not self.stop_event.is_set():
            try:
                closed, purged = await asyncio.to_thread(self._run_honam_dossiers)
                if closed or purged:
                    logger.info("[HONAM_DOSSIERS] %d dossier(s) fermé(s), %d pièce(s) supprimée(s)", closed, purged)
            except Exception as exc:
                logger.error("Honam dossiers error: %s", str(exc), exc_info=True)
            await self._sleep_interval(24 * 3600)

    def _run_honam_dossiers(self) -> tuple:
        from app.services.honam import dossier

        db = SessionLocal()
        try:
            closed = dossier.close_expired(db)
            purged = dossier.purge_due(db)
            db.commit()
            return closed, purged
        finally:
            db.close()

    #: Intervalle entre deux purges des évènements de synchronisation.
    SYNC_PURGE_INTERVAL_SECONDS = 6 * 3600

    async def _sync_events_purge_loop(self):
        """Supprime les évènements de synchronisation de plus de
        SYNC_EVENT_RETENTION_DAYS jours, par lots (voir sync_purge)."""
        await self._sleep_interval(3600)
        while not self.stop_event.is_set():
            try:
                purged = await asyncio.to_thread(self._purge_sync_events)
                if purged:
                    logger.info("[SYNC_PURGE] %d évènement(s) purgé(s)", purged)
            except Exception as exc:
                logger.error("Sync events purge error: %s", str(exc), exc_info=True)
            await self._sleep_interval(self.SYNC_PURGE_INTERVAL_SECONDS)

    def _purge_sync_events(self) -> int:
        from app.services.messaging.sync_purge import purge_old_sync_events

        db = SessionLocal()
        try:
            return purge_old_sync_events(db)
        finally:
            db.close()

    #: Intervalle entre deux purges du journal des demandes de code.
    OTP_JOURNAL_PURGE_INTERVAL_SECONDS = 6 * 3600

    async def _otp_journal_purge_loop(self):
        """Supprime les lignes du journal des demandes de code de plus de
        90 jours (voir services/auth/otp_journal.py)."""
        await self._sleep_interval(1800)
        while not self.stop_event.is_set():
            try:
                purged = await asyncio.to_thread(self._purge_otp_journal)
                if purged:
                    logger.info("[OTP_JOURNAL_PURGE] %d demande(s) de code purgée(s)", purged)
            except Exception as exc:
                logger.error("OTP journal purge error: %s", str(exc), exc_info=True)
            await self._sleep_interval(self.OTP_JOURNAL_PURGE_INTERVAL_SECONDS)

    def _purge_otp_journal(self) -> int:
        from app.services.auth.otp_journal import purge_old

        db = SessionLocal()
        try:
            return purge_old(db)
        finally:
            db.close()

    async def _medecin_loop(self):
        """Honam Médecin : rappels des rendez-vous (la veille à 18 h, heure du
        cabinet, et 2 h avant), relances J-7/J-1 de l'abonnement du médecin,
        et purge des rendez-vous anciens — toutes les 5 minutes. Sans
        rendez-vous (service fermé), chaque tour ne lit que des tables vides."""
        await self._sleep_interval(200)
        tours = 0
        while not self.stop_event.is_set():
            try:
                sent = await asyncio.to_thread(self._run_medecin_jobs, tours % 72 == 0)
                if any(sent.values()):
                    logger.info("[MEDECIN] %s", sent)
            except Exception as exc:
                logger.error("Medecin jobs error: %s", str(exc), exc_info=True)
            tours += 1
            await self._sleep_interval(300)

    def _run_medecin_jobs(self, daily: bool) -> dict:
        from app.services.medecin import jobs

        db = SessionLocal()
        try:
            result = dict(jobs.send_due_reminders(db))
            if daily:
                # Toutes les 6 heures : relances d'abonnement et purge.
                result.update(jobs.send_subscription_reminders(db))
                result["purged"] = jobs.purge_old_appointments(db)
            return result
        finally:
            db.close()

    #: Le tour de l'envoi Mahizu. Chaque tour envoie ce qui est DÛ et manque
    #: encore : une heure part dans les 5 minutes qui suivent sa fin (+ 2 min
    #: de marge), la veille vers 00 h 15 UTC, Twilio vers 2 h UTC.
    MAHIZU_PILOTAGE_INTERVAL_SECONDS = 300

    async def _mahizu_pilotage_loop(self):
        """Indicateurs agrégés vers Mahizu (services/mahizu_pilotage/push.py).

        Sans clé : rien n'est tenté. Une panne de Mahizu est journalisée par
        push_due, qui ne lève jamais ; le tour suivant réessaie."""
        await self._sleep_interval(120)
        while not self.stop_event.is_set():
            try:
                result = await asyncio.to_thread(self._push_mahizu_pilotage)
                if result.get("rows"):
                    logger.info("[MAHIZU] %d ligne(s) envoyée(s)", result["rows"])
            except Exception as exc:
                logger.error("Mahizu pilotage error: %s", str(exc), exc_info=True)
            await self._sleep_interval(self.MAHIZU_PILOTAGE_INTERVAL_SECONDS)

    def _push_mahizu_pilotage(self) -> dict:
        from app.services.mahizu_pilotage import config as pilotage_config
        from app.services.mahizu_pilotage import push

        if not pilotage_config.load().enabled:
            return {"enabled": False}
        return push.run_locked(self._owner)

    # ── Helpers ───────────────────────────────────────────────────────────────

    async def _sleep_interval(self, seconds: float):
        try:
            await asyncio.wait_for(self.stop_event.wait(), timeout=seconds)
        except asyncio.TimeoutError:
            pass


scheduler = Scheduler()
