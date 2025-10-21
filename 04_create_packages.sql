-- ========== PACKAGE COMMANDES ==========

CREATE OR REPLACE PACKAGE pk_commandes AS
    PROCEDURE ajouterCommande(p_noclt NUMBER);
    PROCEDURE modifierEtatcde(p_nocde NUMBER, p_new_etatcde CHAR);
    PROCEDURE modifierQuantite(p_nocde NUMBER, p_nolig NUMBER, p_new_quantity NUMBER);
    PROCEDURE annuler_commande(p_nocde NUMBER);
    PROCEDURE cherhcercommande(p_nocde NUMBER DEFAULT NULL, p_noclt NUMBER DEFAULT NULL, p_datecde DATE DEFAULT NULL);
END pk_commandes;
/

CREATE OR REPLACE PACKAGE BODY pk_commandes AS
    
    PROCEDURE ajouterCommande(p_noclt NUMBER) AS
    BEGIN
        INSERT INTO commandes (nocde, noclt, datecde, etatcde)
        VALUES (commandes_seq.NEXTVAL, p_noclt, SYSDATE, 'EC');
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Commande ajoutée avec succès');
    END ajouterCommande;

    PROCEDURE modifierEtatcde(p_nocde NUMBER, p_new_etatcde CHAR) AS
    BEGIN
        UPDATE commandes SET etatcde = p_new_etatcde WHERE nocde = p_nocde;
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('État de commande modifié');
    END modifierEtatcde;

    PROCEDURE modifierQuantite(p_nocde NUMBER, p_nolig NUMBER, p_new_quantity NUMBER) AS
    BEGIN
        UPDATE ligcdes SET qtecde = p_new_quantity WHERE nocde = p_nocde AND nolig = p_nolig;
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Quantité modifiée');
    END modifierQuantite;

    PROCEDURE annuler_commande(p_nocde NUMBER) AS
    BEGIN
        UPDATE commandes SET etatcde = 'AN' WHERE nocde = p_nocde;
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Commande annulée');
    END annuler_commande;

    PROCEDURE cherhcercommande(p_nocde NUMBER, p_noclt NUMBER, p_datecde DATE) AS
        CURSOR c_commandes IS
            SELECT *
            FROM commandes
            WHERE (p_nocde IS NULL OR nocde = p_nocde)
            AND (p_noclt IS NULL OR noclt = p_noclt)
            AND (p_datecde IS NULL OR TRUNC(datecde) = TRUNC(p_datecde));

        v_nocde commandes.nocde%TYPE;
        v_noclt commandes.noclt%TYPE;
        v_datecde commandes.datecde%TYPE;
        v_etatcde commandes.etatcde%TYPE;
    BEGIN
        OPEN c_commandes;
        LOOP
            FETCH c_commandes INTO v_nocde, v_noclt, v_datecde, v_etatcde;
            EXIT WHEN c_commandes%NOTFOUND;

            DBMS_OUTPUT.PUT_LINE('Commande: ' || v_nocde ||
                               ', Client: ' || v_noclt ||
                               ', Date: ' || TO_CHAR(v_datecde, 'DD-MON-YYYY') ||
                               ', État: ' || v_etatcde);
        END LOOP;
        
        IF c_commandes%ROWCOUNT = 0 THEN
            DBMS_OUTPUT.PUT_LINE(message_pkg.msg_commande_non_trouve);
        END IF;
        
        CLOSE c_commandes;
    END cherhcercommande;

END pk_commandes;
/

-- ========== PACKAGE LIVRAISONS ==========

CREATE OR REPLACE PACKAGE livraison_pkg AS
    PROCEDURE insert_livraison(p_nocde NUMBER, p_dateliv DATE, p_livreur NUMBER, p_modepay VARCHAR);
    PROCEDURE update_livraison(p_nocde NUMBER, p_dateLiv DATE, p_livreur NUMBER DEFAULT NULL, p_date_livraison DATE DEFAULT NULL);
    PROCEDURE chercher_livraison(p_nocde NUMBER DEFAULT NULL, p_noLiv NUMBER DEFAULT NULL, p_ville CHAR DEFAULT NULL, p_dateLiv DATE DEFAULT NULL);
    PROCEDURE annuler_livraison(p_nocde NUMBER, p_dateliv DATE);
    FUNCTION get_delivery_count_per_date(p_livreur NUMBER, p_dateLiv DATE) RETURN NUMBER;
