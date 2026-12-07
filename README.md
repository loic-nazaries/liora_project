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

## Development

Use an SAP ABAP Cloud environment to import and activate the objects. Run the available ABAP Test Cockpit checks and relevant ABAP Unit tests there; this repository does not include a local build or test runner.
