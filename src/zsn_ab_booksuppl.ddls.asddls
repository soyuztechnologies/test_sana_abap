@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking Supplement'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZSN_AB_BOOKSUPPL as select from /dmo/booksuppl_m
--linking with parent entity the arrow in diagram
association to parent ZSN_AB_BOOKING as _Booking on
    $projection.TravelId = _Booking.TravelId and
    $projection.BookingId = _Booking.BookingId 
association to ZSN_AB_TRAVEL as _Travel on
    $projection.TravelId = _Travel.TravelId 
association to /DMO/I_Supplement as _Supplement on
    $projection.SupplementId = _Supplement.SupplementID 
association to /DMO/I_SupplementText as _SupplementText on
    $projection.SupplementId = _SupplementText.SupplementID and
    _SupplementText.LanguageCode = $session.system_language
{
    key travel_id as TravelId,
    key booking_id as BookingId,
    key booking_supplement_id as BookingSupplementId,
    supplement_id as SupplementId,
    @Semantics.amount.currencyCode: 'CurrencyCode'
    price as Price,
    currency_code as CurrencyCode,
    last_changed_at as LastChangedAt,
    _Booking,
    _Travel,
    _Supplement,
    _SupplementText
    
}
