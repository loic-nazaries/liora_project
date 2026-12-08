# Agent guidance

## Project context

This repository contains an SAP BTP ABAP Cloud project managed with abapGit. SAP objects live in `src/`. The business model covers customers, invoices, and customer claims; CDS root entities and projections implement the data interface, RAP behaviour definitions and handler classes implement transactional behaviour, and OData V4 UI services expose the applications.

Consult the [project specification](docs/project-specification.md) for the original requirements and tasks. It is an extracted reference, not proof that every requirement is implemented; inspect the current objects before making changes.

Supplementary tasks were implemented:

- Validation of a correct customer email address format using a regular expression in the relevant behaviour implementation.
- Support for French language in the claim status value help and status descriptions.

## Change guidance

- Inspect the related table, CDS root and projection entities, behaviour definitions, and handler classes before changing a business object. Keep field names and mappings aligned across these layers.
- Follow the existing RAP patterns: managed behaviour, draft handling, `strict ( 2 )`, EML for transactional operations, and reported/failed messages for validation results.
- Update service definitions, bindings, or value-help entities when a change affects the OData interface or Fiori consumers.
- Preserve the project's claim rules: valid customer and invoice references, positive invoice amounts with currency, required claim reason and status, valid status codes (`N`, `P`, `A`, `R`, `C`), and at most one active (`N` or `P`) claim per invoice.
- Keep generated identifiers and audit fields read-only to consumers where the behaviour definition specifies this.
- Edit the abapGit source artifacts in `src/` and keep related object metadata consistent. Avoid hand-editing generated metadata unless the change requires it.
- Keep changes focused. Do not introduce local build or test tooling unless the task requires it.

## Validation

This repository has no local ABAP compiler or test runner. In an SAP ABAP Cloud environment, activate changed objects, run the applicable ABAP Test Cockpit checks, and execute relevant ABAP Unit tests when available. Report any validation that could not be run.

> **Note**: Because this repository is managed with abapGit and contains only serialized SAP objects, local compilation or testing is not possible. Validation must be performed in an SAP ABAP Cloud environment by pushing changes to the source, then pulling the changes from ADT and activating the objects there.
