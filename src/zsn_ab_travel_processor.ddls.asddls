@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection for Travel for processor scenario'
@Metadata.ignorePropagatedAnnotations: false
@Metadata.allowExtensions: true
define root view entity ZSN_AB_TRAVEL_PROCESSOR as projection on ZSN_AB_TRAVEL
{
    key TravelId,
    AgencyId,
    AgencyName,
    CustomerId,
    CustomerName,
    BeginDate,
    EndDate,
    BookingFee,
    TotalPrice,
    CurrencyCode,
    Description,
    OverallStatus,
    CreatedBy,
    CreatedAt,
    LastChangedBy,
    LastChangedAt,
    StatusText,
    IconColor,
    /* Associations */
    _Agency,
    _Booking : redirected to composition child ZSN_AB_BOOKING_PROCESSOR,
    _Currency,
    _Customer,
    _Status,
    @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_SN_AB_VE_CALC'
    @EndUserText.label: 'CO2 Tax'
    virtual CO2Tax : abap.int4,
    @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_SN_AB_VE_CALC'
    @EndUserText.label: 'Week Day'
    virtual dayOfTheFlight : abap.char( 9 )
}
