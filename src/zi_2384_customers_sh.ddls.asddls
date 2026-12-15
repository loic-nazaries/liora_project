@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Customer Search Help'
@Metadata.ignorePropagatedAnnotations: true
@Search.searchable: true
define view entity ZI_2384_customers_sh
  as select from z2384customers
{
      @UI.hidden: true
  key customer_uuid         as CustomerUuid,
      @Search.defaultSearchElement: true
      customer_id           as CustomerId,
      @EndUserText.label: 'Last Name'
      name                  as Name
}
