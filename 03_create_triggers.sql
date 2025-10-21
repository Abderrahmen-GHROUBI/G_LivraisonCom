-- ========== PACKAGE MESSAGES ==========
CREATE OR REPLACE PACKAGE message_pkg AS
    msg_commande_non_trouve CONSTANT VARCHAR2(100) := 'Aucune commande trouvé!';
    msg_commande_etat CONSTANT VARCHAR2(100) := 'Etat non valide! ';
    msg_commande_quantite CONSTANT VARCHAR2(100) := 'Impossible de modifier la quantité après 24 heures à partir de la date de la commande';
    msg_persoonel_invalide CONSTANT VARCHAR2(100) := 'Numéro de téléphone invalide. Il doit comporter 8 chiffres.';
    msg_client_existe CONSTANT VARCHAR2(100) := 'Client with the same name and surname already exists.';
    msg_article_existe CONSTANT VARCHAR2(100) := 'L article avec cette designation est deja existe! ';
    msg_article_prix CONSTANT VARCHAR2(100) := 'Le prix de la vente doit etre superieure au prix d achat.';
    msg_article_modifier CONSTANT VARCHAR2(100) := 'L article est mis a jour!.';
    msg_article_ajouter CONSTANT VARCHAR2(100) := 'L article est ajouter !.';
    msg_article_rechercher CONSTANT VARCHAR2(100) := 'Aucun article trouvé !.';
    msg_livraison_etat CONSTANT VARCHAR2(100) := ' L''état de la commande doit être prête ''PR'' (PRETE).';
    msg_livraison_livreur CONSTANT VARCHAR2(100) := 'Un livreur ne peut pas dépasser 15 livraisons par jour par ville.';
    msg_livraison_date CONSTANT VARCHAR2(100) := 'Date de livraison invalide. Elle doit être dans le futur.';
    msg_livraison_autorise CONSTANT VARCHAR2(100) := 'La mise à jour de la livraison n est pas autorisée à ce moment.';
    msg_livraison_modifier CONSTANT VARCHAR2(100) := 'La livraison est mise a jour!.';
    msg_livraison_ajouter CONSTANT VARCHAR2(100) := 'La livraison est ajouter !.';
    msg_livraison_rechercher CONSTANT VARCHAR2(100) := 'Aucune livraison est trouvée !.';
    msg_livraison_annuler CONSTANT VARCHAR2(100) := 'Livraison annulée avec succès.';
END message_pkg;
/

-- ========== TRIGGERS CLIENTS ==========

-- Trigger validation téléphone client
CREATE OR REPLACE TRIGGER chk_phone_clt_trigger
BEFORE INSERT OR UPDATE ON clients
FOR EACH ROW
BEGIN
    IF NOT REGEXP_LIKE(:NEW.telclt, '^[0-9]{8}$') THEN
        RAISE_APPLICATION_ERROR(-20001, message_pkg.msg_persoonel_invalide);
    END IF;
END;
/

-- Trigger éviter doublons clients
CREATE OR REPLACE TRIGGER before_insert_client
BEFORE INSERT ON clients
FOR EACH ROW
DECLARE
    v_client_count NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_client_count
    FROM clients
    WHERE nomclt = :NEW.nomclt AND prenomclt = :NEW.prenomclt;

    IF v_client_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20004, message_pkg.msg_client_existe);
    END IF;
END;
/

-- ========== TRIGGERS PERSONNEL ==========

-- Trigger validation téléphone personnel
CREATE OR REPLACE TRIGGER before_insert_personnel
BEFORE INSERT ON personnel
FOR EACH ROW
DECLARE
    v_pattern VARCHAR2(20) := '^[0-9]{8}$';
BEGIN
    IF NOT REGEXP_LIKE(:NEW.telpers, v_pattern) THEN
        RAISE_APPLICATION_ERROR(-20003, message_pkg.msg_persoonel_invalide);
    END IF;
END;
/

-- ========== TRIGGERS COMMANDES ==========

-- Trigger validation transitions états commandes
CREATE OR REPLACE TRIGGER trg_commandes_etat_check
BEFORE UPDATE ON commandes
FOR EACH ROW
DECLARE
    v_old_etat VARCHAR2(2);
    v_new_etat VARCHAR2(2);
    v_valid_transition BOOLEAN := FALSE;
BEGIN
    v_old_etat := UPPER(:OLD.etatcde);
    v_new_etat := UPPER(:NEW.etatcde);

    IF v_old_etat = 'EC' AND (v_new_etat = 'PR' OR v_new_etat = 'AN') THEN
        v_valid_transition := TRUE;
    ELSIF v_old_etat = 'PR' AND (v_new_etat IN ('LI', 'AN', 'AL')) THEN
        v_valid_transition := TRUE;
    ELSIF v_old_etat = 'LI' AND v_new_etat = 'SO' THEN
        v_valid_transition := TRUE;
    END IF;

    IF NOT v_valid_transition THEN
        RAISE_APPLICATION_ERROR(-2001, message_pkg.msg_commande_etat);
    END IF;
