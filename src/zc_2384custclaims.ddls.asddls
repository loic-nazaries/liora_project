@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@EndUserText: {
  label: 'Claims'
}
@ObjectModel: {
  sapObjectNodeType.name: 'Z2384CUSTCLAIMS',
  semanticKey: [ 'ClaimID' ]
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_2384CUSTCLAIMS
  provider contract transactional_query
  as projection on ZR_2384CUSTCLAIMS
  association [1..1] to ZR_2384CUSTCLAIMS as _BaseEntity on $projection.ClaimUUID = _BaseEntity.ClaimUUID
{
  key ClaimUUID,
  ClaimID,
  CustomerID,
  CustomerName,
  InvoiceID,
  Reason,
  Status,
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
