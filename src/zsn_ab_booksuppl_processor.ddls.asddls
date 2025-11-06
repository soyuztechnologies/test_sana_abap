@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection for Booking Suppl processor entity'
@Metadata.ignorePropagatedAnnotations: false
@Metadata.allowExtensions: true
define view entity ZSN_AB_BOOKSUPPL_PROCESSOR as projection on ZSN_AB_BOOKSUPPL
{
    key TravelId,
    key BookingId,
    key BookingSupplementId,
    SupplementId,
    Price,
    CurrencyCode,
    LastChangedAt,
    /* Associations */
    _Booking:  redirected to parent ZSN_AB_BOOKING_PROCESSOR,
    _Supplement,
    _SupplementText,
    _Travel: redirected to ZSN_AB_TRAVEL_PROCESSOR
}