END;
/

-- Trigger modification quantité (24h)
CREATE OR REPLACE TRIGGER trg_modify_command_quantity
BEFORE UPDATE ON ligcdes
FOR EACH ROW
DECLARE
    v_command_date DATE;
BEGIN
    SELECT datecde INTO v_command_date
    FROM commandes
    WHERE nocde = :NEW.nocde;

    IF SYSDATE - v_command_date > 1 THEN
        RAISE_APPLICATION_ERROR(-2002, message_pkg.msg_commande_quantite);
    END IF;
END;
/

-- Trigger annulation commande avec historique
CREATE OR REPLACE TRIGGER annuler_commande
BEFORE UPDATE OF etatcde ON commandes
FOR EACH ROW
DECLARE
    v_nbrart NUMBER(3);
    v_montantc NUMBER(8,2);
    v_code_postale NUMBER(5);
    v_avant_liv CHAR := 'Y';
BEGIN
    IF :OLD.etatcde <> 'AN' AND :NEW.etatcde = 'AN' THEN
        SELECT code_postal INTO v_code_postale FROM clients WHERE noclt = :OLD.noclt;
        
        SELECT COUNT(*) INTO v_nbrart FROM ligcdes WHERE nocde = :OLD.nocde;
        
        SELECT NVL(SUM(l.qtecde * a.prixV), 0) INTO v_montantc 
        FROM ligcdes l JOIN articles a ON l.refart = a.refart 
        WHERE l.nocde = :OLD.nocde;

        INSERT INTO HCommandesAnnulees (nocde, numclt, nbrart, montantc, datecde, dateAnnulation, code_postal, AvantLiv)
        VALUES (:OLD.nocde, :OLD.noclt, v_nbrart, v_montantc, :OLD.datecde, SYSDATE, v_code_postale, v_avant_liv);
    END IF;
END;
/

-- ========== TRIGGERS ARTICLES ==========

-- Trigger éviter doublons articles
CREATE OR REPLACE TRIGGER before_insert_article
BEFORE INSERT ON articles
FOR EACH ROW
DECLARE
    v_article_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_article_count
    FROM articles
    WHERE designation = :NEW.designation;

    IF v_article_count > 0 THEN
        RAISE_APPLICATION_ERROR(-20001, message_pkg.msg_article_existe);
    END IF;
END;
/

-- Trigger validation prix vente > prix achat
CREATE OR REPLACE TRIGGER trg_check_prix_vente
BEFORE INSERT OR UPDATE ON articles
FOR EACH ROW
BEGIN
    IF :NEW.prixV <= 0 OR :NEW.prixV <= :NEW.prixA THEN
        RAISE_APPLICATION_ERROR(-20001, message_pkg.msg_article_prix);
    END IF;
END;
/

-- ========== TRIGGERS LIVRAISONS ==========

-- Trigger vérifier état commande pour livraison
CREATE OR REPLACE TRIGGER trg_check_etatcode
BEFORE INSERT ON LivraisonCom
FOR EACH ROW
DECLARE
    v_etatcde Commandes.etatcde%TYPE;
BEGIN
    SELECT etatcde INTO v_etatcde
    FROM Commandes
    WHERE nocde = :NEW.nocde;

    IF v_etatcde != 'PR' THEN
        RAISE_APPLICATION_ERROR(-20001, message_pkg.msg_livraison_etat);
    END IF;
END;
/

-- Trigger vérifier date livraison future
CREATE OR REPLACE TRIGGER trg_check_delivery_date
BEFORE INSERT ON LivraisonCom
FOR EACH ROW
BEGIN
    IF :NEW.dateliv <= SYSDATE THEN
        RAISE_APPLICATION_ERROR(-20001, message_pkg.msg_livraison_date);
    END IF;
END;
/

-- Trigger contrôle horaires modification livraison
CREATE OR REPLACE TRIGGER trg_check_delivery_update_time
BEFORE UPDATE ON LivraisonCom
FOR EACH ROW
DECLARE
    v_current_hour NUMBER;
BEGIN
    SELECT TO_NUMBER(TO_CHAR(SYSDATE, 'HH24'))
    INTO v_current_hour
    FROM dual;

    IF (v_current_hour > 9 AND :OLD.dateliv = TRUNC(SYSDATE)) OR
       (v_current_hour > 14 AND :OLD.dateliv = TRUNC(SYSDATE) + 0.5) THEN
        RAISE_APPLICATION_ERROR(-20001, message_pkg.msg_livraison_autorise);
    END IF;
END;
/

COMMIT;
