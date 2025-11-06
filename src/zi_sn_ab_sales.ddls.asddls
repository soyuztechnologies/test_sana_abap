@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Basic interface Sales pure transaction'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@VDM.viewType: #BASIC
@Analytics.dataCategory: #FACT
define view entity ZI_SN_AB_SALES as select from zsn_ab_so_hdr as hdr
association[0..*] to zsn_ab_so_item as _Items on 
$projection.OrderId = _Items.order_id
{
    key hdr.order_id as OrderId,
    //key _Items.item_id as ItemId,
    hdr.order_no as OrderNo,
    hdr.buyer as Buyer,
    @Semantics.amount.currencyCode: 'CurrencyCode'
    hdr.gross_amount as GrossAmount,
    hdr.currency_code as CurrencyCode,
    //Exposed association - lazy loading
    //data of items will be loaded on demand
    _Items
}
