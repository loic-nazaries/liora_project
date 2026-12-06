@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'Z2384CUSTCLAIMS'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_2384CUSTCLAIMS
  as select from Z2384CUSTCLAIMS as Claims
{
  key claim_uuid as ClaimUUID,
  claim_id as ClaimID,
  customer_id as CustomerID,
  customer_name as CustomerName,
  invoice_id as InvoiceID,
  reason as Reason,
  status as Status,
  @Semantics.user.createdBy: true
  created_by as CreatedBy,
  @Semantics.systemDateTime.createdAt: true
  created_at as CreatedAt,
  @Semantics.user.localInstanceLastChangedBy: true
  local_last_changed_by as LocalLastChangedBy,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt,
  @Semantics.systemDateTime.lastChangedAt: true
  last_changed_at as LastChangedAt
}
