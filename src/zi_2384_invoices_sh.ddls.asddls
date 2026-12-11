@AbapCatalog.viewEnhancementCategory: [ #NONE ]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Invoices Search Help'
@Metadata.ignorePropagatedAnnotations: true
@Search.searchable: true
define view entity ZI_2384_INVOICES_SH
  as select distinct from z2384invoices   as Invoices

    left outer join       z2384customers  as Customers
      on Invoices.customer_id = Customers.customer_id

    left outer join       z2384custclaims as Claims
      on  Invoices.invoice_id = Claims.invoice_id
      and (
         Claims.status        = 'N'
         or Claims.status     = 'P'
      )

{
  key Customers.customer_uuid        as CustomerUuid,
      @Search.defaultSearchElement: true
      @EndUserText.label: 'Invoice ID'
  key Invoices.invoice_id            as InvoiceId,
      Invoices.customer_id           as CustomerId,

      @EndUserText.label: 'Last Name'
      Customers.name                 as CustomerName,

      @EndUserText.label: 'Claim in Progress'
      case
        when Claims.status = 'P' then 'Yes'
        else 'No'
      end                            as ClaimInProgress
}

// define view entity zi_2384_invoices_sh
//   as select from z2384invoices
//   association [1..1] to z2384customers  as _Customer      on $projection.CustomerId = _Customer.customer_id
//   association [1..1] to z2384custclaims as _CustomerClaim on $projection.InvoiceId = _CustomerClaim.invoice_id
// {
//   key _Customer.customer_uuid         as CustomerUuid,
//       @Search.defaultSearchElement: true
//   key invoice_id            as InvoiceId,
//       @Search.defaultSearchElement: true
//       customer_id           as CustomerId,
//       invoice_date          as InvoiceDate,
//       @Semantics.amount.currencyCode: 'Currency'
//       amount                as Amount,
//       currency              as Currency,
//       comments              as Comments,
//       created_by            as CreatedBy,
//       created_at            as CreatedAt,
//       local_last_changed_by as LocalLastChangedBy,
//       local_last_changed_at as LocalLastChangedAt,
//       last_changed_at       as LastChangedAt,

//       _Customer.name        as CustomerName,

//       _Customer,
//       _CustomerClaim,

//       case
//         when _CustomerClaim.status = 'P' then 'Yes'
//         else 'No'
//       end                            as ClaimInProgress
// }
// where
//      _CustomerClaim.status = 'N'
//   or _CustomerClaim.status = 'P'
