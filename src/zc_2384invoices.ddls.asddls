@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@EndUserText: {
  label: 'Invoices'
}
@ObjectModel: {
  sapObjectNodeType.name: 'Z2384INVOICES'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_2384INVOICES
  provider contract transactional_query
  as projection on ZR_2384INVOICES
  association [1..1] to ZR_2384INVOICES as _BaseEntity on $projection.INVOICEUUID = _BaseEntity.INVOICEUUID
{
  key InvoiceUUID,
  InvoiceID,
  @Consumption.valueHelpDefinition: [ {
    entity.element: 'CustomerId', 
    entity.name: 'ZI_2384_CUSTOMERS_SH', 
    useForValidation: true
  } ]
  CustomerID,
  InvoiceDate,
  @Semantics: {
    amount.currencyCode: 'Currency'
  }
  Amount,
  @Consumption: {
    valueHelpDefinition: [ {
      entity.element: 'Currency', 
      entity.name: 'I_CurrencyStdVH', 
      useForValidation: true
    } ]
  }
  Currency,
  @Consumption: {
    valueHelpDefinition: [ {
      entity.element: 'Currency', 
      entity.name: 'I_CurrencyStdVH', 
      useForValidation: true
    } ]
  }
  Comments,
  @Semantics: {
    user.createdBy: true
  }
  CreatedBy,
  @Semantics: {
    systemDateTime.createdAt: true
  }
  CreatedAt,
  @Semantics: {
    user.localInstanceLastChangedBy: true
  }
  LocalLastChangedBy,
  @Semantics: {
    systemDateTime.localInstanceLastChangedAt: true
  }
  LocalLastChangedAt,
  @Semantics: {
    systemDateTime.lastChangedAt: true
  }
  LastChangedAt,
  _BaseEntity
}
