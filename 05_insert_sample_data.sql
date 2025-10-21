-- ========== INSERTION POSTES ==========

INSERT INTO Postes(codeposte, libelle, indice)
VALUES ('GD_LIV001', 'Gestionnaire de Livraison', 10);

INSERT INTO Postes(codeposte, libelle, indice)
VALUES ('CHAUFF002', 'Chauffeur de Livraison', 8);

INSERT INTO Postes(codeposte, libelle, indice)
VALUES ('ASSIST003', 'Assistant Logistique', 6);

INSERT INTO Postes(codeposte, libelle, indice)
VALUES ('RESP004', 'Responsable Expéditions', 9);

INSERT INTO Postes(codeposte, libelle, indice)
VALUES ('COORD005', 'Coordinateur Livraison', 7);

INSERT INTO Postes(codeposte, libelle, indice)
VALUES ('Livreur006', 'Livreur', 5);

INSERT INTO Postes(codeposte, libelle, indice)
VALUES ('admin007', 'Administrateur', 12);

INSERT INTO Postes(codeposte, libelle, indice)
VALUES ('maga008', 'Magasinier', 4);

-- ========== INSERTION PERSONNEL ==========

INSERT INTO personnel (idpers, nompers, prenompers, adrpers, villepers, telpers, d_embauche, login, motP, codeposte)
VALUES (personnel_seq.NEXTVAL, 'Ben Ali', 'Ahmed', '123 Avenue Habib Bourguiba', 'Tunis', 12345678, TO_DATE('2023-01-15', 'YYYY-MM-DD'), 'ahmed_ben', 'mdp123', 'Livreur006');

INSERT INTO personnel (idpers, nompers, prenompers, adrpers, villepers, telpers, d_embauche, login, motP, codeposte)
VALUES (personnel_seq.NEXTVAL, 'Gharbi', 'Fatima', '456 Rue Mohamed V', 'Sousse', 98765432, TO_DATE('2022-11-28', 'YYYY-MM-DD'), 'fatima_gharbi', 'pass456', 'admin007');

INSERT INTO personnel (idpers, nompers, prenompers, adrpers, villepers, telpers, d_embauche, login, motP, codeposte)
VALUES (personnel_seq.NEXTVAL, 'Mabrouk', 'Karim', '789 Boulevard Habib Thameur', 'Bizerte', 55558888, TO_DATE('2023-03-10', 'YYYY-MM-DD'), 'karim_mabrouk', 'secret78', 'maga008');

INSERT INTO personnel (idpers, nompers, prenompers, adrpers, villepers, telpers, d_embauche, login, motP, codeposte)
VALUES (personnel_seq.NEXTVAL, 'Bouazizi', 'Nadia', '321 Rue Farhat Hached', 'Tunis', 33334444, TO_DATE('2023-06-20', 'YYYY-MM-DD'), 'nadia_bouazizi', 'mdp456', 'Livreur006');

INSERT INTO personnel (idpers, nompers, prenompers, adrpers, villepers, telpers, d_embauche, login, motP, codeposte)
VALUES (personnel_seq.NEXTVAL, 'Hamdi', 'Riadh', '555 Avenue Salah Ben Youssef', 'Sousse', 99990000, TO_DATE('2023-02-05', 'YYYY-MM-DD'), 'riadh_hamdi', 'pass789', 'Livreur006');

INSERT INTO personnel (idpers, nompers, prenompers, adrpers, villepers, telpers, d_embauche, login, motP, codeposte)
VALUES (personnel_seq.NEXTVAL, 'Toumi', 'Amira', '777 Rue Habib Thameur', 'Bizerte', 22226666, TO_DATE('2023-09-15', 'YYYY-MM-DD'), 'amira_toumi', 'secret12', 'Livreur006');

-- ========== INSERTION ARTICLES ==========

INSERT INTO articles(refart, designation, prixA, prixV, codetva, categorie, qtestk)
VALUES ('A001', 'Smartphone haut de gamme', 899.99, 1099.99, 1, 'Electro', 50);

INSERT INTO articles(refart, designation, prixA, prixV, codetva, categorie, qtestk)
VALUES ('A002', 'Fer à repasser avec vapeur', 49.99, 69.99, 2, 'Electro', 30);

INSERT INTO articles(refart, designation, prixA, prixV, codetva, categorie, qtestk)
VALUES ('A003', 'Chemise en lin pour homme', 79.99, 99.99, 1, 'Vêtements', 25);

