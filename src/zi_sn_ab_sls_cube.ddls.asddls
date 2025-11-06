@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Data Source for our Analytic Query as CUBE'
@Metadata.ignorePropagatedAnnotations: false
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@VDM.viewType: #COMPOSITE
@Analytics.dataCategory: #CUBE
define view entity ZI_SN_AB_SLS_CUBE as select from ZI_SN_AB_BP_SLS as sls
association of many to one ZI_SN_AB_PROD as _Products on
$projection.Product = _Products.ProductId
{
    key sls.OrderId,
    key sls.ItemId,
    sls.BpRole,
    sls.CompanyName,
    sls.Country,
    sls.Region,
    sls.OrderNo,
    sls.Buyer,
    sls.Product,
    @DefaultAggregation: #SUM
    sls.Qty,
    sls.Uom,
    @DefaultAggregation: #SUM
    sls.Amount,
    sls.Currency,
    _Products
}
