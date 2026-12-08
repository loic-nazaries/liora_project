@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Claim Status Search Help'
@Metadata.ignorePropagatedAnnotations: true
@Search.searchable: true
define view entity ZI_2384_claimstatus_sh as select from z2384claimstat as Localized
{
    key Localized.language as Language,
    @Search.defaultSearchElement: true
    key Localized.status as Status,
    Localized.description as Description
//    created_by as CreatedBy,
//    created_at as CreatedAt,
//    local_last_changed_by as LocalLastChangedBy,
//    local_last_changed_at as LocalLastChangedAt,
//    last_changed_at as LastChangedAt
}
where Localized.language = $session.system_language

union all

select from z2384claimstat as English
  left outer join z2384claimstat as Localized
    on  Localized.status   = English.status
    and Localized.language = $session.system_language
{
    key English.language as Language,
    key English.status as Status,
    English.description as Description
}
where English.language = 'E'
  and Localized.status is null