INSERT INTO articles(refart, designation, prixA, prixV, codetva, categorie, qtestk)
VALUES ('A004', 'Service vaisselle porcelaine', 159.99, 199.99, 2, 'Cuisine', 15);

INSERT INTO articles(refart, designation, prixA, prixV, codetva, categorie, qtestk)
VALUES ('A005', 'Lampe LED bureau', 29.99, 49.99, 2, 'Decor', 50);

INSERT INTO articles(refart, designation, prixA, prixV, codetva, categorie, qtestk)
VALUES ('A006', 'Grille-pain électrique', 39.99, 59.99, 2, 'Electro', 20);

INSERT INTO articles(refart, designation, prixA, prixV, codetva, categorie, qtestk)
VALUES ('A007', 'Chaussures sport homme', 89.99, 109.99, 1, 'Chaussures', 30);

INSERT INTO articles(refart, designation, prixA, prixV, codetva, categorie, qtestk)
VALUES ('A008', 'Cafetière à expresso', 79.99, 99.99, 2, 'Cuisine', 25);

INSERT INTO articles(refart, designation, prixA, prixV, codetva, categorie, qtestk)
VALUES ('A009', 'Montre-bracelet femme', 129.99, 149.99, 1, 'Montres', 15);

INSERT INTO articles(refart, designation, prixA, prixV, codetva, categorie, qtestk)
VALUES ('A010', 'Ordinateur portable', 899.99, 1199.99, 1, 'Électro', 30);

INSERT INTO articles(refart, designation, prixA, prixV, codetva, categorie, qtestk)
VALUES ('A011', 'Cafetière à filtre', 49.99, 79.99, 2, 'Cuisine', 40);

INSERT INTO articles(refart, designation, prixA, prixV, codetva, categorie, qtestk)
VALUES ('A012', 'Sac pour ordinateur', 59.99, 79.99, 1, 'Accessoire', 25);

-- ========== INSERTION CLIENTS ==========

INSERT INTO clients(noclt, nomclt, prenomclt, adrclt, code_postal, villeclt, telclt)
VALUES (clients_seq.NEXTVAL, 'Ben Ali', 'Mohamed', 'Avenue Habib Bourguiba, 12', 1000, 'Tunis', 71234567);

INSERT INTO clients(noclt, nomclt, prenomclt, adrclt, code_postal, villeclt, telclt)
VALUES (clients_seq.NEXTVAL, 'Gharbi', 'Fatma', 'Rue Ahmed Bey, 5', 2078, 'La Marsa', 71234568);

INSERT INTO clients(noclt, nomclt, prenomclt, adrclt, code_postal, villeclt, telclt)
VALUES (clients_seq.NEXTVAL, 'Mabrouk', 'Hassan', 'Avenue Farhat Hached, 32', 3000, 'Sfax', 71234569);

INSERT INTO clients(noclt, nomclt, prenomclt, adrclt, code_postal, villeclt, telclt)
VALUES (clients_seq.NEXTVAL, 'Dridi', 'Amira', 'Rue des Oliviers, 18', 8000, 'Nabeul', 71234570);

INSERT INTO clients(noclt, nomclt, prenomclt, adrclt, code_postal, villeclt, telclt)
VALUES (clients_seq.NEXTVAL, 'Abassi', 'Khaled', 'Avenue Habib Thameur, 45', 6000, 'Gabès', 71234571);

INSERT INTO clients(noclt, nomclt, prenomclt, adrclt, code_postal, villeclt, telclt)
VALUES (clients_seq.NEXTVAL, 'Ben Youssef', 'Amina', 'Rue Mustapha Ben Ismaïl, 27', 4000, 'Kairouan', 71234572);

INSERT INTO clients(noclt, nomclt, prenomclt, adrclt, code_postal, villeclt, telclt)
VALUES (clients_seq.NEXTVAL, 'Ferjani', 'Hédi', 'Avenue Bourguiba, 123', 7000, 'Bizerte', 71234573);

INSERT INTO clients(noclt, nomclt, prenomclt, adrclt, code_postal, villeclt, telclt)
VALUES (clients_seq.NEXTVAL, 'Nasri', 'Leila', 'Rue Salaheddine, 55', 9000, 'Tozeur', 71234574);

INSERT INTO clients(noclt, nomclt, prenomclt, adrclt, code_postal, villeclt, telclt)
VALUES (clients_seq.NEXTVAL, 'Mzali', 'Fatma', 'Avenue Tahar Sfar, 88', 1700, 'Gafsa', 71234575);

