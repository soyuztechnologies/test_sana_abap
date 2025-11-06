@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Calling SQL Script code in CDS'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZCL_SN_AB_CALL_SQL as select from zsn_ab_bp as bpa
inner join ZCL_SN_AB_TF as _totalsales on
bpa.company_name = _totalsales.company_name
{
    key bpa.bp_id as BpId,
    bpa.country as Country,
    bpa.region as Region,
    bpa.city as City,
    _totalsales.company_name,
    @Semantics.amount.currencyCode: 'currency_code'
    _totalsales.total_sales,
    _totalsales.currency_code,
    _totalsales.customer_rank
    
}
