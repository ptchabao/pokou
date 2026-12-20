"""Le processus `worker` : relais de l'outbox vers Kafka ET consommateur du
fan-out de la messagerie, dans la même boucle d'évènements.

    python -m app.workers.main

Le registre temps réel (Redis) est démarré ici : le fan-out publie aux
sockets des pods `web` par ce canal, il n'a lui-même aucune socket.
"""
import asyncio
import logging
import signal

from app.api.v1.messaging.ws import manager
from app.services.messaging.ws_registry import registry
from app.workers import fanout_consumer, outbox_relay


async def main() -> None:
    stop = asyncio.Event()
    loop = asyncio.get_running_loop()
    for sig in (signal.SIGTERM, signal.SIGINT):
        loop.add_signal_handler(sig, stop.set)
    await registry.start(manager.deliver_local)
    try:
        await asyncio.gather(outbox_relay.run(stop), fanout_consumer.run(stop))
    finally:
        await registry.stop()


if __name__ == "__main__":
    logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(name)s %(message)s")
    asyncio.run(main())
