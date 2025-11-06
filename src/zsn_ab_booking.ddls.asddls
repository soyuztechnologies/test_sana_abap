@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking entity as first child of our BO'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@VDM.viewType: #BASIC
define view entity ZSN_AB_BOOKING as select from /dmo/booking_m
--linking with parent entity the arrow in diagram
composition[0..*] of ZSN_AB_BOOKSUPPL as _BookingSuppl
association to parent ZSN_AB_TRAVEL as _Travel on
    $projection.TravelId = _Travel.TravelId
association[1] to /DMO/I_Customer as _Customer on
    $projection.CustomerId = _Customer.CustomerID
association[1] to /DMO/I_Carrier as _Carrier on
    $projection.CarrierId = _Carrier.AirlineID
association[1] to /DMO/I_Connection as _Connection on
    $projection.ConnectionId = _Connection.ConnectionID and
    $projection.CarrierId = _Connection.AirlineID
association[1] to /DMO/I_Booking_Status_VH as _BookingStatus on
    $projection.BookingStatus = _BookingStatus.BookingStatus                
{
    key travel_id as TravelId,
    key booking_id as BookingId,
    booking_date as BookingDate,
    @Consumption.valueHelpDefinition: [{ 
        entity.name: '/DMO/I_Customer',
        entity.element: 'CustomerID'
     }]
    customer_id as CustomerId,
    @Consumption.valueHelpDefinition: [{ 
        entity.name: '/DMO/I_Carrier',
        entity.element: 'AirlineID'
     }]
    carrier_id as CarrierId,
    @Consumption.valueHelpDefinition: [{ 
        entity.name: '/DMO/I_Connection',
        entity.element: 'ConnectionID',
        additionalBinding: [{ 
            element: 'AirlineID',
            localElement: 'CarrierId'
         }]
     }]
    connection_id as ConnectionId,
    flight_date as FlightDate,
    @Semantics.amount.currencyCode: 'CurrencyCode'
    flight_price as FlightPrice,
    currency_code as CurrencyCode,
    booking_status as BookingStatus,
    @Semantics.systemDateTime.lastChangedAt: true
    last_changed_at as LastChangedAt,
    @Semantics.amount.currencyCode: 'TravelCurrencyCode'
    _Travel.TotalPrice,
    _Travel.CurrencyCode as TravelCurrencyCode,
    _Travel,
    _Customer,
    _Carrier,
    _Connection,
    _BookingStatus,
    _BookingSuppl    
}
