-- Table articles
CREATE TABLE articles(
    refart CHAR(4) PRIMARY KEY,
    designation VARCHAR2(50) NOT NULL,
    prixA NUMBER(8,2) NOT NULL,
    prixV NUMBER(8,2) NOT NULL,
    codetva NUMBER(1) NOT NULL,
    categorie CHAR(25),
    qtestk NUMBER(5) NOT NULL
);

-- Table clients
CREATE TABLE clients(
    noclt NUMBER(4) CONSTRAINT clients_pk PRIMARY KEY,
    nomclt VARCHAR2(30) NOT NULL,
    prenomclt VARCHAR2(30) NULL,
    adrclt VARCHAR2(60) NOT NULL,
    code_postal NUMBER(5) NOT NULL,
    villeclt CHAR(30) NOT NULL,
    telclt NUMBER(8) NOT NULL,
    CONSTRAINT clients_code_postal_ck CHECK (code_postal BETWEEN 1000 AND 99999)
);

-- Table commandes
CREATE TABLE commandes(
    nocde NUMBER(6),
    noclt NUMBER(4) NOT NULL,
    datecde DATE NOT NULL,
    etatcde CHAR(2) NOT NULL,
    CONSTRAINT pk_commandes PRIMARY KEY (nocde),
    CONSTRAINT fk_commandes_clients FOREIGN KEY(noclt) REFERENCES clients(noclt),
    CONSTRAINT ck_commandes_etat CHECK (etatcde IN ('EC','PR','LI','SO','AN','AL'))
);

-- Table ligcdes
CREATE TABLE ligcdes(
    nocde NUMBER(6),
    nolig NUMBER(2),
    refart CHAR(4) NOT NULL,
    qtecde NUMBER(5) NOT NULL,
    CONSTRAINT ck_ligcdes_nolig CHECK(nolig>0),
    CONSTRAINT fk_ligcdes_commandes FOREIGN KEY(nocde) REFERENCES commandes(nocde),
    CONSTRAINT fk_ligcdes_articles FOREIGN KEY(refart) REFERENCES articles(refart),
    CONSTRAINT pk_ligcdes PRIMARY KEY(nocde, nolig)
);

-- Table postes
CREATE TABLE Postes(
    codeposte VARCHAR(25) CONSTRAINT poste_pk PRIMARY KEY,
    libelle VARCHAR2(50) NOT NULL,
    indice NUMBER(2) NOT NULL
);

-- Table personnel
CREATE TABLE personnel(
    idpers NUMBER(4) CONSTRAINT personnel_pk PRIMARY KEY,
    nompers VARCHAR(30) NOT NULL,
    prenompers VARCHAR(30) NOT NULL,
    adrpers VARCHAR(60) NOT NULL,
    villepers VARCHAR (30) NOT NULL,
    telpers NUMBER(8) NOT NULL,
    d_embauche DATE NOT NULL,
    login VARCHAR(30) UNIQUE,
    motP CHAR(8) NULL,
    codeposte VARCHAR(10) NOT NULL,
    CONSTRAINT fk_personnel_poste FOREIGN KEY (codeposte) REFERENCES postes (codeposte)
);

-- Table LivraisonCom
CREATE TABLE LivraisonCom(
    nocde NUMBER(6) NOT NULL,
    dateliv DATE NOT NULL,
    livreur NUMBER(6) NOT NULL,
    modepay VARCHAR(25) NOT NULL,
    etatcdel CHAR(2) DEFAULT 'EC' NOT NULL,
    CONSTRAINT fk_Livraison_com FOREIGN KEY (nocde) REFERENCES commandes(nocde),
    CONSTRAINT fk_livraison_com_perso FOREIGN KEY(livreur) REFERENCES personnel(idpers),
    CONSTRAINT ck_livraison_com CHECK(modepay IN('avant_livraison' , 'apres_livraison')),
    CONSTRAINT pk_livraison_com PRIMARY KEY(nocde, dateliv),
    CONSTRAINT ck_livraison_com_etat CHECK (etatcdel IN ('EC','LI','AL'))
);

-- Table HCommandesAnnulees
CREATE TABLE HCommandesAnnulees (
    nocde NUMBER(6) NOT NULL,
    numclt NUMBER(4) NOT NULL,
    nbrart NUMBER(3) DEFAULT NULL,
    montantc NUMBER(8,2) DEFAULT NULL,
    datecde DATE NOT NULL,
    dateAnnulation DATE NOT NULL,
    code_postal NUMBER(5) NOT NULL,
    AvantLiv CHAR(1) NOT NULL,
    CONSTRAINT pk_HCmdAnn PRIMARY KEY(nocde,numclt),
    CONSTRAINT fk_HCmdAnn_clients FOREIGN KEY(numclt) REFERENCES clients(noclt),
    CONSTRAINT fk_HCmdAnn_commandes FOREIGN KEY(nocde) REFERENCES commandes(nocde),
    CONSTRAINT ck_HCmdAnn_AvantLiv CHECK(AvantLiv IN ('Y', 'N'))
);

COMMIT;
