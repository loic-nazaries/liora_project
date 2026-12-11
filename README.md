# Liora Customer Claims

SAP BTP ABAP Cloud project for managing customers, invoices, and customer claims. The application uses CDS and the ABAP RESTful Application Programming Model (RAP) to expose business data through OData V4 UI services for SAP Fiori applications.

## Main objectives

- Maintain customer and invoice records with generated identifiers.
- Let customers submit and review claims linked to their invoices.
- Let accounting staff track claims and approve, reject, or close them.
- Keep claim status and history available throughout the workflow.
- Provide a consistent, validated business interface for Fiori applications.

## Functional scope and business rules

- **Customers:** Maintain customer identity and contact details.
- **Invoices:** Link each invoice to a customer; require a positive amount and currency.
- **Claims:** Link each claim to a valid invoice and its customer; require a reason and a valid status.
- **Claim statuses:** `N` (New), `P` (In Progress), `A` (Approved), `R` (Rejected), and `C` (Closed).
- **Duplicate prevention:** Permit no more than one active (`N` or `P`) claim for an invoice.
- Generate customer, invoice, and claim identifiers, and retain created/changed audit information.

## Main tasks

1. Define customer, invoice, and claim persistence models and their CDS root and projection views.
2. Implement RAP behaviour for draft editing, identifier assignment, validations, and claim workflow rules.
3. Expose the business objects and relevant value helps through OData V4 services.
4. Generate or configure SAP Fiori applications for maintaining customers and invoices and processing claims.
5. Validate the complete workflow: create customers and invoices, submit claims, prevent invalid or duplicate claims, and update claim status.

## Repository layout

- `src/` contains ABAP Cloud objects serialized by abapGit, including tables, domains, data elements, CDS entities, RAP behaviour, handler classes, and OData service artifacts.
- [Project specification](docs/project-specification.md) contains the text extracted from the original project PDF.
- `.abapgit.xml` configures the repository folder used for the serialized SAP objects.
- `AGENTS.md` provides repository-specific guidance for future code changes.

## Fiori applications and launchpad sandbox

The Fiori front end lives in a [separate repository](https://github.com/loic-nazaries/liora_project_fiori).

- Three SAP Fiori elements apps (Customers, Invoices, Claims) were generated from the OData V4 metadata of the services exposed by this project (`zui_z2384customers_o4` -> [customers-metadata.xml](./customers-metadata.xml), `zui_z2384invoices_o4` -> [invoices-metadata.xml](./invoices-metadata.xml), `zui_z2384custclaims_o4` -> [claims-metadata.xml](./claims-metadata.xml)), so the UI follows the RAP annotations and behaviour.
- A local launchpad sandbox (`launchpad/` in that repository) shows the three apps as tiles in one browser window and proxies requests to the ABAP backend.
- Start it with `npm start` in `launchpad/`, then open `http://localhost:18080/index.html`.
- The sandbox is for development only and works on live backend data.

> Alternatively, the Fiori apps can be accessed directly **from this repo** with the [Liora App Launcher](./liora-app-launcher.html) by opening the `HTML` page in a browser window, without starting the local launchpad sandbox.

## French support

- Customer, invoice, and claim messages use the `Z2384_CUSTOMER_MSG`, `Z2384_INVOICE_MSG`, and `Z2384_CLAIM_MSG` message classes. Their abapGit objects contain English and French texts.
- The [translation file](./Z2384_TRANSL.xlf) contains English-to-French translations exported from the **Maintain Translations app**, including CDS labels, metadata labels, data elements, domain values, and messages for customer, invoice and claim objects.
- To update translations, import and activate the relevant objects in SAP, refresh the project in **Maintain Translations**, and download a new XLIFF file. Translate the texts, upload and publish the file, then synchronize the resulting SAP objects with abapGit. The XLIFF file is outside `src/` and is not imported automatically by abapGit.
- The claim status value help (`ZI_2384_CLAIMSTATUS_SH`) returns status descriptions in the session language.
- Status descriptions are language-dependent rows in table `Z2384CLAIMSTAT`. The status codes (`N`, `P`, `A`, `R`, `C`) are language-independent and must not change, because backend validation and the active-claim rule depend on them.
- Further languages also require one status-description row per code and language. Translated texts must be available in the target SAP system and the user session must request the corresponding language.

## Development

Use an SAP ABAP Cloud environment to import and activate the objects. Run the available ABAP Test Cockpit checks and relevant ABAP Unit tests there; this repository does not include a local build or test runner.
