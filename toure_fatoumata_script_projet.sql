
-- Création de la Base REFUGE

CREATE DATABASE REFUGE;
USE REFUGE;

-- Création des tables

CREATE TABLE Animal (
    id_animal INT AUTO_INCREMENT PRIMARY KEY,
    espece VARCHAR(50) NOT NULL,
    race VARCHAR(50),
    nom VARCHAR(50),
    sexe ENUM('M','F') NOT NULL,
    date_naissance DATE,
    date_arrivee DATE NOT NULL
);

CREATE TABLE Soin (
    id_soin INT AUTO_INCREMENT PRIMARY KEY,
    date_soin DATE NOT NULL,
    type_soin VARCHAR(100) NOT NULL,
    commentaire TEXT,
    id_animal INT,
    id_personnel INT
);

CREATE TABLE Personnel (
    id_personnel INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    type_personnel ENUM('salarié','bénévole','vétérinaire') NOT NULL,
    date_embauche DATE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telephone VARCHAR(15) UNIQUE
);

CREATE TABLE Usager (
    id_usager INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telephone VARCHAR(15)
);

CREATE TABLE Visite (
    id_visite INT AUTO_INCREMENT PRIMARY KEY,
    date_visite DATETIME NOT NULL,
    duree DECIMAL(4,2) NOT NULL,
    commentaire TEXT,
    id_usager INT,
    id_personnel INT
);

CREATE TABLE Don (
    id_don INT AUTO_INCREMENT PRIMARY KEY,
    type_don ENUM('financier','matériel') NOT NULL,
    description TEXT NOT NULL,
    date_don DATE NOT NULL,
    id_usager INT
);

CREATE TABLE Adoption (
    id_adoption INT AUTO_INCREMENT PRIMARY KEY,
    date_ouverture DATE NOT NULL,
    statut ENUM('en cours','validée','annulée') NOT NULL,
    date_validation DATE,
    commentaire TEXT,
    id_animal INT,
    id_usager INT,
    id_personnel INT
);

CREATE TABLE Besoin (
    id_besoin INT AUTO_INCREMENT PRIMARY KEY,
    type_besoin VARCHAR(100) NOT NULL,
    frequence VARCHAR(50),
    description TEXT
);

-- Clés étrangères 

ALTER TABLE Soin
ADD CONSTRAINT fk_soin_animal
FOREIGN KEY (id_animal)
REFERENCES Animal(id_animal);

ALTER TABLE Soin
ADD CONSTRAINT fk_soin_personnel
FOREIGN KEY (id_personnel)
REFERENCES Personnel(id_personnel);

ALTER TABLE Visite
ADD CONSTRAINT fk_visite_usager
FOREIGN KEY (id_usager)
REFERENCES Usager(id_usager);

ALTER TABLE Visite
ADD CONSTRAINT fk_visite_personnel
FOREIGN KEY (id_personnel)
REFERENCES Personnel(id_personnel);

ALTER TABLE Adoption
ADD CONSTRAINT fk_adoption_animal
FOREIGN KEY (id_animal)
REFERENCES Animal(id_animal);

ALTER TABLE Adoption
ADD CONSTRAINT fk_adoption_usager
FOREIGN KEY (id_usager)
REFERENCES Usager(id_usager);

ALTER TABLE Adoption
ADD CONSTRAINT fk_adoption_personnel
FOREIGN KEY (id_personnel)
REFERENCES Personnel(id_personnel);

ALTER TABLE Don
ADD CONSTRAINT fk_don_usager
FOREIGN KEY (id_usager)
REFERENCES Usager(id_usager);

-- Table de jointure entre Animal et Besoin
CREATE TABLE Avoir (
    id_animal INT NOT NULL,
    id_besoin INT NOT NULL,
    PRIMARY KEY (id_animal, id_besoin),
    FOREIGN KEY (id_animal) REFERENCES Animal(id_animal),
    FOREIGN KEY (id_besoin) REFERENCES Besoin(id_besoin)
);

-- Table de jointure entre Visite et Animal
CREATE TABLE Visiter (
    id_visite INT NOT NULL,
    id_animal INT NOT NULL,
    PRIMARY KEY (id_visite, id_animal),
    FOREIGN KEY (id_visite) REFERENCES Visite(id_visite),
    FOREIGN KEY (id_animal) REFERENCES Animal(id_animal)
);


