@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Business partner Basic interface, pure master data'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@VDM.viewType: #BASIC

@Analytics.dataCategory: #DIMENSION
define view entity ZI_SN_AB_BPA as select from zsn_ab_bp
{
    key bp_id as BpId,
    //data expression language - code push down
    case bp_role
        when '01' then 'Customer'
        when '02' then 'Supplier'
        else 'Unknown' 
        end as BpRole,
    company_name as CompanyName,
    country as Country,
    region as Region
}
