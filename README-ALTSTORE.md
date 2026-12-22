# Pixel Messages sur iPhone avec AltStore (store alternatif)

C'est une vraie appli iPhone, installée avec **AltStore Classic**, le store
alternatif gratuit. Elle contient uniquement la messagerie **Wi-Fi / 4G**
par pseudo **@…**, compatible avec Pixel Messages sur Android. Pas de SMS.

## D'abord, le truc important

**Clique le lien de confirmation du serveur dans ta boîte Gmail.**
Tant que ce mail n'est pas validé, la création de ton pseudo sera refusée,
sur iPhone comme sur Android. Et fais-le vite : ta suppression automatique
met ce mail à la corbeille sous 24 h.

## Ce qu'il te faut

- Ton iPhone et un câble pour le brancher au PC.
- Un **PC Windows** (ou un Mac) sur le même Wi-Fi que l'iPhone.
- Ton **Apple ID** (celui de l'iPhone). C'est gratuit, pas besoin du
  compte développeur payant.
- Le fichier **PixelMessages.ipa** (Muse te le fournira une fois compilé
  sur le Mac cloud gratuit ; aucun IPA n'existe tant que cette compilation
  n'a pas tourné).

## Étape 1 — Préparer le PC (une seule fois)

1. Installe **iTunes** et **iCloud** depuis le site d'Apple
   (apple.com), **pas** depuis le Microsoft Store : AltStore ne sait pas
   utiliser les versions du Microsoft Store. Si tu les as déjà depuis le
   Microsoft Store, désinstalle-les d'abord.
2. Va sur **altstore.io**, télécharge **AltServer pour Windows**,
   décompresse et lance `Setup.exe`.
3. Lance AltServer **en tant qu'administrateur** (clic droit → Exécuter
   en tant qu'administrateur). Il se met dans la barre des tâches, près
   de l'horloge (petite flèche). Si Windows demande pour le pare-feu,
   autorise les réseaux privés.

## Étape 2 — Installer AltStore sur l'iPhone (une seule fois)

1. Branche l'iPhone au PC avec le câble, déverrouille-le, touche
   **Faire confiance** si l'iPhone le demande.
2. Ouvre **iTunes** sur le PC, clique sur l'icône de ton iPhone, coche
   **Synchroniser avec cet iPhone via Wi-Fi**, puis **Appliquer**.
   C'est ce qui permettra de renouveler l'appli sans câble ensuite.
3. Clique sur l'icône **AltServer** près de l'horloge →
   **Install AltStore** → ton iPhone.
4. Entre ton **Apple ID et son mot de passe**. Ils servent uniquement à
   créer ton certificat gratuit chez Apple. Ne les donne à personne
   d'autre, et Muse ne te les demandera jamais.
5. Sur l'iPhone : **Réglages → Général → VPN et gestion de l'appareil**,
   touche ton Apple ID, puis **Faire confiance**.
6. Si l'iPhone est sous iOS 16 ou plus : **Réglages → Confidentialité
   et sécurité → Mode développeur**, active-le, l'iPhone redémarre,
   confirme après le redémarrage. (L'option n'apparaît qu'après
   l'installation de la première appli AltStore.)
7. Laisse **Actualisation en arrière-plan** activée pour AltStore
   (**Réglages → Général → Actualisation en arrière-plan**) pour qu'il
   renouvelle tes applis tout seul.

## Étape 3 — Installer Pixel Messages

1. Mets le fichier **PixelMessages.ipa** sur ton iPhone ou ton PC
   (par exemple via Fichiers/iCloud Drive, ou en te l'envoyant).
2. Ouvre **AltStore** sur l'iPhone, onglet **Mes applis**, touche le
   **+** en haut, choisis **PixelMessages.ipa**.
   L'iPhone et le PC doivent être sur le même Wi-Fi, PC allumé avec
   AltServer lancé.
3. Ouvre **Pixel Messages** depuis ton écran d'accueil.
   Première fois : crée ton pseudo **@…** avec un code secret, puis
   rentre le **@** de la personne. Ensuite, juste le **@** de la
   personne. Si tu as déjà un pseudo, touche « J'ai déjà un pseudo ».

## La limite du compte gratuit (à connaître)

Apple limite les applis signées avec un Apple ID gratuit :

- **7 jours** : chaque appli expire après 7 jours si elle n'est pas
  renouvelée. AltStore la renouvelle tout seul quand ton iPhone est
  sur le même Wi-Fi que le PC allumé avec AltServer. Pense à laisser
  le PC allumé de temps en temps, ou renouvelle à la main dans
  AltStore → Mes applis → **Tout renouveler**.
  Si l'appli a expiré, ne la supprime pas : renouvelle-la, tes
  discussions sont toujours là. Supprimer l'appli efface tes données.
- **3 applis maximum** en même temps, et AltStore compte comme une
  des trois. Donc AltStore + Pixel Messages + 1 autre, pas plus.

## Alternative : SideStore

**SideStore** fait la même chose sans PC après l'installation, mais
l'installation de départ est plus compliquée (fichier d'appairage,
VPN local WireGuard à laisser actif). Les limites 7 jours / 3 applis
sont les mêmes. AltStore reste le plus simple avec ton PC Windows.

## Pourquoi pas l'App Store ou AltStore PAL ?

- **App Store / TestFlight** : il faut un compte développeur Apple
  payant (99 $/an) et la validation d'Apple. On n'en a pas.
- **AltStore PAL** : c'est la boutique alternative européenne qui
  s'installe sans PC et sans expiration, mais publier une appli dedans
  exige aussi le compte développeur payant et la notarisation Apple.
  Sans ce compte, impossible d'y mettre Pixel Messages.

Donc : AltStore Classic + ton Apple ID gratuit, c'est la voie gratuite.

## Limites de l'appli

- Texte, photos, vocaux et emojis, nom/photo de profil, Vu, paramètres et changement de @. Les vocaux AMR venus d'Android ne sont pas lus par iOS (bouton désactivé, dit dans l'appli). Notifications seulement appli ouverte, pas de push appli fermée.
- Pas de notification quand l'appli est fermée : les messages arrivent
  quand tu ouvres l'appli ou la discussion.
- Un message non lu peut disparaître du serveur après environ
  1 semaine, et 12 messages non lus maximum par personne.
- Messages chiffrés de bout en bout, mais pas faits pour les secrets
  très sensibles.