-- Remplissage dss tables

INSERT INTO Animal (espece, race, nom, sexe, date_naissance, date_arrivee)
VALUES
('Chien', 'Husky', 'Luna', 'F', '2021-05-12', '2024-11-15'),
('Chat', 'Siamois', 'Chloé', 'F', '2021-03-01', '2025-02-20'),
('Hamster', 'Syrien', 'Nina', 'F', '2023-01-01', '2025-03-05'),
('Chien', 'Bouledogue', 'Rocky', 'M', '2019-11-25', '2024-09-20'),
('Poisson', 'Poisson Rouge', 'Goldie', 'M', '2023-06-01', '2025-01-18'),
('Chat', 'Bengal', 'Léo', 'M', '2022-06-01', '2024-08-18'),
('Tortue', 'Tortue de Floride', 'Shelly', 'F', '2020-09-01', '2025-04-10'),
('Chien', 'Berger Allemand', 'Max', 'M', '2020-08-10', '2025-05-12'),
('Chat', 'Persan', 'Milo', 'M', '2020-07-01', '2024-12-03'),
('Chien', 'Beagle', 'Bella', 'F', '2022-01-01', '2025-01-28'),
('Chat', 'Maine Coon', 'Simba', 'M', '2021-12-01', '2024-10-22'),
('Chien', 'Border Collie', 'Toby', 'M', '2022-03-01', '2025-03-15'),
('Chat', 'Ragdoll', 'Lilly', 'F', '2022-05-01', '2024-11-26'),
('Chien', 'Golden Retriever', 'Charlie', 'M', '2020-11-01', '2025-02-07'),
('Chat', 'Sphynx', 'Maya', 'F', '2021-08-01', '2024-12-28');



INSERT INTO Personnel (nom, prenom, type_personnel, date_embauche, email, telephone)
VALUES
('Durand', 'Clara', 'salarié', '2021-03-15', 'clara.durand@refuge.com', '+33612345601'),
('Patel', 'Rahul', 'salarié', '2020-07-10', 'rahul.patel@refuge.com', '+33612345602'),
('Tanaka', 'Yuki', 'salarié', '2022-01-20', 'yuki.tanaka@refuge.com', '+33612345603'),
('TRA', 'Fatima', 'vétérinaire', '2019-05-05', 'fatima.tra@refuge.com', '+33612345604'),
('Gonzalez', 'Carlos', 'vétérinaire', '2020-11-12', 'carlos.gonzalez@refuge.com', '+33612345605'),
('Smith', 'Emily', 'vétérinaire', '2021-09-01', 'emily.smith@refuge.com', '+33612345606'),
('Zhang', 'Mei', 'bénévole', '2023-01-10', 'mei.zhang@refuge.com', '+33612345607'),
('Mehakim', 'Omar', 'bénévole', '2023-02-20', 'omar.mehakim@refuge.com', '+33612345608'),
('Sylla', 'Anna', 'bénévole', '2023-03-15', 'anna.sylla@refuge.com', '+33612345609'),
('Hernandez', 'Sofia', 'bénévole', '2023-04-01', 'sofia.hernandez@refuge.com', '+33612345610');


INSERT INTO Usager (nom, prenom, email, telephone)
VALUES
('Nguyen', 'Linh', 'linh.nguyen@example.com', '+33620000001'),
('Ali', 'Sara', 'sara.ali@example.com', '+33620000002'),
('Kumar', 'Ravi', 'ravi.kumar@example.com', '+33620000003'),
('Smith', 'John', 'john.smith@example.com', '+33620000004'),
('Dubois', 'Emma', 'emma.dubois@example.com', '+33620000005'),
('Garcia', 'Luis', 'luis.garcia@example.com', '+33620000006'),
('Mehdi', 'Nadia', 'nadia.mehdi@example.com', '+33620000007'),
('Alex', 'Alex', 'alex.alex@example.com', '+33620000008'),
('Keita', 'Mohamed', 'mohamed.keita@example.com', '+33620000009'),
('Sylla', 'Fatou', 'fatou.sylla@example.com', '+33620000010'),
('Tal', 'Mariam', 'mariam.tal@example.com', '+33620000011'),
('Patel', 'Ananya', 'ananya.patel@example.com', '+33620000012'),
('Lopez', 'Isabella', 'isabella.lopez@example.com', '+33620000013'),
('Omar', 'Hassan', 'hassan.omar@example.com', '+33620000014'),
('Rossi', 'Giulia', 'giulia.rossi@example.com', '+33620000015');




