@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: 'Customers'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'Z2384CUSTOMERS'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_2384CUSTOMERS
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_2384CUSTOMERS
  association [1..1] to ZR_2384CUSTOMERS as _BaseEntity on $projection.CUSTOMERUUID = _BaseEntity.CUSTOMERUUID
{
  key CustomerUUID,
  CustomerID,
  Name,
  Street,
  PostalCode,
  City,
  @Consumption.valueHelpDefinition: [{
    entity: {
      name: 'I_CountryStdVH',
      element: 'Country'
    },
    useForValidation: true
  }]
  CountryCode,
  CountryCode,
  PhoneNumber,
  EmailAddress,
  @Semantics: {
    User.Createdby: true
  }
  CreatedBy,
  @Semantics: {
    Systemdatetime.Createdat: true
  }
  CreatedAt,
  @Semantics: {
    User.Localinstancelastchangedby: true
  }
  LocalLastChangedBy,
  @Semantics: {
    Systemdatetime.Localinstancelastchangedat: true
  }
  LocalLastChangedAt,
  @Semantics: {
    Systemdatetime.Lastchangedat: true
  }
  LastChangedAt,
  _BaseEntity
}
