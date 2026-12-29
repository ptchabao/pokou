/* Pokou — comportements du site : menu mobile et inscription à la sortie officielle.
   L'inscription envoie { email, source } en JSON à l'adresse du formulaire (attribut action,
   /api/inscription par défaut). Voir README.md pour le branchement côté serveur. */
(function () {
  'use strict';

  /* Menu mobile */
  var bouton = document.querySelector('.bouton-menu');
  var menu = document.getElementById('menu');
  if (bouton && menu) {
    var fermer = function () {
      menu.classList.remove('ouverte');
      bouton.setAttribute('aria-expanded', 'false');
    };
    bouton.addEventListener('click', function () {
      var ouvert = menu.classList.toggle('ouverte');
      bouton.setAttribute('aria-expanded', ouvert ? 'true' : 'false');
    });
    menu.addEventListener('click', function (e) {
      if (e.target.tagName === 'A') fermer();
    });
    document.addEventListener('keydown', function (e) {
      if (e.key === 'Escape' && menu.classList.contains('ouverte')) { fermer(); bouton.focus(); }
    });
  }

  /* Inscription à la sortie officielle */
  var MOTIF = /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/;
  var blocs = document.querySelectorAll('[data-inscription]');

  function afficherMerci() {
    Array.prototype.forEach.call(blocs, function (b) {
      b.querySelector('form').hidden = true;
      b.querySelector('.mention').hidden = true;
      b.querySelector('.erreur').hidden = true;
      b.querySelector('.merci').hidden = false;
    });
  }

  try { if (localStorage.getItem('pokou-inscrit') === '1') afficherMerci(); } catch (e) { /* stockage indisponible */ }

  Array.prototype.forEach.call(blocs, function (bloc) {
    var form = bloc.querySelector('form');
    var champ = form.querySelector('input[type="email"]');
    var envoi = form.querySelector('button[type="submit"]');
    var erreur = bloc.querySelector('.erreur');

    function montrerErreur(texte) {
      erreur.textContent = texte;
      erreur.hidden = false;
      champ.setAttribute('aria-invalid', 'true');
      champ.focus();
    }

    champ.addEventListener('input', function () {
      erreur.hidden = true;
      champ.removeAttribute('aria-invalid');
    });

    form.addEventListener('submit', function (e) {
      e.preventDefault();
      var email = champ.value.trim();
      if (form.querySelector('[name="site_web"]').value) return; /* robot */
      if (!MOTIF.test(email)) {
        montrerErreur('Vérifie ton adresse e-mail, elle semble incomplète.');
        return;
      }
      envoi.disabled = true;
      envoi.textContent = 'Envoi…';
      fetch(form.getAttribute('action') || '/api/inscription', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json', 'Accept': 'application/json' },
        body: JSON.stringify({ email: email, source: form.querySelector('[name="source"]').value })
      }).then(function (r) {
        if (!r.ok) throw new Error('HTTP ' + r.status);
        try { localStorage.setItem('pokou-inscrit', '1'); } catch (err) { /* ignoré */ }
        afficherMerci();
      }).catch(function () {
        montrerErreur('L’inscription n’a pas marché. Réessaie dans un instant.');
      }).then(function () {
        envoi.disabled = false;
        envoi.textContent = 'Me prévenir';
      });
    });
  });
})();