INSERT INTO Soin (date_soin, type_soin, commentaire, id_animal, id_personnel)
VALUES
('2025-01-10', 'Vaccin antirabique', 'Vaccin annuel', 1, 4),
('2025-01-15', 'Vermifuge', 'Traitement trimestriel', 2, 5),
('2025-02-05', 'Pansement patte', 'Petite coupure sur la patte gauche', 4, 6),
('2025-02-20', 'Vaccin antirabique', 'Vaccin annuel', 6, 5),
('2025-03-01', 'Contrôle santé', 'Examen complet', 8, 4),
('2025-03-10', 'Soins dentaires', 'Nettoyage des dents', 11, 6),
('2025-03-15', 'Vaccin antirabique', 'Vaccin annuel', 12, 5),
('2025-03-20', 'Pansement queue', 'Petite coupure à la queue', 10, 6),
('2025-04-01', 'Vermifuge', 'Traitement trimestriel', 3, 4),
('2025-04-05', 'Contrôle poids', 'Surveillance du poids', 7, 5),
('2025-04-10', 'Vaccin antirabique', 'Vaccin annuel', 9, 6),
('2025-04-15', 'Soins dentaires', 'Nettoyage des dents', 13, 4),
('2025-04-20', 'Vermifuge', 'Traitement trimestriel', 5, 5),
('2025-04-25', 'Pansement patte', 'Petite coupure sur la patte arrière', 14, 6),
('2025-05-01', 'Vaccin antirabique', 'Vaccin annuel', 15, 4),
('2026-01-10', 'Vermifuge', 'Vermifuge annuel pour Milo', 9, 4),
('2026-01-12', 'Vaccination', 'Rappel vaccination annuelle pour Milo', 9, 5);



INSERT INTO Besoin (type_besoin, frequence, description)
VALUES
('Alimentation spécifique', 'quotidienne', 'Croquettes hypoallergéniques'),
('Vermifuge', 'mensuelle', 'Traitement vermifuge'),
('Vérification de santé', 'hebdomadaire', 'Contrôle général par vétérinaire'),
('Nettoyage habitat', 'quotidienne', 'Nettoyage du terrarium ou cage'),
('Matériel de jeu', 'hebdomadaire', 'Jouets pour stimuler l’activité'),
('Soins dentaires', 'mensuelle', 'Nettoyage des dents'),
('Vaccin antirabique', 'annuelle', 'Vaccin obligatoire'),
('Contrôle du poids', 'hebdomadaire', 'Mesure du poids et suivi'),
('Soins des griffes', 'mensuelle', 'Coupe des griffes si nécessaire'),
('Alimentation spéciale', 'quotidienne', 'Légumes ou friandises adaptés');


-- Table de jointure Avoir : associe animaux et besoins
INSERT INTO Avoir (id_animal, id_besoin)
VALUES
(1, 1), -- Luna a alimentation spécifique
(1, 3), -- Luna a vérification de santé
(2, 1), -- Chloé alimentation spécifique
(2, 4), -- Chloé nettoyage habitat
(3, 1), -- Nina alimentation spécifique
(3, 4), -- Nina nettoyage habitat
(4, 1), -- Rocky alimentation spécifique
(4, 3), -- Rocky vérification de santé
(5, 1), -- Goldie alimentation spécifique
(5, 2), -- Goldie vermifuge
(6, 1), -- Léo alimentation spécifique
(6, 3), -- Léo vérification de santé
(7, 4), -- Shelly nettoyage habitat
(7, 8), -- Shelly contrôle du poids
(8, 1), -- Max alimentation spécifique
(8, 3), -- Max vérification de santé
(9, 1), -- Milo alimentation spécifique
(9, 5), -- Milo matériel de jeu
(10, 1), -- Bella alimentation spécifique
(10, 3), -- Bella vérification de santé
(11, 1), -- Simba alimentation spécifique
(11, 6), -- Simba soins dentaires
(12, 1), -- Toby alimentation spécifique
(12, 3), -- Toby vérification de santé
(13, 1), -- Lilly alimentation spécifique
(13, 5), -- Lilly matériel de jeu
(14, 1), -- Charlie alimentation spécifique
(14, 3), -- Charlie vérification de santé
(15, 1), -- Maya alimentation spécifique
(15, 5); -- Maya matériel de jeu




