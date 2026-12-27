-- 1. Création de la table des étudiants
CREATE TABLE Etudiants (
    id_etudiant INT PRIMARY KEY,
    nom VARCHAR(50),
    prenom VARCHAR(50),
    filiere VARCHAR(50)
);

-- 2. Création de la table des notes
CREATE TABLE Notes (
    id_note INT PRIMARY KEY,
    id_etudiant INT,
    matiere VARCHAR(50),
    note DECIMAL(4,2),
    FOREIGN KEY (id_etudiant) REFERENCES Etudiants(id_etudiant)
);

-- 3. Ajout de quelques étudiants
INSERT INTO Etudiants (id_etudiant, nom, prenom, filiere) VALUES (1, 'Alami', 'Youssef', 'Informatique');
INSERT INTO Etudiants (id_etudiant, nom, prenom, filiere) VALUES (2, 'Bennani', 'Salma', 'Informatique');
INSERT INTO Etudiants (id_etudiant, nom, prenom, filiere) VALUES (3, 'Chraibi', 'Omar', 'Reseaux');
INSERT INTO Etudiants (id_etudiant, nom, prenom, filiere) VALUES (4, 'Idrissi', 'Lina', 'Reseaux');

-- 4. Ajout de quelques notes
INSERT INTO Notes (id_note, id_etudiant, matiere, note) VALUES (1, 1, 'SQL', 16.50);
INSERT INTO Notes (id_note, id_etudiant, matiere, note) VALUES (2, 1, 'Python', 14.00);
INSERT INTO Notes (id_note, id_etudiant, matiere, note) VALUES (3, 2, 'SQL', 18.00);
INSERT INTO Notes (id_note, id_etudiant, matiere, note) VALUES (4, 3, 'SQL', 12.50);
INSERT INTO Notes (id_note, id_etudiant, matiere, note) VALUES (5, 4, 'SQL', 15.00);