END livraison_pkg;
/

CREATE OR REPLACE PACKAGE BODY livraison_pkg AS

    PROCEDURE insert_livraison(p_nocde NUMBER, p_dateliv DATE, p_livreur NUMBER, p_modepay VARCHAR) AS
    BEGIN
        INSERT INTO LivraisonCom (nocde, dateliv, livreur, modepay)
        VALUES (p_nocde, p_dateliv, p_livreur, p_modepay);
        COMMIT;
        DBMS_OUTPUT.PUT_LINE(message_pkg.msg_livraison_ajouter);
    END insert_livraison;

    PROCEDURE update_livraison(p_nocde NUMBER, p_dateLiv DATE, p_livreur NUMBER DEFAULT NULL, p_date_livraison DATE DEFAULT NULL) AS
    BEGIN
        IF p_date_livraison IS NOT NULL THEN
            UPDATE LivraisonCom
            SET dateliv = p_date_livraison
            WHERE nocde = p_nocde AND dateliv = p_dateLiv;
        END IF;
        
        IF p_livreur IS NOT NULL THEN
            UPDATE LivraisonCom
            SET livreur = p_livreur
            WHERE nocde = p_nocde AND dateliv = p_dateLiv;
        END IF;
        
        COMMIT;
        DBMS_OUTPUT.PUT_LINE(message_pkg.msg_livraison_modifier);
    END update_livraison;

    PROCEDURE chercher_livraison(p_nocde NUMBER, p_noLiv NUMBER, p_ville CHAR, p_dateLiv DATE) AS
        CURSOR c_livraisons IS
            SELECT lc.*, cl.villeclt
            FROM LivraisonCom lc
            JOIN commandes cmd ON lc.nocde = cmd.nocde
            JOIN clients cl ON cmd.noclt = cl.noclt
            WHERE (p_nocde IS NULL OR lc.nocde = p_nocde)
            AND (p_noLiv IS NULL OR lc.nocde = p_noLiv)
            AND (p_ville IS NULL OR cl.villeclt = p_ville)
            AND (p_dateLiv IS NULL OR lc.dateliv = p_dateLiv);
        
        v_livraison c_livraisons%ROWTYPE;
    BEGIN
        OPEN c_livraisons;
        LOOP
            FETCH c_livraisons INTO v_livraison;
            EXIT WHEN c_livraisons%NOTFOUND;
            
            DBMS_OUTPUT.PUT_LINE('Livraison: ' || v_livraison.nocde || 
                               ', Date: ' || v_livraison.dateliv || 
                               ', Livreur: ' || v_livraison.livreur || 
                               ', Ville: ' || v_livraison.villeclt);
        END LOOP;
        
        IF c_livraisons%ROWCOUNT = 0 THEN
            DBMS_OUTPUT.PUT_LINE(message_pkg.msg_livraison_rechercher);
        END IF;
        
        CLOSE c_livraisons;
    END chercher_livraison;

    PROCEDURE annuler_livraison(p_nocde NUMBER, p_dateliv DATE) AS
    BEGIN
        UPDATE commandes SET etatcde = 'AN' WHERE nocde = p_nocde;
        UPDATE LivraisonCom SET etatcdel = 'AL' WHERE nocde = p_nocde AND dateliv = p_dateliv;
        COMMIT;
        DBMS_OUTPUT.PUT_LINE(message_pkg.msg_livraison_annuler);
    END annuler_livraison;

    FUNCTION get_delivery_count_per_date(p_livreur NUMBER, p_dateLiv DATE) RETURN NUMBER IS
        v_delivery_count NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_delivery_count
        FROM LivraisonCom 
        WHERE livreur = p_livreur AND TRUNC(dateliv) = TRUNC(p_dateLiv);
        RETURN v_delivery_count;
    END get_delivery_count_per_date;

END livraison_pkg;
/

-- ========== PACKAGE ARTICLES ==========

