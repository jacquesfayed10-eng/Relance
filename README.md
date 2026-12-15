# Relance
Mini CRM mobile de prospection : portefeuille clients, réponses prêtes, relances WhatsApp.

## Mettre en ligne (GitHub Pages)
1. Créer un dépôt public et y déposer ces fichiers.
2. Settings > Pages > branche main.
3. Ouvrir l'adresse sur le téléphone, puis « Ajouter à l'écran d'accueil ».

## Principes
Contact seulement avec accord, STOP respecté (passer la fiche en « Ne plus contacter »), aucune fausse urgence.
Les données restent sur l'appareil.

## Activer les comptes et la sauvegarde cloud (Supabase)
1. Créer un projet gratuit sur supabase.com.
2. SQL Editor : coller le contenu de `supabase.sql`, puis Run.
3. Project Settings > API : copier « Project URL » et la clé « anon public ».
4. Les coller dans `config.js` (jamais la clé service_role), puis déposer le fichier sur GitHub.
5. Authentication > URL Configuration : mettre l'adresse GitHub Pages dans « Site URL ».
Chaque utilisateur ne voit que ses propres données (Row Level Security).
