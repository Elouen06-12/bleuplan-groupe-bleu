# BleuPlan — Groupe Bleu

Le site est servi par GitHub Pages. Les véhicules, services, maintenances et plannings sont synchronisés dans Supabase et ne sont accessibles qu'aux comptes autorisés.

Après connexion, le choix **Bus / Train / Bateau / Avion** ouvre l'activité souhaitée. Le planning bus existant reste inchangé. Train, Bateau et Avion ont chacun leurs propres véhicules/appareils, services préprogrammés et planning hebdomadaire, enregistrés séparément dans Supabase.

Chaque service Train, Bateau ou Avion peut aussi contenir un PDF (4 Mo maximum). Le fichier est synchronisé avec les autres données BleuPlan. Dans le planning, ouvre une mission issue du service pour afficher son document; le PDF ne s'affiche pas directement sur la grille.

Les services Bus acceptent aussi un PDF facultatif (4 Mo maximum) depuis **+ Nouveau service** ou la modification d'un service. Ouvre ensuite une mission correspondante dans le planning et clique sur **Afficher le PDF** pour le consulter.

Dans le planning Bus, **+ Groupage** réunit plusieurs services séparés sous un même intitulé. Ils restent indépendants et peuvent être affectés à des véhicules différents.

Dans **Services préprogrammés** du Bus, **+ Nouveau service** ouvre le formulaire et **⚙ Paramètres du service** contient les jours habituels ainsi que le calendrier des exceptions : cliquer une date inverse la règle du jour, recliquer la rétablit. **+ Groupage** crée un groupe par secteur et nom puis permet d'y sélectionner plusieurs services; dans le planning ils restent déplaçables séparément.

Un service Bus peut aussi avoir un maximum d'affectations par jour; une limite vide signifie sans limite quotidienne.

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
