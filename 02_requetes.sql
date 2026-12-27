-- Requête 1 : Afficher tous les étudiants
SELECT * FROM Etudiants;

-- Requête 2 : Afficher uniquement les étudiants en filière Informatique
SELECT nom, prenom
FROM Etudiants
WHERE filiere = 'Informatique';

-- Requête 3 : Afficher le nom de l'étudiant avec sa matière et sa note (jointure)
SELECT e.nom, e.prenom, n.matiere, n.note
FROM Etudiants e
JOIN Notes n ON e.id_etudiant = n.id_etudiant;

-- Requête 4 : Afficher les notes de SQL de la meilleure à la moins bonne
SELECT e.nom, e.prenom, n.note
FROM Etudiants e
JOIN Notes n ON e.id_etudiant = n.id_etudiant
WHERE n.matiere = 'SQL'
ORDER BY n.note DESC;

-- Requête 5 : Calculer la moyenne générale des notes en SQL
SELECT AVG(note) AS moyenne_sql
FROM Notes
WHERE matiere = 'SQL';
