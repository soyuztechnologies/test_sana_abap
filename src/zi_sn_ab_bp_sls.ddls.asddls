@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Business partner and sales data compose view'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@VDM.viewType: #COMPOSITE
define view entity ZI_SN_AB_BP_SLS as select from ZI_SN_AB_BPA as bpa
association of one to many ZI_SN_AB_SALES as _Sales on
$projection.BpId = _Sales.Buyer
{
    key BpId,
    key _Sales.OrderId,
    key _Sales._Items.item_id as ItemId,
    BpRole,
    CompanyName,
    Country,
    Region,
    _Sales.OrderNo,
    _Sales.Buyer,    
    _Sales._Items.product as Product,
    @Semantics.quantity.unitOfMeasure: 'Uom'
    _Sales._Items.qty as Qty,
    _Sales._Items.uom as Uom,
    @Semantics.amount.currencyCode: 'Currency'
    _Sales._Items.amount as Amount,
    _Sales._Items.currency as Currency
 }
