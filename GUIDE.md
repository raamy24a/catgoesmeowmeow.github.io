# Mettre le karaoké en ligne (gratuit, environ 15 minutes)

## 1. La base de données (scores et chansons partagés)
1. Créez un compte et un projet sur https://supabase.com (offre Free).
2. Ouvrez **SQL Editor**, collez tout le contenu de `supabase.sql`, cliquez sur **Run**.
3. Dans les réglages du projet, copiez l'**adresse du projet** (`https://xxxx.supabase.co`) et la clé **publishable** (ou **anon**).
   Ne copiez jamais la clé **secret** / **service_role**.
4. Ouvrez `index.html` avec le Bloc-notes, cherchez `SUPABASE_URL` et remplissez :

       const SUPABASE_URL='https://xxxx.supabase.co';
       const SUPABASE_CLE='votre-clé-publique';

## 2. Le site
1. Créez un compte sur https://github.com, puis un dépôt **public** (par exemple `karaoke`).
2. **Add file > Upload files** : déposez `index.html`, puis **Commit**.
3. **Settings > Pages** : Source « Deploy from a branch », branche `main`, dossier `/ (root)`, **Save**.
4. Après une ou deux minutes, l'adresse s'affiche (`https://votre-nom.github.io/karaoke/`).
   Envoyez-la à vos amis. Sur téléphone : menu du navigateur > « Ajouter à l'écran d'accueil ».

## À savoir
- Toute personne qui a l'adresse peut ajouter des scores, et ajouter ou remplacer des chansons.
- Un projet Supabase gratuit est mis en pause après une semaine sans activité : réactivez-le depuis le tableau de bord.
- Les chansons et scores créés en « mode local » ne sont pas transférés en ligne : redéposez les fichiers `.txt`.
- Pour essayer sur votre PC avant la mise en ligne : `index.html` et `lancer.bat` dans le même dossier.

## Multi (2 à 8 joueurs en ligne)
Aucun réglage de plus si Supabase est déjà configuré : le mode multi utilise le temps réel de Supabase (gratuit).
1. Onglet **Multi** : l'hôte clique sur « Créer un salon » et donne le code de 5 lettres à ses amis (jusqu'à 8 joueurs), qui le tape dans « Rejoindre ».
2. L'hôte choisit la chanson (de la bibliothèque, ou une démo), le mode et la difficulté. Chacun clique sur « Je suis prêt », puis l'hôte lance.
3. Coopération : chaque note compte pour le meilleur des deux (bonus de 10 % si les deux la réussissent). Compétition : chacun son score.
- Les parties multi ne sont pas enregistrées dans les classements.
- La chanson doit être dans la bibliothèque en ligne (pas un fichier local).
- Si la connexion échoue : dans Supabase, **Project Settings → Realtime settings**, vérifiez que l'accès public (« Allow public access ») est activé.
- Limites de l'offre gratuite : 100 messages par seconde et 200 connexions en même temps. À 5 joueurs ou plus, la voix des autres peut avoir jusqu'à 1 s de retard (pour rester sous la limite). L'hôte lance avec les joueurs prêts (2 minimum). En coopération, le bonus d'équipe demande au moins la moitié des joueurs en bonne justesse. Vérifie dans Supabase > Realtime > Settings que « Allow public access » est activé.
