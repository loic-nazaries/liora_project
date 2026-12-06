@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Customer Search Help'
@Metadata.ignorePropagatedAnnotations: true
@Search.searchable: true
define view entity ZI_2384_customers_sh
  as select from z2384customers
{
  key customer_uuid         as CustomerUuid,
      @Search.defaultSearchElement: true
      customer_id           as CustomerId,
      name                  as Name
//      street                as Street,
//      postal_code           as PostalCode,
//      city                  as City,
//      country_code          as CountryCode,
//      phone_number          as PhoneNumber,
//      email_address         as EmailAddress,
//      created_by            as CreatedBy,
//      created_at            as CreatedAt,
//      local_last_changed_by as LocalLastChangedBy,
//      local_last_changed_at as LocalLastChangedAt,
//      last_changed_at       as LastChangedAt
}
