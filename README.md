# G_LivraisonCom - Système de Gestion des Commandes et Livraisons

Base de données Oracle pour la gestion des commandes et livraisons d'une entreprise de commerce électronique.

**Développé par** : Abderrahmen Ghroubi 

## Objectif

Système complet de gestion des processus de commande et livraison avec contraintes métier avancées.

## Tables Principales

### Structure de Base
- **ARTICLES** : Produits (refart, designation, prixA, prixV, categorie, qtestk)
- **CLIENTS** : Clients (noclt, nomclt, adrclt, code_postal, villeclt, telclt)
- **COMMANDES** : Commandes (nocde, noclt, datecde, etatcde)
- **LIGCDES** : Lignes de commande (nocde, nolig, refart, qtecde)
- **LIVRAISONCOM** : Livraisons (nocde, dateliv, livreur, modepay, etatcdel)
- **PERSONNEL** : Employés (idpers, nompers, codeposte, login, motP)

### États des Commandes
| Code | État | Transitions |
|------|------|-------------|
| **EC** | En Cours | → PR, AN |
| **PR** | Prête | → LI, AN, AL |
| **LI** | Livrée | → SO |
| **SO** | Soldée | Final |
| **AN** | Annulée | Final |
| **AL** | Annulée Livraison | Final |

## Règles Métier

### Contraintes Principales
- **Livraisons** : Max 15 commandes/jour/ville par livreur
- **Modifications** : Quantités modifiables sous 24h uniquement
- **Horaires** : Modifications avant 9h (matin) ou 14h (après-midi)
- **Prix** : Prix vente > Prix achat obligatoire
- **Dates** : Livraisons dans le futur uniquement

### Validation Automatique
- **Triggers** pour transitions d'états
- **Contrôles** de charge livreurs
- **Validation** formats téléphone (8 chiffres)
- **Historique** automatique des annulations

## Packages PL/SQL

### pk_commandes
```sql
PROCEDURE ajouterCommande(p_noclt NUMBER);
PROCEDURE modifierEtatcde(p_nocde NUMBER, p_new_etatcde CHAR);
PROCEDURE annuler_commande(p_nocde NUMBER);
```

### livraison_pkg
```sql
PROCEDURE insert_livraison(p_nocde NUMBER, p_dateliv DATE, p_livreur NUMBER, p_modepay VARCHAR);
PROCEDURE update_livraison(p_nocde NUMBER, p_dateLiv DATE, p_livreur NUMBER);
FUNCTION get_delivery_count_per_date(p_livreur NUMBER, p_dateLiv DATE) RETURN NUMBER;
```

### pk_articles
```sql
PROCEDURE ajouterArticle(designation_in VARCHAR2, prixA_in NUMBER, prixV_in NUMBER, ...);
PROCEDURE update_article(refart_in CHAR, prixA_in NUMBER, ...);
PROCEDURE supprimerarticle(v_refart CHAR);
```

## Installation

### Prérequis
- Oracle Database 11g+
- Privilèges CREATE TABLE, SEQUENCE, TRIGGER

### Étapes
1. **Tables** : Exécuter scripts de création
2. **Séquences** : Auto-incrémentation des clés
3. **Index** : Optimisation des requêtes
4. **Triggers** : Validation des règles métier
5. **Données** : Insertion des données de test

## Exemples d'Usage

```sql
-- Ajouter une commande
BEGIN pk_commandes.ajouterCommande(p_noclt => 1); END;

-- Créer une livraison
BEGIN livraison_pkg.insert_livraison(1, SYSDATE+1, 1, 'apres_livraison'); END;

-- Rechercher articles par catégorie
BEGIN pk_articles.chercherarticle(categorie_in => 'Electro'); END;
```

## Fonctionnalités

- **Workflow automatisé** des états de commandes
- **Contrôle de charge** des livreurs
- **Validation temps réel** des règles métier
- **Historique complet** des annulations
- **Gestion des stocks** et prix
- **Optimisation** avec index et séquences

## Développé par

**Abderrahmen Ghroubi** 
