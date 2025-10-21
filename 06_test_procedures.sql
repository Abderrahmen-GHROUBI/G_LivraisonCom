SET SERVEROUTPUT ON;

PROMPT ========== TESTS DES PACKAGES ==========
PROMPT 

-- ========== TEST PACKAGE COMMANDES ==========

PROMPT ========== Test Package pk_commandes ==========

-- Test ajout commande
PROMPT Test 1: Ajouter une nouvelle commande
BEGIN
    pk_commandes.ajouterCommande(p_noclt => 1);
END;
/

-- Test recherche commande
PROMPT Test 2: Rechercher commandes du client 1
BEGIN
    pk_commandes.cherhcercommande(p_noclt => 1);
END;
/

-- Test modification état
PROMPT Test 3: Modifier état commande vers PR
BEGIN
    pk_commandes.modifierEtatcde(p_nocde => 1, p_new_etatcde => 'PR');
END;
/

-- Test modification quantité
PROMPT Test 4: Modifier quantité ligne de commande
BEGIN
    pk_commandes.modifierQuantite(p_nocde => 1, p_nolig => 1, p_new_quantity => 5);
END;
/

PROMPT 

-- ========== TEST PACKAGE ARTICLES ==========

PROMPT ========== Test Package pk_articles ==========

-- Test ajout article
PROMPT Test 5: Ajouter un nouvel article
BEGIN
    pk_articles.ajouterArticle(
        designation_in => 'Test Article',
        prixA_in => 50.00,
        prixV_in => 75.00,
        codetva_in => 1,
        categorie_in => 'Test',
        qtestk_in => 100
    );
END;
/

-- Test recherche article par catégorie
PROMPT Test 6: Rechercher articles catégorie Electro
BEGIN
    pk_articles.chercherarticle(categorie_in => 'Electro');
END;
/

-- Test modification article
PROMPT Test 7: Modifier prix d'un article
BEGIN
    pk_articles.update_article(
        refart_in => 'A001',
        prixV_in => 1150.00
    );
END;
/

PROMPT 

-- ========== TEST PACKAGE LIVRAISONS ==========

PROMPT ========== Test Package livraison_pkg ==========

-- Test fonction comptage livraisons
PROMPT Test 8: Compter livraisons du livreur 1 pour aujourd'hui
DECLARE
    v_count NUMBER;
BEGIN
    v_count := livraison_pkg.get_delivery_count_per_date(
        p_livreur => 1,
        p_dateLiv => SYSDATE
    );
    DBMS_OUTPUT.PUT_LINE('Nombre de livraisons: ' || v_count);
END;
/

-- Test ajout livraison
PROMPT Test 9: Ajouter une livraison
BEGIN
    livraison_pkg.insert_livraison(
        p_nocde => 2,
        p_dateliv => SYSDATE + 2,
        p_livreur => 1,
        p_modepay => 'apres_livraison'
    );
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erreur: ' || SQLERRM);
END;
/

-- Test recherche livraisons
PROMPT Test 10: Rechercher toutes les livraisons
BEGIN
    livraison_pkg.chercher_livraison();
END;
/

PROMPT 

-- ========== TESTS DE VALIDATION ==========

PROMPT ========== Tests de Validation des Règles Métier ==========

-- Test validation prix (doit échouer)
PROMPT Test 11: Tentative ajout article avec prix vente < prix achat (doit échouer)
BEGIN
    pk_articles.ajouterArticle(
        designation_in => 'Article Invalide',
        prixA_in => 100.00,
        prixV_in => 50.00,  -- Prix vente < prix achat
        codetva_in => 1,
        categorie_in => 'Test',
        qtestk_in => 10
    );
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erreur attendue: ' || SQLERRM);
END;
/

-- Test transition état invalide (doit échouer)
PROMPT Test 12: Tentative transition état invalide EC->LI (doit échouer)
BEGIN
    pk_commandes.modifierEtatcde(p_nocde => 1, p_new_etatcde => 'LI');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erreur attendue: ' || SQLERRM);
END;
/

-- Test ajout client doublon (doit échouer)
PROMPT Test 13: Tentative ajout client doublon (doit échouer)
BEGIN
    INSERT INTO clients(noclt, nomclt, prenomclt, adrclt, code_postal, villeclt, telclt)
    VALUES (clients_seq.NEXTVAL, 'Ben Ali', 'Mohamed', 'Test Adresse', 1000, 'Tunis', 12345678);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Erreur attendue: ' || SQLERRM);
END;
/

PROMPT 

-- ========== TESTS DE PERFORMANCE ==========

PROMPT ========== Tests de Performance ==========

-- Test recherche avec index
PROMPT Test 14: Performance recherche clients par ville
DECLARE
    v_start_time NUMBER;
    v_end_time NUMBER;
    v_count NUMBER;
BEGIN
    v_start_time := DBMS_UTILITY.GET_TIME;
    
    SELECT COUNT(*) INTO v_count
    FROM clients
    WHERE villeclt = 'Tunis';
    
    v_end_time := DBMS_UTILITY.GET_TIME;
    
    DBMS_OUTPUT.PUT_LINE('Clients trouvés: ' || v_count);
    DBMS_OUTPUT.PUT_LINE('Temps d''exécution: ' || (v_end_time - v_start_time) || ' centisecondes');
END;
/

-- Test recherche articles par catégorie
PROMPT Test 15: Performance recherche articles par catégorie
DECLARE
    v_start_time NUMBER;
    v_end_time NUMBER;
    v_count NUMBER;
BEGIN
    v_start_time := DBMS_UTILITY.GET_TIME;
    
    SELECT COUNT(*) INTO v_count
    FROM articles
    WHERE categorie = 'Electro';
    
    v_end_time := DBMS_UTILITY.GET_TIME;
    
    DBMS_OUTPUT.PUT_LINE('Articles trouvés: ' || v_count);
    DBMS_OUTPUT.PUT_LINE('Temps d''exécution: ' || (v_end_time - v_start_time) || ' centisecondes');
END;
/

PROMPT 

-- ========== STATISTIQUES FINALES ==========

PROMPT ========== Statistiques de la Base de Données ==========

SELECT 
    'Total Clients' as "Statistique",
    COUNT(*) as "Valeur"
FROM clients
UNION ALL
SELECT 
    'Total Articles',
    COUNT(*)
FROM articles
UNION ALL
SELECT 
    'Total Commandes',
    COUNT(*)
FROM commandes
UNION ALL
SELECT 
    'Commandes En Cours',
    COUNT(*)
FROM commandes
WHERE etatcde = 'EC'
UNION ALL
SELECT 
    'Commandes Prêtes',
    COUNT(*)
FROM commandes
WHERE etatcde = 'PR'
UNION ALL
SELECT 
    'Total Livraisons',
    COUNT(*)
FROM LivraisonCom
UNION ALL
SELECT 
    'Livraisons En Cours',
    COUNT(*)
FROM LivraisonCom
WHERE etatcdel = 'EC';

PROMPT 
PROMPT ========== TESTS TERMINÉS ==========