-- ========== INSERTION COMMANDES ==========

INSERT INTO commandes(nocde, noclt, datecde, etatcde)
VALUES (commandes_seq.NEXTVAL, 1, TO_DATE('2024-01-15', 'YYYY-MM-DD'), 'EC');

INSERT INTO commandes(nocde, noclt, datecde, etatcde)
VALUES (commandes_seq.NEXTVAL, 2, TO_DATE('2024-02-20', 'YYYY-MM-DD'), 'PR');

INSERT INTO commandes(nocde, noclt, datecde, etatcde)
VALUES (commandes_seq.NEXTVAL, 3, TO_DATE('2024-03-25', 'YYYY-MM-DD'), 'PR');

INSERT INTO commandes(nocde, noclt, datecde, etatcde)
VALUES (commandes_seq.NEXTVAL, 4, TO_DATE('2024-04-10', 'YYYY-MM-DD'), 'LI');

INSERT INTO commandes(nocde, noclt, datecde, etatcde)
VALUES (commandes_seq.NEXTVAL, 5, TO_DATE('2024-05-15', 'YYYY-MM-DD'), 'SO');

-- ========== INSERTION LIGNES DE COMMANDES ==========

-- Commande 1
INSERT INTO ligcdes(nocde, nolig, refart, qtecde)
VALUES (1, 1, 'A001', 2);

INSERT INTO ligcdes(nocde, nolig, refart, qtecde)
VALUES (1, 2, 'A003', 1);

-- Commande 2
INSERT INTO ligcdes(nocde, nolig, refart, qtecde)
VALUES (2, 1, 'A005', 3);

INSERT INTO ligcdes(nocde, nolig, refart, qtecde)
VALUES (2, 2, 'A008', 1);

-- Commande 3
INSERT INTO ligcdes(nocde, nolig, refart, qtecde)
VALUES (3, 1, 'A010', 1);

INSERT INTO ligcdes(nocde, nolig, refart, qtecde)
VALUES (3, 2, 'A012', 2);

-- Commande 4
INSERT INTO ligcdes(nocde, nolig, refart, qtecde)
VALUES (4, 1, 'A002', 1);

INSERT INTO ligcdes(nocde, nolig, refart, qtecde)
VALUES (4, 2, 'A006', 1);

-- Commande 5
INSERT INTO ligcdes(nocde, nolig, refart, qtecde)
VALUES (5, 1, 'A007', 1);

INSERT INTO ligcdes(nocde, nolig, refart, qtecde)
VALUES (5, 2, 'A009', 1);

-- ========== INSERTION LIVRAISONS ==========

INSERT INTO LivraisonCom(nocde, dateliv, livreur, modepay, etatcdel)
VALUES (2, TO_DATE('2024-02-22', 'YYYY-MM-DD'), 1, 'apres_livraison', 'EC');

INSERT INTO LivraisonCom(nocde, dateliv, livreur, modepay, etatcdel)
VALUES (3, TO_DATE('2024-03-27', 'YYYY-MM-DD'), 4, 'avant_livraison', 'EC');

INSERT INTO LivraisonCom(nocde, dateliv, livreur, modepay, etatcdel)
VALUES (4, TO_DATE('2024-04-12', 'YYYY-MM-DD'), 1, 'apres_livraison', 'LI');

INSERT INTO LivraisonCom(nocde, dateliv, livreur, modepay, etatcdel)
VALUES (5, TO_DATE('2024-05-17', 'YYYY-MM-DD'), 6, 'avant_livraison', 'LI');

COMMIT;

-- ========== AFFICHAGE DES DONNÉES INSÉRÉES ==========

PROMPT ========== RÉSUMÉ DES DONNÉES INSÉRÉES ==========
PROMPT 

SELECT 'Articles: ' || COUNT(*) as "Nombre d'enregistrements" FROM articles
UNION ALL
SELECT 'Clients: ' || COUNT(*) FROM clients
UNION ALL
SELECT 'Personnel: ' || COUNT(*) FROM personnel
UNION ALL
SELECT 'Postes: ' || COUNT(*) FROM postes
UNION ALL
SELECT 'Commandes: ' || COUNT(*) FROM commandes
UNION ALL
SELECT 'Lignes commandes: ' || COUNT(*) FROM ligcdes
UNION ALL
SELECT 'Livraisons: ' || COUNT(*) FROM LivraisonCom;

PROMPT 
PROMPT ========== DONNÉES INSÉRÉES AVEC SUCCÈS ==========
