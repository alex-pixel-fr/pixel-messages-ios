# Pixel Messages iOS (AltStore / SideStore)

Coquille native iOS minimale (Swift, WKWebView plein écran) autour des
fichiers web testés de `~/workspace/pixel-messages-iphone/`, pour
installer la messagerie Wi-Fi/4G par pseudo @ sur iPhone via un store
alternatif. Aucun SMS, aucun Gemini, protocole et crypto inchangés
(`crypto.js` copié tel quel). Version 1.1 : PWA à jour du 22/12/2026 — photos, vocaux, emojis, nom et photo de profil, statuts Envoyé/Reçu/Vu, Paramètres avec changement de @ et de code, déconnexion. Permissions iOS micro/photos/caméra déclarées pour vocaux et photos. Version 3.24 (build 46, alignée Android 3.24/code 46) : appels audio WebRTC feat:7 (Web/ synchronisé, cache v32) — seuls un ami ou un contact accepté peuvent faire sonner, un inconnu ou un bloqué reste en silence, comme Android. WKWebView iOS 15+ fournit getUserMedia/RTCPeerConnection, permission micro accordée dans le délégué natif, lecture média inline + autoplay de l'audio distant activés ; à valider sur vrai iPhone (micro, audio, NAT sans TURN, pas de sonnerie appli fermée).

## Pourquoi un schéma custom

Les fichiers sont servis par `WKURLSchemeHandler` sous
`pixelmessages://localhost/…`. En `file://`, WKWebView n'offre pas un
contexte sécurisé fiable : `crypto.subtle` (WebCrypto, indispensable au
chiffrement de bout en bout) peut être absent et `localStorage`
capricieux. Un schéma custom avec hôte `localhost` est traité comme un
contexte sécurisé par WebKit (même principe que `capacitor://localhost`,
vérifié en pratique dans un simulateur iOS) : WebCrypto et localStorage
fonctionnent, origine stable entre lancements. Le schéma `https` ne peut
pas être intercepté dans WKWebView, d'où le schéma custom. Reste à
valider sur un vrai iPhone : `isSecureContext`, création de pseudo et
échange réel iPhone ↔ Android.

Adaptations web minimales par rapport à la PWA : pas de manifest, pas de
service worker ni de hint d'installation Safari quand
`window.__PIXEL_NATIVE__` est injecté par le natif, texte « données de
Safari » remplacé par « supprimer l'appli ».

## Compilation (Mac cloud gratuit)

La machine de build d'Alex est sous Linux, sans Xcode : aucun IPA ne peut
être compilé/signé ici. `.github/workflows/build-ipa.yml` compile sur un
runner `macos-14` GitHub Actions gratuit, sans signature
(`CODE_SIGNING_ALLOWED=NO`), emballe le `.app` en `PixelMessages.ipa`
(dossier `Payload/`) et le publie en artifact téléchargeable. La
signature se fait ensuite chez Alex, par AltStore/SideStore avec son
Apple ID gratuit. Aucun compte (GitHub, Apple, AltStore) n'a été créé.

Pour lancer : pousser ce dossier dans un dépôt GitHub, onglet Actions →
« Build IPA (non signé) » → Run workflow, puis télécharger l'artifact
`PixelMessages-ipa`.

## Installation chez Alex

Voir `README-ALTSTORE.md` (français simple, étapes exactes Windows).

## Source AltStore

`altstore-source.json` est prêt à héberger en https une fois l'IPA en
ligne ; les champs `A_REMPLACER` (URL IPA, taille, date, icône, URL de la
source) sont à compléter à ce moment-là.