CREATE OR REPLACE PACKAGE pk_articles AS
    PROCEDURE ajouterArticle(
        designation_in articles.designation%TYPE,
        prixA_in articles.prixA%TYPE,
        prixV_in articles.prixV%TYPE,
        codetva_in articles.codetva%TYPE,
        categorie_in articles.categorie%TYPE,
        qtestk_in articles.qtestk%TYPE
    );
    PROCEDURE update_article(
        refart_in articles.refart%TYPE,
        prixA_in NUMBER DEFAULT NULL,
        designation_in articles.designation%TYPE DEFAULT NULL,
        prixV_in NUMBER DEFAULT NULL,
        codeTva_in NUMBER DEFAULT NULL,
        categorie_in articles.categorie%TYPE DEFAULT NULL
    );
    PROCEDURE chercherarticle(
        refart_in articles.refart%TYPE DEFAULT NULL,
        designation_in articles.designation%TYPE DEFAULT NULL,
        categorie_in articles.categorie%TYPE DEFAULT NULL
    );
    PROCEDURE supprimerarticle(v_refart articles.refart%TYPE);
END pk_articles;
/

CREATE OR REPLACE PACKAGE BODY pk_articles AS

    PROCEDURE ajouterArticle(
        designation_in articles.designation%TYPE,
        prixA_in articles.prixA%TYPE,
        prixV_in articles.prixV%TYPE,
        codetva_in articles.codetva%TYPE,
        categorie_in articles.categorie%TYPE,
        qtestk_in articles.qtestk%TYPE
    ) AS
    BEGIN
        INSERT INTO articles (refart, designation, prixA, prixV, codetva, categorie, qtestk)
        VALUES ('A' || LPAD(articles_seq.NEXTVAL, 3, '0'), designation_in, prixA_in, prixV_in, codetva_in, categorie_in, qtestk_in);
        COMMIT;
        DBMS_OUTPUT.PUT_LINE(message_pkg.msg_article_ajouter);
    END ajouterArticle;

    PROCEDURE update_article(
        refart_in articles.refart%TYPE,
        prixA_in NUMBER DEFAULT NULL,
        designation_in articles.designation%TYPE DEFAULT NULL,
        prixV_in NUMBER DEFAULT NULL,
        codeTva_in NUMBER DEFAULT NULL,
        categorie_in articles.categorie%TYPE DEFAULT NULL
    ) AS
    BEGIN
        UPDATE articles
        SET
            prixA = COALESCE(prixA_in, prixA),
            designation = COALESCE(designation_in, designation),
            prixV = COALESCE(prixV_in, prixV),
            codetva = COALESCE(codeTva_in, codetva),
            categorie = COALESCE(categorie_in, categorie)
        WHERE refart = refart_in;

        COMMIT;
        DBMS_OUTPUT.PUT_LINE(message_pkg.msg_article_modifier);
    END update_article;

    PROCEDURE chercherarticle(
        refart_in articles.refart%TYPE DEFAULT NULL,
        designation_in articles.designation%TYPE DEFAULT NULL,
        categorie_in articles.categorie%TYPE DEFAULT NULL
    ) AS
    BEGIN
        FOR article_rec IN (
            SELECT *
            FROM articles
            WHERE (refart_in IS NULL OR refart = refart_in)
            AND (designation_in IS NULL OR designation = designation_in)
            AND (categorie_in IS NULL OR categorie = categorie_in)
        )
        LOOP
            DBMS_OUTPUT.PUT_LINE('Référence: ' || article_rec.refart || 
                               ', Désignation: ' || article_rec.designation || 
                               ', Catégorie: ' || article_rec.categorie);
        END LOOP;
    END chercherarticle;

    PROCEDURE supprimerarticle(v_refart articles.refart%TYPE) AS
        v_article_count NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_article_count
        FROM ligcdes
        WHERE refart = v_refart;

        IF v_article_count > 0 THEN
            -- Suppression logique
            UPDATE articles SET qtestk = -1 WHERE refart = v_refart;
        ELSE
            -- Suppression physique
            DELETE FROM articles WHERE refart = v_refart;
        END IF;
        
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Article supprimé');
    END supprimerarticle;

END pk_articles;
/

COMMIT;