INSERT INTO Visite (date_visite, duree, commentaire, id_usager, id_personnel)
VALUES
('2024-10-15 10:00:00', 1.50, 'Visite pour rencontrer un chien', 1, 1),
('2024-11-02 14:30:00', 2.00, 'Première visite du refuge', 2, 8),
('2024-11-18 09:45:00', 1.00, 'Renseignements sur une adoption', 3, 2),
('2024-12-05 16:00:00', 1.75, 'Visite avec enfants', 4, 9),
('2024-12-20 11:15:00', 1.25, 'Observation des chats', 5, 10),
('2025-01-08 10:30:00', 2.50, 'Visite longue pour adoption potentielle', 6, 3),
('2025-01-18 15:00:00', 1.00, 'Visite rapide', 7, 7),
('2025-02-01 14:00:00', 1.50, 'Deuxième visite avant décision', 8, 1),
('2025-02-14 09:30:00', 2.00, 'Découverte du refuge', 9, 8),
('2025-02-25 16:45:00', 1.25, 'Visite pour un chat spécifique', 10, 2),
('2025-03-05 11:00:00', 2.00, 'Visite en vue d’une adoption', 11, 9),
('2025-03-18 15:30:00', 1.75, 'Discussion avec un salarié', 12, 3),
('2025-04-02 10:15:00', 1.50, 'Visite encadrée par un bénévole', 13, 7),
('2025-04-20 14:00:00', 2.25, 'Visite familiale', 14, 10),
('2025-05-03 09:00:00', 1.00, 'Visite d’information', 15, 1),
('2025-05-15 10:00:00', 2.00, 'Visite des chiens', 1, 1);



INSERT INTO Visiter (id_visite, id_animal)
VALUES
-- Visite 1 : rencontrer un chien
(1, 1),

-- Visite 3 : renseignements adoption
(3, 4),

-- Visite 4 : visite avec enfants
(4, 9),
(4, 3),

-- Visite 5 : observation des chats
(5, 2),
(5, 6),
(5, 9),

-- Visite 6 : adoption potentielle
(6, 11),

-- Visite 7 : visite rapide
(7, 5),

-- Visite 8 : deuxième visite avant décision
(8, 10),

-- Visite 10 : chat spécifique
(10, 15),

-- Visite 11 : adoption
(11, 14),

-- Visite 13 : visite encadrée
(13, 6),

-- Visite 14 : visite familiale
(14, 1),
(14, 9),

-- Visite 15 : visite d’information
(15, 3),

-- Visite 16 : visite des chiens
(16, 1),
(16, 4),
(16, 8),
(16, 10),
(16, 12),
(16, 14);



INSERT INTO Don (type_don, description, date_don, id_usager)
VALUES
('financier', '500 €', '2024-10-05', 1),
('matériel', 'Panier pour chien', '2024-10-10', 2),
('financier', '1 000 €', '2024-11-01', 3),
('matériel', 'Litière pour chat', '2024-11-12', 1),
('financier', '750 €', '2024-12-05', 4),
('matériel', 'Cage pour hamster', '2024-12-10', 5),
('financier', '2 000 €', '2025-01-15', 2),
('matériel', 'Aquarium pour poissons', '2025-02-01', 6),
('financier', '1 200 €', '2025-03-03', 1),
('matériel', 'Terrarium pour tortue', '2025-03-20', 3),
('financier', '900 €', '2025-04-10', 5),
('matériel', 'Griffoir pour chat', '2025-04-18', 2),
('financier', '1 500 €', '2025-05-01', 4),
('matériel', 'Couverture pour chien', '2025-05-12', 6);


