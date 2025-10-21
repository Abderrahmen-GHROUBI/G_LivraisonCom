-- ========== SEQUENCES ==========

-- Séquence articles
CREATE SEQUENCE articles_seq
START WITH 1
INCREMENT BY 1
NOCACHE
NOCYCLE;

-- Séquence clients
CREATE SEQUENCE clients_seq
START WITH 1
INCREMENT BY 1
NOCACHE
NOCYCLE;

-- Séquence commandes
CREATE SEQUENCE commandes_seq
START WITH 1
INCREMENT BY 1
NOCACHE
NOCYCLE;

-- Séquence postes
CREATE SEQUENCE postes_seq
START WITH 1
INCREMENT BY 1
NOCACHE
NOCYCLE;

-- Séquence personnel
CREATE SEQUENCE personnel_seq
START WITH 1
INCREMENT BY 1
NOCACHE
NOCYCLE;

-- ========== INDEX ==========

-- Index pour table articles
CREATE INDEX idx_designation ON articles(designation);
CREATE INDEX idx_categorie ON articles(categorie);
CREATE INDEX idx_prix ON articles(prixV);

-- Index pour table clients
CREATE INDEX idx_clt_nom ON clients(nomclt);
CREATE INDEX idx_clt_prenom ON clients(prenomclt);
CREATE INDEX idx_clt_code ON clients(code_postal);
CREATE INDEX idx_clt_ville ON clients(villeclt);

-- Index pour table commandes
CREATE INDEX idx_cmd_clt ON commandes(noclt);
CREATE INDEX idx_cmd_etat ON commandes(etatcde);
CREATE INDEX idx_cmd_date ON commandes(datecde);

-- Index pour table ligcdes
CREATE INDEX idx_ligcdes_refart ON ligcdes(refart);

-- Index pour table LivraisonCom
CREATE INDEX idx_livraisoncom_dateliv ON LivraisonCom(dateliv);
CREATE INDEX idx_livraisoncom_livreur ON LivraisonCom(livreur);
CREATE INDEX idx_livraisoncom_etatliv ON LivraisonCom(etatcdel);
CREATE INDEX idx_livraisoncom_mode ON LivraisonCom(modepay);

-- Index pour table postes
CREATE INDEX idx_postes ON Postes(libelle);

-- Index pour table personnel
CREATE INDEX idx_perso_nom ON personnel(nompers);
CREATE INDEX idx_perso_prenom ON personnel(prenompers);
CREATE INDEX idx_perso_code ON personnel(codeposte);
CREATE INDEX idx_perso_ville ON personnel(villepers);

-- Index pour table HCommandesAnnulees
CREATE INDEX idx_hcommandesannulees_dateAnn ON HCommandesAnnulees(dateAnnulation);
CREATE INDEX idx_hcommandesannulees_cp ON HCommandesAnnulees(code_postal);
CREATE INDEX idx_hcommandesannulees_avLiv ON HCommandesAnnulees(AvantLiv);

COMMIT;
