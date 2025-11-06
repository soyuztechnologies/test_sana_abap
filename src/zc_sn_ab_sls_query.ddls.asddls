@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Analytic Query'
@Metadata.ignorePropagatedAnnotations: false
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@Analytics.query: true
@VDM.viewType: #CONSUMPTION
define view entity ZC_SN_AB_SLS_Query as select from ZI_SN_AB_SLS_CUBE
{
    @AnalyticsDetails.query.axis: #ROWS
    key CompanyName,
    @AnalyticsDetails.query.axis: #ROWS
    key Country,
    @Consumption.filter.selectionType: #SINGLE
    key Region,
    key Buyer,
    key Product,
    Qty,
    Uom,
    Amount,
    Currency
}
