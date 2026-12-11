@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Claim Status Search Help'
@Metadata.ignorePropagatedAnnotations: true
@Search.searchable: true
define view entity ZI_2384_claimstatus_sh as select from z2384claimstat
{
    @EndUserText.label: 'Language'
    key language as Language,
    @Search.defaultSearchElement: true
    key status as Status,
    description as Description
}
where language = $session.system_language