INSERT INTO Adoption (date_ouverture, statut, date_validation, commentaire, id_animal, id_usager, id_personnel)
VALUES
('2024-10-05', 'validée', '2024-10-20', 'Adoption réussie', 3, 1, 7),
('2024-10-10', 'annulée', '2024-10-15', 'Documents manquants', 12, 4, 2),
('2025-01-08', 'en cours', NULL, 'En attente de décision', 5, 6, 8),
('2024-10-18', 'validée', '2024-10-25', 'Adoption finalisée', 8, 2, 1),
('2024-10-20', 'validée', '2024-11-02', 'Adoption réussie', 2, 10, 3),
('2025-01-12', 'en cours', NULL, 'Vérification des documents', 1, 5, 9),
('2024-11-05', 'annulée', '2024-11-10', 'Usager ne donne plus de nouvelles', 7, 8, 10),
('2024-11-10', 'validée', '2024-11-20', 'Adoption confirmée', 15, 12, 1),
('2024-11-12', 'validée', '2024-11-25', 'Dossier complet', 4, 3, 8),
('2025-02-05', 'en cours', NULL, 'En attente de validation', 9, 11, 2),
('2024-11-20', 'validée', '2024-11-30', 'Adoption réussie', 6, 15, 7),
('2024-11-25', 'annulée', '2024-12-01', 'Refus de l’usager', 11, 9, 3),
('2024-12-01', 'validée', '2024-12-12', 'Adoption confirmée', 13, 7, 10),
('2025-02-15', 'en cours', NULL, 'En attente de décision', 10, 14, 1),
('2024-12-10', 'validée', '2024-12-20', 'Adoption réussie', 14, 13, 2),
('2024-12-15', 'annulée', '2024-12-18', 'Dossier incomplet', 1, 8, 7),
('2025-03-01', 'en cours', NULL, 'Adoption en cours', 5, 2, 9),
('2025-03-05', 'en cours', NULL, 'Vérification en cours', 3, 6, 10),
('2024-12-28', 'validée', '2025-01-05', 'Adoption confirmée', 12, 11, 8),
('2025-03-10', 'en cours', NULL, 'Documents en attente', 7, 1, 3);


-- Requêtes 


-- 1. Besoin concernant le plus grand nombre d’animaux
SELECT B.id_besoin, B.type_besoin, COUNT(AV.id_animal) AS nb_animaux
FROM Besoin B
INNER JOIN Avoir AV ON B.id_besoin = AV.id_besoin
GROUP BY B.id_besoin, B.type_besoin
ORDER BY nb_animaux DESC
LIMIT 1;



-- 2. Animaux ayant plusieurs dossiers d’adoption
SELECT A.id_animal, A.nom, COUNT(*) AS nb_dossiers
FROM Adoption AD
INNER JOIN Animal A ON AD.id_animal = A.id_animal
GROUP BY A.id_animal, A.nom
HAVING COUNT(*) > 1;


-- 3. Personnel ayant supervisé le plus de visites
SELECT P.id_personnel, P.nom, P.prenom, COUNT(*) AS nb_visites
FROM Visite V
INNER JOIN Personnel P ON V.id_personnel = P.id_personnel
GROUP BY P.id_personnel, P.nom, P.prenom;



-- 4. Chiens n'ayant jamais reçu de soin de type vaccination
SELECT A.id_animal, A.nom
FROM Animal A
LEFT JOIN Soin S ON A.id_animal = S.id_animal AND S.type_soin = 'Vaccination'
WHERE A.espece = 'Chien' AND S.id_soin IS NULL;


-- 5. Animaux ayant reçu le plus de soins
SELECT A.id_animal, A.nom, COUNT(S.id_soin) AS nb_soins
FROM Animal A
INNER JOIN Soin S ON A.id_animal = S.id_animal
GROUP BY A.id_animal, A.nom
ORDER BY nb_soins DESC;



-- 6. Usager ayant fait le plus de dons
SELECT U.id_usager, U.nom, U.prenom, COUNT(D.id_don) AS nb_dons
FROM Usager U
INNER JOIN Don D ON U.id_usager = D.id_usager
GROUP BY U.id_usager, U.nom, U.prenom
ORDER BY nb_dons DESC;



