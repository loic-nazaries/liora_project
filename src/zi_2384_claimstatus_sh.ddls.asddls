@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Claim Status Search Help'
@Metadata.ignorePropagatedAnnotations: true
@Search.searchable: true
define view entity ZI_2384_claimstatus_sh as select from z2384claimstat
{
    
    key language as Language,
    @Search.defaultSearchElement: true
    key status as Status,
    description as Description
//    created_by as CreatedBy,
//    created_at as CreatedAt,
//    local_last_changed_by as LocalLastChangedBy,
//    local_last_changed_at as LocalLastChangedAt,
//    last_changed_at as LastChangedAt
}
where language = $session.system_language
