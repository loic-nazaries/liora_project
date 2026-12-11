# Projet ABAP Liora — spécification de référence

Ce document présente le texte du projet « Projet Abap Liora.pdf » (5 novembre 2026), reformaté pour faciliter sa lecture. Le numéro de groupe du document source est remplacé par `2384` ; les autres noms et les éventuelles incohérences du document source sont conservés. Les schémas et images ne sont pas reproduits : consultez le PDF original pour les éléments graphiques et leurs relations. Les spécifications ci-dessous décrivent les objectifs du projet, pas nécessairement son état actuel.

## 1. Contexte général

Une entreprise souhaite développer une solution SAP permettant à ses clients de déposer des réclamations concernant les factures qui leur sont adressées. Actuellement, ces réclamations sont reçues par courrier électronique et traitées manuellement par le service comptable. L'entreprise souhaite centraliser et structurer le traitement de ces demandes au moyen d'une solution applicative permettant de :

- Déposer une réclamation concernant une facture.
- Consulter les réclamations déposées.
- Suivre l'état d'avancement des réclamations.
- Analyser et traiter les demandes par les collaborateurs du service comptable.
- Accepter ou refuser une réclamation.

Vous êtes chargé de concevoir et de développer cette solution en utilisant les technologies modernes de développement SAP : ABAP Cloud, Core Data Services (CDS) et ABAP RESTful Application Programming Model (RAP).

## 2. Objectifs pédagogiques

Ce projet a pour objectif de mobiliser et de mettre en pratique l'ensemble des compétences acquises par les étudiants tout au long de leur parcours de formation. Les étudiants devront notamment démontrer leur capacité à :

