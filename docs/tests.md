# Journal des tests manuels

## US-05 — Vérification des contraintes SQL

### Test 1 — Unicité de l'email

- **Objectif :** Vérifier qu'un email ne peut pas être utilisé par plusieurs adhérents.
- **Action :** Insérer un adhérent avec un email déjà existant.
- **Résultat attendu :** PostgreSQL refuse l'insertion.
- **Résultat obtenu :** Erreur `duplicate key value violates unique constraint "adherents_email_key"`.
- **Statut :** PASS

### Test 2 — Unicité de l'ISBN

- **Objectif :** Vérifier qu'un ISBN ne peut pas être utilisé par plusieurs ouvrages.
- **Action :** Insérer deux ouvrages avec le même ISBN.
- **Résultat attendu :** PostgreSQL refuse la deuxième insertion.
- **Résultat obtenu :** Erreur `duplicate key value violates unique constraint "ouvrages_isbn_key"`.
- **Statut :** PASS

### Test 3 — Contrainte CHECK

- **Objectif :** Vérifier que le nombre d'exemplaires ne peut pas être négatif.
- **Action :** Insérer un ouvrage avec `nombre_exemplaires = -1`.
- **Résultat attendu :** PostgreSQL refuse l'insertion.
- **Résultat obtenu :** Erreur `violates check constraint "ouvrages_nombre_exemplaires_check"`.
- **Statut :** PASS

### Test 4 — Valeurs DEFAULT

- **Objectif :** Vérifier les valeurs attribuées automatiquement.
- **Action :** Insérer un adhérent sans préciser `date_inscription` ni `statut`.
- **Résultat attendu :** La date du jour et le statut `actif` sont attribués automatiquement.
- **Résultat obtenu :** Les deux valeurs par défaut ont été correctement appliquées.
- **Statut :** PASS

### Test 5 — Suppression d'un adhérent

- **Objectif :** Vérifier qu'un adhérent ayant des prêts ne peut pas être supprimé.
- **Action :** Essayer de supprimer l'adhérent ayant `id_adherent = 1`.
- **Résultat attendu :** PostgreSQL refuse la suppression.
- **Résultat obtenu :** Erreur `violates foreign key constraint "prets_id_adherent_fkey"`.
- **Statut :** PASS