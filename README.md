# BleuPlan — Groupe Bleu

Le site est servi par GitHub Pages. Les véhicules, services, maintenances et plannings sont synchronisés dans Supabase et ne sont accessibles qu'aux comptes autorisés.

Après connexion, le choix **Bus / Train / Bateau / Avion** ouvre l'activité souhaitée. Le planning bus existant reste inchangé. Train, Bateau et Avion ont chacun leurs propres véhicules/appareils, services préprogrammés et planning hebdomadaire, enregistrés séparément dans Supabase.

Chaque service Train, Bateau ou Avion peut aussi contenir un PDF (4 Mo maximum). Le fichier est synchronisé avec les autres données BleuPlan. Dans le planning, ouvre une mission issue du service pour afficher son document; le PDF ne s'affiche pas directement sur la grille.

Dans le planning Bus, le champ facultatif **Groupe de lignes** permet de réunir des services séparés sous un même intitulé. Par exemple, renseigne `Service combiné M1 S3 + M2 S2` pour chacune des deux lignes. Elles restent indépendantes et peuvent être affectées à des véhicules différents.

Les services Bus ont aussi un maximum d'affectations par jour et un calendrier de dates disponibles. Sans date cochée, le service est disponible tous les jours; une limite vide signifie sans limite quotidienne.

L’état du parc Bus est calculé pour aujourd’hui : une maintenance ou indisponibilité datée est prioritaire, puis une mission planifiée indique **En service**. Les périodes dont la date de fin est passée sont masquées de la liste des maintenances et ne changent plus l’état du véhicule.

## Première configuration

1. Dans Supabase, ouvre **SQL Editor**, colle le contenu de [`supabase-setup.sql`](supabase-setup.sql), puis clique **Run**.
2. Dans **Authentication → Providers → Email**, désactive **Allow new users to sign up**. Les visiteurs ne doivent pas pouvoir créer leur propre compte.
3. Dans **Authentication → Users**, clique **Add user** et crée ton adresse e-mail et ton mot de passe de connexion à BleuPlan.
4. Dans GitHub, ouvre **Settings → Pages**, sélectionne **GitHub Actions** comme source.
5. Attends que l’action **Publish BleuPlan** soit terminée. Le site sera disponible à l'adresse :
   `https://elouen06-12.github.io/bleuplan-groupe-bleu/`

Pour autoriser un autre membre de l'équipe, crée son compte depuis **Supabase → Authentication → Users → Add user**. N'active pas les inscriptions publiques. Toutes les personnes autorisées ont accès en modification aux données partagées.

## Sécurité

La clé `sb_publishable_...` intégrée au site est une clé publique destinée aux navigateurs. La table Supabase bloque les accès anonymes avec RLS. Ne publie jamais de clé `service_role` ou `sb_secret_...`.
