@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@EndUserText: {
  label: 'Customers'
}
@ObjectModel: {
  sapObjectNodeType.name: 'Z2384CUSTOMERS',
  semanticKey: [ 'CustomerID' ]
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_2384CUSTOMERS
  provider contract transactional_query
  as projection on ZR_2384CUSTOMERS
  association [1..1] to ZR_2384CUSTOMERS as _BaseEntity on $projection.CustomerUUID = _BaseEntity.CustomerUUID
{
  key CustomerUUID,
  CustomerID,
  Name,
  Street,
  PostalCode,
  City,
  @Consumption.valueHelpDefinition: [{
    entity: {
      name: 'I_CountryVH',
      element: 'Country'
    },
    useForValidation: true
  }]
  CountryCode,
  PhoneNumber,
  EmailAddress,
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