- Utiliser le dictionnaire ABAP (tables, structures, types de tables, éléments de données et domaines).
- Développer en ABAP moderne et utiliser ABAP SQL, notamment les expressions conditionnelles CASE WHEN et les jointures LEFT OUTER JOIN pour enrichir les données.
- Appliquer les principes de la programmation orientée objet (classes, interfaces et méthodes).
- Respecter les principes et les restrictions du modèle de développement ABAP Cloud.
- Créer des vues CDS (vues d'interface, vues de projection et vues dédiées aux aides à la recherche), définir les comportements associés (Behaviour Definitions) et développer leurs classes d'implémentation (Behaviour Implementation Classes).
- Développer des applications selon le modèle ABAP RESTful Application Programming Model (RAP), en maîtrisant le cycle de vie des données et la gestion des enregistrements en mode Draft.
- Implémenter la logique métier dans les classes d'implémentation des comportements à l'aide de l'EML (Entity Manipulation Language).
- Mettre en œuvre les validations et les déterminations RAP pour automatiser les identifiants et contrôler la cohérence des données, notamment au moyen de contrôles anti-doublons.
- Gérer le comportement dynamique de l'interface utilisateur à l'aide des fonctionnalités de contrôle par instance (Instance Features), notamment pour rendre certains champs modifiables ou non selon l'état de l'enregistrement (création ou modification).
- Créer et configurer des aides à la recherche (Value Helps) à l'aide des annotations de consommation, notamment @Consumption.valueHelpDefinition.
- Créer des Metadata Extensions afin de structurer et de personnaliser l'affichage des applications et des listes dans l'interface utilisateur.
- Exposer les données et les aides à la saisie au moyen de définitions et de liaisons de services (Service Definitions et Service Bindings).
- Publier des services OData V4 et générer des interfaces utilisateur SAP Fiori à partir de ces services.

## 3. Mise en situation professionnelle

SAP S/4HANA propose une solution standard de gestion des litiges clients appelée FSCM Dispute Management. Cette solution permet une gestion avancée des litiges clients, avec notamment des processus de traitement, des règles d'affectation, des workflows et un paramétrage fonctionnel spécifique. Toutefois, l'entreprise ne souhaite pas mettre en œuvre cette solution standard. Ses fonctionnalités et les processus de configuration et de traitement associés dépassent le périmètre de ses besoins opérationnels.

## 4. Besoins fonctionnels de l'entreprise

L'entreprise souhaite simplement disposer d'une application permettant de :

- Centraliser les réclamations des clients concernant leurs factures.
- Enregistrer le motif et la description de chaque réclamation.
- Suivre l'état d'avancement des réclamations.
- Permettre aux collaborateurs du service comptable d'analyser et de traiter les demandes.
- Accepter ou refuser une réclamation.
- Conserver l'historique des demandes et les informations relatives à leur traitement.

Vous devez donc concevoir et développer une application personnalisée, plus simple que FSCM Dispute Management, mais répondant précisément aux besoins opérationnels de l'entreprise.

## 5. Architecture du modèle de données

Le projet repose sur trois entités métier principales : Client, Facture et Réclamation. SAP S/4HANA dispose déjà de modèles de données standards pour la gestion des clients, notamment à travers le Business Partner, ainsi que pour la gestion des factures commerciales au sein du module SD (Sales and Distribution). Toutefois, afin de mettre en pratique les compétences acquises en dictionnaire ABAP, CDS et RAP, vous devrez créer vos propres modèles de données pour les entités Client et Facture. Ces modèles devront intégrer les tables de base de données, les éléments de données (Data Elements), les domaines (Domains), les vues CDS (CDS Views) et les comportements RAP (Behaviour Definitions et Behaviour Implementations) nécessaires à leur gestion. Cette approche pédagogique permet de maîtriser les différentes étapes de conception et de développement d'applications ABAP Cloud, sans dépendre directement des modèles de données standards de SAP S/4HANA.

## 6. Environnement de développement

Ce projet sera intégralement développé dans l'environnement ABAP Cloud, sur la plateforme SAP BTP (Business Technology Platform). Ce choix technologique permet de mettre en œuvre les approches modernes de développement SAP, notamment ABAP moderne, la programmation orientée objet, ABAP SQL, Core Data Services (CDS) et ABAP RESTful Application Programming Model (RAP).

Les compétences acquises dans le cadre de ce projet reposent sur des principes fondamentaux du développement ABAP. Elles sont également utiles dans les environnements SAP S/4HANA On-Premise et SAP S/4HANA Private Cloud, sous réserve des spécificités techniques et des restrictions propres à chaque environnement. Certaines notions et techniques de développement restent également applicables aux systèmes SAP ECC, même si les possibilités offertes par ABAP Cloud, CDS et RAP ne sont pas directement transposables à ces environnements.

Ce projet constitue ainsi une première étape dans la maîtrise des technologies actuelles de développement SAP et dans la compréhension des évolutions des architectures applicatives SAP. Enfin, les compétences acquises pourront être approfondies et adaptées à des scénarios métiers concrets, en fonction des besoins des entreprises, de leurs choix technologiques et des versions de leurs systèmes SAP.

**Remarque :** ABAP Cloud n'est pas un nouveau langage de programmation, mais une nouvelle version modernisée du langage ABAP. Il reprend les principes fondamentaux de l'ABAP classique tout en les enrichissant de nouvelles fonctionnalités et de bonnes pratiques de développement. Le terme « Cloud » ne signifie donc pas que cette technologie est exclusivement réservée aux environnements cloud.

## Tâche 1 — Accès à l’environnement SAP BTP

- Ouvrez SAP Learning Hub, puis connectez-vous à votre compte.
- Accédez au menu My Learning, puis cliquez sur Practice Systems.
- À droite, en bas de l'écran , cliquez sur Browse Practice Systems.
- Dans le champ Search, recherchez le code cours S4D430 puis cliquez dessus.
- Cochez la case « Accept the SAP AI terms » puis cliquez sur Agree and continue.
- Cliquez sur Confirm pour continuer puis sur Close pour accéder au système de cours
- Attendez quelques secondes pour la préparation du système
- Cliquez sur Access et sur l’écran suivant notez votre numéro de groupe 2384
- Cliquez à nouveau sur Access qui ouvrira une URL sur votre navigateur
- Copiez l’URL affichée dans la barre d’adresse du navigateur, puis supprimez la partie /ui#Shell-home à la fin du lien.
- Ouvrez ADT, puis créez un ABAP Cloud Project en utilisant le lien copié précédemment
- Nommez le projet ADT (nom de la connexion) DEV_LIORA_BTP

## Tâche 2 — Création du package ABAP dans SAP BTP

Pour commencer, créez le package ABAP auquel seront rattachés l'ensemble des objets développés dans le cadre de ce projet. Le numéro de groupe est 2384.

**Navigation ADT :** New > ABAP Package

| Property | Value |
| --- | --- |
| Package Name | ZLIORA_2384 |
| Description | Global Package Liora |
| Add Favoris | X |
| Create New Request | Global Transport Liora |

## Tâche 3 — Conception et développement de la gestion des clients

### 1. Création du domaine « Numéro de client »

Créez un domaine afin de définir le format et la longueur du numéro de client utilisé pour identifier chaque client de manière unique.

**Navigation ADT :** New > Other ABAP Objects > Dictionary > Domain

| Property | Value |
| --- | --- |
| Package | ZLIORA_2384 |
| Domain | Z2384CUSTOMERID |
| Description | Customer Id |
| Type | NUMC Length 6 |
| Transport Request | Global Transport Liora |

### 2. Création de l’élément de données « Numéro de client »

Créez un élément de données afin de définir la sémantique du numéro de client et de le rattacher au domaine Z2384CUSTOMERID.

**Navigation ADT :** New > Other ABAP Objects > Dictionary > Data Element

| Property | Value |
| --- | --- |
| Package | ZLIORA_2384 |
| Data Element | Z2384CUSTOMERID |
| Description | Customer Id |
| Domain | Z2384CUSTOMERID |
| Label Short | ID |
| Label Medium | Customer ID |
| Label Long | Customer Number |
| Label Heading | Customer ID |
| Transport Request | Global Transport Liora |

### 3. Création de la table des clients

Créez la table de base de données destinée à stocker les informations relatives aux clients.

**Navigation ADT :** New > Other ABAP Objects > Dictionary > DataBase Table

| Property | Value |
| --- | --- |
| Package | ZLIORA_2384 |
| Table Name | Z2384CUSTOMERS |
| Description | Customers Table |
| Transport Request | Global Transport Liora |

### 4. Création des champs de la table

Ajoutez à la table Z2384CUSTOMERS les champs suivants. Le champ client correspond au mandant SAP. Le champ customer_uuid constitue l’identifiant technique unique de chaque enregistrement. Il sera généré automatiquement lors de la création d'un client. La table doit également contenir les informations relatives au client ainsi que les données techniques permettant de tracer la création et la dernière modification de chaque enregistrement.

| Field | Key | Data Type / Data Element | Properties |
| --- | --- | --- | --- |
| `client` | X | `abap.clnt` | not null |
| `customer_uuid` | X | `sysuuid_x16` | not null |
| `customer_id` | | `Z2384CUSTOMERID` | |
| `name` | | `/dmo/last_name` | |
| `street` | | `/dmo/street` | |
| `postal_code` | | `/dmo/postal_code` | |
| `city` | | `/dmo/city` | |
| `country_code` | | `land1` | |
| `phone_number` | | `/dmo/phone_number` | |
| `email_address` | | `/dmo/email_address` | |
| `created_by` | | `abp_creation_user` | |
| `created_at` | | `abp_creation_tstmpl` | |
| `last_changed_by` | | `abp_locinst_lastchange_user` | |
| `last_changed_at` | | `abp_locinst_lastchange_tstmpl` | |

### 5. Adaptation du domaine « Customer Id »

La table des clients étant créée, retournez dans le domaine Z2384CUSTOMERID et indiquez cette table comme Value Table (Table des valeurs).

**Navigation ADT :** Votre package ZLIORA_2384 > Dictionary > Domain > Z2384CUSTOMERID

| Property | Value |
| --- | --- |
| Domain | Z2384CUSTOMERID |
| Value Table | Z2384CUSTOMERS |

### 6. Génération du Service OData

Lancez la génération automatique des objets ABAP nécessaires à la mise en place du service OData de gestion des clients.

**Tâches :**

1. Lancez la génération des objets du Repository pour votre table de base de données :
   - **Navigation ADT :** Votre Table Z2384CUSTOMERS > Generate ABAP Repository Objects
2. Créez vos objets dans votre package :
   - OData UI Service > Next > Saisissez votre package ZLIORA_2384
3. Renommez votre projet et saisissez un alias à votre Vue CDS
   - General > Project Name > Z2384CUSTOMERS
   - Data Model > CDS Entity Alias > Customers
4. Laissez le système attribuer automatiquement les noms aux autres objets ABAP qui seront générés.

### 7. Implémentation du comportement (Behaviour)

Adaptez la définition du comportement Behaviour Definition ZR_2384CUSTOMERS afin de générer automatiquement le numéro de client lors de la création d'un nouvel enregistrement et de contrôler la validité des données saisies.

**Tâches :**

1. Déclarez le champ CustomerID en lecture seule (read only) afin d'empêcher sa modification par l'utilisateur.
2. Ajoutez une détermination setCustomerID, déclenchée automatiquement lors de la création d'un client (on modify { create; }).
3. Implémentez cette détermination à l’aide d’ABAP SQL et EML :
   - Récupérez le dernier numéro de client enregistré dans la table de base de données.
   - Calculez le numéro suivant en incrémentant cette valeur de 1.
   - Utilisez l'EML pour renseigner automatiquement le champ CustomerID du nouvel enregistrement avec le numéro calculé.
4. Ajouter une validation validateCustomerName, déclenchée lors de la sauvegarde (on save), afin d'obliger l'utilisateur à renseigner le champ Name. Message d'erreur à afficher : "Please enter the customer name".
5. Ajoutez une validation validateEmail, déclenchée lors de la sauvegarde (on save), afin d'obliger l'utilisateur à renseigner le champ EmailAddress. Message d'erreur à afficher : "Please enter the email address".

### 8. Configuration de l'interface utilisateur (UI)

Configurez l'interface utilisateur de l'application afin de :

- Conserver uniquement les filtres sur le numéro de client, le nom, la ville et le pays.
- Masquer dans la liste les données techniques, notamment l'UUID ainsi que les informations relatives à la dernière modification (utilisateur, date et heure).
- Positionner le pays dans la troisième colonne de la liste.

**Navigation ADT :** Package ZLIORA_2384 > Core Data Services > Metadata Extensions > ZC_2384CUSTOMERS

| Field | Annotation | Value |
| --- | --- | --- |
| Street | @UI.selectionField | delete |
| PostalCode | @UI.selectionField | delete |
| PhoneNumber | @UI.selectionField | delete |
| EmailAddress | @UI.selectionField | delete |
| CreatedBy | @UI.selectionField | delete |
| CreatedAt | @UI.selectionField | delete |
| CustomerUUID | @UI.hidden | true |
| LastChangedBy | @UI.hidden | True |
| LastChangedAt | @UI.hidden | True |
| CountryCode | @UI.lineItem.position | 35 |

## Tâche 4 — Conception et développement de la gestion des factures clients

### 1. Création d'une CDS Search Help pour la recherche du numéro de client

Créez une vue CDS de type Value Help permettant de rechercher un client à partir de son numéro ou de son nom.

**Navigation ADT :** New > Other ABAP Objects > Core Data Services > Data Definition > Entity View Data Definition Creation

| Propriété | Valeur |
| --- | --- |
| Package | ZLIORA_2384 |
| Entity View | ZI_2384_CUSTOMERS_SH |
| Description | Customer Search Help |
| Reference (Customer Table) | Z2384customers |
| Transport Request | Global Transport Liora |

Entity View Implementation

| Propriété | Valeur |
| --- | --- |
| Annotation Header | @Search.searchable: true |
| Entity View Field 1 | customer_id |
| Entity View Field 2 | name |

### 2. Création de la table des factures clients

Créez la table de base de données destinée à stocker les informations relatives aux factures clients.

**Navigation ADT :** New > Other ABAP Objects > Dictionary > DataBase Table

| Property | Value |
| --- | --- |
| Package | ZLIORA_2384 |
| Table Name | Z2384INVOICES |
| Description | Invoices Table |
| Transport Request | Global Transport Liora |

### 3. Création des champs de la table

Ajouter à la table les champs ci-dessous. Le champ client désigne le mandant, tandis que le champ invoice_uuid est un identifiant unique généré automatiquement à chaque nouvel enregistrement. La table doit également inclure le nom de l'utilisateur ainsi que la date et l'heure de création et de modification.

| Field | Key | Data Type / Data Element | Properties |
| --- | --- | --- | --- |
| `client` | X | `abap.clnt` | not null |
| `invoice_uuid` | X | `sysuuid_x16` | not null |
| `invoice_id` | | `abap.numc(10)` | |
| `customer_id` | | `Z2384customerid` | |
| `invoice_date` | | `abap.dats` | |
| `amount` | | `abap.curr(15,2)` | `@Semantics.amount.currencyCode: currency` |
| `currency` | | `waers` | |
| `comment` | | `abap.char(50)` | |
| `created_by` | | `abp_creation_user` | |
| `created_at` | | `abp_creation_tstmpl` | |
| `last_changed_by` | | `abp_locinst_lastchange_user` | |
| `last_changed_at` | | `abp_locinst_lastchange_tstmpl` | |

### 4. Génération du Service OData

Lancez la génération automatique des objets ABAP nécessaires à la mise en place du service OData de gestion des factures clients.

**Tâches :**

1. Lancez la génération des objets du Repository pour votre table de base de données :
   - **Navigation ADT :** Votre Table Z2384INVOICES > Generate ABAP Repository Objects
2. Créez vos objets dans votre package :
   - OData UI Service > Next > Saisissez votre package ZLIORA_2384
3. Renommez votre projet et saisissez un alias à votre Vue CDS
   - General > Project Name > Z2384INVOICES
   - Data Model > CDS Entity Alias > Invoices
4. Laissez le système attribuer automatiquement les noms aux autres objets ABAP qui seront générés.

### 5. Affectation de l’aide à la recherche au champ CustomerID

Associez l’aide à la recherche précédemment créés au champ CustomerID de la vue CDS ZC2384INVOICES, afin de permettre la recherche et la sélection d'un client à partir de son numéro et de son nom.

**Navigation ADT :** Package ZLIORA_2384 > Core Data Services > Data Definition > ZC2384INVOICES Field CustomerID

| Propriété | Valeur |
| --- | --- |
| Annotation | @Consumption.valueHelpDefinition |
| Parameter Entity Name | ZI_2384_CUSTOMERS_SH |
| Parameter Entity Element | CustomerID |

### 6. Implémentation du comportement (Behaviour)

Adaptez la définition de comportement (Behaviour Definition ZR_2384INVOICES) afin de générer automatiquement le numéro de facture lors de la création d'un nouvel enregistrement, et de valider que le numéro de client est renseigné et que le montant saisi est positif et non nul.

**Tâches :**

1. Rendre le champ InvoiceID non modifiable par l'utilisateur (read only).
2. Ajoutez au Behaviour une détermination setInvoiceID, déclenchée automatiquement lors de la création d'une facture (on modify { create; }).
3. Implémentez cette détermination en utilisant ABAP SQL afin de récupérer le dernier numéro de facture enregistré dans la base de données, puis de calculer le numéro suivant en l'incrémentant de un. Utilisez l’ EML pour renseigner le champ InvoiceID du nouvel enregistrement avec la valeur calculée.
4. Implémentez une validation validateCustomerId en utilisant ABAP SQL afin de contrôler le contenu du champ CustomerId avec une valeur valide lors de la sauvegarde (on save), affichez un message « Please enter a valid customer number » lorsque le numéro de client n’est pas valide.
5. Implémentez une validation validateAmountCurrency lors de la sauvegarde (on save) afin de vérifier que le montant de la facture (Amount) est strictement positif et que la devise (Currency) est obligatoirement renseignée. Affichez un message d'erreur lorsque l'une de ces conditions n'est pas respectée.

### 7. Exposition de l’aide à la recherche des clients dans la définition du service

Exposez l’aide à la recherche ZI_2384_CUSTOMERS_SH dans la définition de votre service.

**Navigation ADT :** Package ZLIORA_2384 > Business Services > Service Definitions > ZUI_Z2384INVOICES_O4 Service Definition

```text
Expose                           ZI_2384_CUSTOMERS_SH
```

### 8. Configuration de l'interface utilisateur

Configurez l'écran d'affichage de l'application en conservant uniquement les filtres sur le numéro de facture, le numéro de client et la date de facture. Masquez dans la liste les données techniques telles que l'UUID ainsi que l'utilisateur et la date de dernière modification.

**Navigation ADT :** Package ZLIORA_2384 > Core Data Services > Metadata Extensions > ZC_2384INVOICES

| Field | Annotation | Value |
| --- | --- | --- |
| Amount | @UI.selectionField | Delete |
| Currency | @UI.selectionField | Delete |
| CreatedBy | @UI.selectionField | Delete |
| CreatedAt | @UI.selectionField | Delete |
| Comment | @UI.selectionField | Delete |
| InvoiceUUID | @UI.hidden | True |
| LastChangedBy | @UI.hidden | True |
| LastChangedAt | @UI.hidden | True |

## Tâche 5 — Développement de la gestion des réclamations clients

### 1. Création d’un domaine « Statut de réclamation »

Créez le domaine Z2384CLAIMSTATUS afin de définir les différentes valeurs possibles du statut d'une réclamation.

**Navigation ADT :** New > Other ABAP Objects > Dictionary > Domain

| Property | Value |
| --- | --- |
| Package | ZLIORA_2384 |
| Domain | Z2384CLAIMSTATUS |
| Description | Customer Claim Status |
| Type | CHAR Length 1 |
| Transport Request | Global Transport Liora |

Renseignez les valeurs fixes correspondant aux différents statuts de réclamation, comme indiqué ci- dessous :

| Fixed Value | Description |
| --- | --- |
| N | New |
| P | In Progress |
| A | Approved |
| R | Rejected |
| C | Closed |

### 2. Création d’un élément de données « Statut de réclamation »

Créez un élément de données Z2384CLAIMSTATUS basé sur le domaine Z2384CLAIMSTATUS afin de définir la sémantique du statut de réclamation

**Navigation ADT :** New > Other ABAP Objects > Dictionary > Data Element

| Property | Value |
| --- | --- |
| Package | ZLIORA_2384 |
| Data Element | Z2384CLAIMSTATUS |
| Description | Customer Claim Status |
| Domain | Z2384CLAIMSTATUS |
| Label Short | Status |
| Label Medium | Claim Status |
| Label Long | Customer Claim Status |
| Label Heading | Status |
| Transport Request | Global Transport Liora |

### 3. Création de la table des statuts des réclamations

Créez une table de base de données destinée à stocker les différents statuts des réclamations ainsi que les informations techniques associées.

**Navigation ADT :** New > Other ABAP Objects > Dictionary > DataBase Table

| Propriété | Valeur |
| --- | --- |
| Package | ZLIORA_2384 |
| Table Name | Z2384CLAIMSTAT |
| Description | Claim Status |
| Transport Request | Global Transport Liora |

Ajoutez les champs suivants à la table.

| Field | Key | Data Type / Data Element | Properties |
| --- | --- | --- | --- |
| `client` | X | `abap.clnt` | not null |
| `language` | X | `abap.lang` | not null |
| `status` | X | `Z2384CLAIMSTATUS` | |
| `description` | | `abap.char(40)` | |
| `created_by` | | `abp_creation_user` | |
| `created_at` | | `abp_creation_tstmpl` | |
| `last_changed_by` | | `abp_locinst_lastchange_user` | |
| `last_changed_at` | | `abp_locinst_lastchange_tstmpl` | |

### 4. Création d’une classe de mise à jour des statuts

Dans cette étape, il n'est pas nécessaire de développer une application pour mettre à jour les statuts dans la table. Nous mettrons toutefois en pratique plusieurs notions ABAP : la déclaration de classes, les types de tables, les tables internes, ABAP SQL ainsi que l'utilisation de la console ADT. Créer la classe ZCL_2384_UPDSTAT pour mettre à jour la table de base de données définissant les différents statuts possibles des réclamations.

**Navigation ADT :** Votre package ZLIORA_2384 > New > ABAP Class

| Propriété | Valeur |
| --- | --- |
| Package | ZLIORA_2384 |
| Class Name | ZCL_2384_UPDSTAT |
| Description | Update Claim Status |
| Interface > Add | IF_OO_ADT_CLASSRUN |
| Transport Request | Global Transport Liora |

**Tâches :**

1. Implémentez la méthode if_oo_adt_classrun~main pour mettre à jour la table de BD des statuts.
2. Déclarez une variable locale de type table interne HASHED TABLE, utilisant une structure identique à celle de votre table de base de données Z2384CLAIMSTAT.
3. Alimentez la table interne avec les cinq enregistrements ci-dessous en utilisant la nouvelle syntaxe ABAP (opérateur VALUE) :

   | Language | Status | Description |
   | --- | --- | --- |
   | E | P | In Process |
   | E | N | New |
   | E | A | Approved |
   | E | R | Rejected |
   | E | C | Closed |

   Alimentez aussi les champs :

   - `client` avec `sy-mandt`.
   - `created_by` avec `cl_abap_context_info=>get_user_technical_name( )`.
   - `created_at` avec `cl_abap_context_info=>get_system_date( )`.

4. Utilisez l'instruction ABAP SQL MODIFY pour insérer ou mettre à jour les enregistrements de la table de base de données à partir de votre table interne.

### 5. Création d’une vue CDS d’aide à la recherche pour la recherche des statuts

Créez une vue CDS de type Value Help permettant de rechercher les statuts de réclamation et d'afficher leur description associée. Dans la définition de la vue de recherche, filtrez les résultats en fonction de la langue de connexion de l'utilisateur afin de n'afficher que les descriptions des statuts dans cette langue.

**Navigation ADT :** New > Other ABAP Objects > Core Data Services > Data Defintion > Entity View Data Definition Creation

| Propriété | Valeur |
| --- | --- |
| Package | ZLIORA_2384 |
| Entity View | ZI_2384_CLAIMSTATUS_SH |
| Description | Claim Status Search Help |
| Reference (Status Table) | Z2384CLAIMSTAT |
| Transport Request | Global Transport Liora |

Entity View Implementation

| Propriété | Valeur |
| --- | --- |
| Annotation Header | @Search.searchable: true |
| Entity View Field 1 | status |
| Entity View Field 2 | description |
| Filtre : where language | = $session.system_language |

### 6. Création de la table des réclamations clients

Maintenant que vos vues CDS d'aide à la recherche sont créées, créez la table permettant de gérer les réclamations des factures clients.

**Navigation ADT :** New > Other ABAP Objects > Dictionary > DataBase Table

| Property | Value |
| --- | --- |
| Package | ZLIORA_2384 |
| Table Name | Z2384CUSTCLAIMS |
| Description | Customer Claims Table |
| Transport Request | Global Transport Liora |

### 7. Création des champs de la table

Ajouter à la table les champs suivants. Le champ client désigne le mandant, tandis que le champ claim_uuid est un identifiant unique généré automatiquement à chaque nouvel enregistrement. La table doit également inclure le nom de l'utilisateur ainsi que la date et l'heure de création et de modification.

| Field | Key | Data Type / Data Element | Properties |
| --- | --- | --- | --- |
| `client` | X | `abap.clnt` | not null |
| `claim_uuid` | X | `sysuuid_x16` | not null |
| `claim_id` | | `abap.numc(10)` | |
| `customer_id` | | `Z2384customerid` | |
| `customer_name` | | `abap.char(80)` | |
| `invoice_id` | | `abap.numc(10)` | |
| `reason` | | `abap.char(100)` | |
| `status` | | `Z2384claimstatus` | |
| `created_by` | | `abp_creation_user` | |
| `created_at` | | `abp_creation_tstmpl` | |
| `last_changed_by` | | `abp_locinst_lastchange_user` | |
| `last_changed_at` | | `abp_locinst_lastchange_tstmpl` | |

### 8. Création d’une vue CDS d’aide à la recherche des factures

Créez une vue CDS de type Value Help permettant de rechercher les factures existantes afin de sélectionner celle qui sera associée à une nouvelle réclamation.

**Navigation ADT :** New > Other ABAP Objects > Core Data Services > Data Defintion > Entity View Data Definition Creation

| Propriété | Valeur |
| --- | --- |
| Package | ZLIORA_2384 |
| Entity View | ZI_2384_INVOICES_SH |
| Description | Invoices Search Help |
| Reference (Invoice Table) | Z2384INVOICES |
| Transport Request | Global Transport Liora |

Entity View Implementation

| Propriété | Valeur |
| --- | --- |
| Annotation Header | @Search.searchable: true |
| Entity View Field 1 | invoice_id |
| Entity View Field 2 | customer_id |
| Entity View Field 3 | name |
| Entity View Field 4 | ClaimInProgress |

**Tâches :**

1. Créez une vue CDS de type View Entity dédiée à la recherche des factures.
2. Définissez la table des factures comme source principale de la vue.
3. Réalisez une jointure externe gauche (LEFT OUTER JOIN) avec la table des clients afin de récupérer le nom du client associé à chaque facture.
4. Ajoutez une deuxième jointure externe gauche (LEFT OUTER JOIN) avec la table des réclamations afin de vérifier si une réclamation existe déjà pour la facture concernée.
5. Limitez cette vérification aux réclamations ayant le statut « Nouveau » (N) ou « En cours » (P).
6. Définissez le numéro de facture comme clé de la vue.
7. Ajoutez les champs permettant d'afficher le numéro de facture, l'identifiant du client et son nom.
8. Utilisez une expression CASE pour déterminer si une réclamation est déjà en cours et afficher « Yes » ou « No ».

### 9. Génération du Service OData

Lancez la génération automatique des objets ABAP nécessaires à la création du service OData de gestion des réclamations clients.

**Tâches :**

1. Lancez la génération des objets du Repository pour votre table de base de données :
   - **Navigation ADT :** Votre Table Z2384CUSTCLAIMS > Generate ABAP Repository Objects
2. Créez vos objets dans votre package :
   - OData UI Service > Next > Saisissez votre package ZLIORA_2384
3. Renommez votre projet et saisissez un alias à votre Vue CDS
   - General > Project Name > Z2384CUSTCLAIMS
   - Data Model > CDS Entity Alias > Claims
4. Laissez le système attribuer automatiquement un nom à tous les objets du Repository qui seront générés.

### 10. Exposition des aides à la recherche dans la définition du service réclamation

Exposez les vues CDS d'aide à la recherche des factures et des statuts dans la définition de votre service.

**Navigation ADT :** Package ZLIORA_2384 > Business Services > Service Definitions > ZUI_Z2384CUSTCLAIMS_O4 Service Definition

| Propriété | Valeur |
| --- | --- |
| Expose | ZI_2384_CLAIMSTATUS_SH |
| Expose | ZI_2384_INVOICES_SH |

### 11. Affectation des aides à la recherche aux champs InvoiceID et Status

Rattachez les deux aides à la recherche précédemment créées aux champs InvoiceID et Status dans la Metadata Extension ZC2384CUSTCLAIMS, afin de permettre la recherche et la sélection des factures et des statuts existants.

**Navigation ADT :** Package ZLIORA_2384 > Core Data Services > MetaData Extensions > ZC2384CUSTCLAIMS Aide à la recherche pour le numéro de facture Field InvoiceID

| Propriété | Valeur |
| --- | --- |
| Annotation | @Consumption.valueHelpDefinition |
| Parameter Entity Name | ZI_2384_INVOICES_SH |
| Parameter Field Name | invoice_id |

Aide à la recherche pour le statut Field Status

| Propriété | Valeur |
| --- | --- |
| Annotation | @Consumption.valueHelpDefinition |
| Parameter Entity Name | ZI_2384_CLAIMSTATUS_SH |
| Parameter Field Name | status |

#### Configuration de l'interface utilisateur (UI)

Configurez l'écran de l'application en conservant uniquement les filtres sur le numéro de réclamation, le numéro de client, le nom du client et le statut de la réclamation. Masquez dans la liste les données techniques telles que l'UUID ainsi que l'utilisateur et la date de dernière modification.

| Field | Annotation | Value |
| --- | --- | --- |
| Reason | @UI.selectionField | Delete |
| LastCreatedBy | @UI.selectionField | Delete |
| LastCreateddAt | @UI.selectionField | Delete |
| ClaimUUID | @UI.hidden | True |
| LastChangedBy | @UI.hidden | True |
| LastChangedAt | @UI.hidden | True |

### 12. Implémentation du comportement (Behaviour)

Adaptez la définition du Behaviour Definition ZR_2384CUSTCLAIMS afin de permettre la génération automatique du numéro de réclamation lors de la création d’un nouvel enregistrement et de mettre en place les déterminations et les validations nécessaires au contrôle des données.

**Tâches :**

1. Rendez les champs système et calculés non modifiables par l'utilisateur (read only) :
   - Marquez les champs ClaimID, CustomerName, CustomerID et ClaimUUID en lecture seule permanente.
   - Configurez le champ InvoiceID avec un contrôle dynamique par instance (Instance Features) afin qu'il soit modifiable lors de la création, puis automatiquement en lecture seule lors de la modification d'une réclamation existante.
   - Marquez les champs Reason et Status comme obligatoires (mandatory).
2. Ajoutez au Behaviour les déterminations automatiques :
   - setClaimID on modify { create; } et setCustomerName on save { create; field InvoiceID; } : déclenchées automatiquement lors de la modification à la création (on modify { create; }).
   - setCustomerID : déclenchée automatiquement lors de la sauvegarde (on save { create; field InvoiceID; }) pour déterminer le client à partir de la facture saisie.
3. Implémentez les déterminations en utilisant ABAP SQL et l'EML :
   - setClaimID : récupérez le dernier numéro de réclamation depuis la table de base de données Z2384CUSTCLAIMS pour calculer le suivant, puis mettez à jour le champ ClaimID via EML.
   - setCustomerName : lisez le numéro de client et récupérez son nom depuis la table de référence Z2384CUSTOMERS, puis mettez à jour le champ CustomerName via EML.
   - setCustomerID : lisez la facture saisie et récupérez son numéro de client associé depuis la table de référence Z2384INVOICES, puis mettez à jour automatiquement le champ CustomerID via EML.
4. Implémentez la validation validateReasonStatus :
   - Contrôlez lors de la sauvegarde (on save) que les champs Reason et Status ne sont pas vides (valeurs initiales). Bloquez le Save et affichez le message d'erreur : "Reason and Status are mandatory." si l'un des deux manque.
5. Implémentez la validation validateInvoiceId pour sécuriser la facture (3 contrôles) :
   - Contrôle d'existence : Vérifiez à l'aide d'un SELECT dans la table Z2384INVOICES que le numéro saisi existe. Si ce n'est pas le cas, affichez le message : "Please enter a valid Invoice Number".
   - Contrôle anti-doublon : Vérifiez dans la table de base de données Z2384CUSTCLAIMS qu'aucune réclamation active (statut N ou P) n'existe déjà pour cette facture. Si un dossier est trouvé, bloquez le Save et affichez dynamiquement le message : "A claim already exists for this invoice".
   - Validez que la lettre saisie dans le champ Status fait strictement partie des valeurs autorisées (N, P, A, R, C). Si la valeur n'est pas correcte, bloquez la sauvegarde et affichez le message : "Invalid status. Allowed values are N, A, P, C, or R.".
