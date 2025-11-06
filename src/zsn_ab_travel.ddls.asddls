@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Travel Root entity'
@Metadata.ignorePropagatedAnnotations: true
@VDM.viewType: #BASIC
define root view entity ZSN_AB_TRAVEL as select from /dmo/travel_m
composition[0..*] of ZSN_AB_BOOKING as _Booking
association[1] to /DMO/I_Customer as _Customer on
$projection.CustomerId = _Customer.CustomerID
association[1] to /DMO/I_Agency as _Agency on
$projection.AgencyId = _Agency.AgencyID
association[1] to /DMO/I_Travel_Status_VH as _Status on
$projection.OverallStatus = _Status.TravelStatus
association[1] to I_Currency as _Currency on
$projection.CurrencyCode = _Currency.Currency
{
    @ObjectModel.text.element: [ 'Description' ]
    key /dmo/travel_m.travel_id as TravelId,
    @ObjectModel.text.element: [ 'AgencyName' ]
    @Consumption.valueHelpDefinition: [{ 
        entity.name: '/DMO/I_Agency',
        entity.element: 'AgencyID'
     }]
    /dmo/travel_m.agency_id as AgencyId,
    _Agency.Name as AgencyName,
    @ObjectModel.text.element: [ 'CustomerName' ]
    @Consumption.valueHelpDefinition: [{ 
        entity.name: '/DMO/I_Customer',
        entity.element: 'CustomerID'
     }]
    /dmo/travel_m.customer_id as CustomerId,
    _Customer.LastName as CustomerName,
    /dmo/travel_m.begin_date as BeginDate,
    /dmo/travel_m.end_date as EndDate,
    @Semantics.amount.currencyCode: 'CurrencyCode'
    /dmo/travel_m.booking_fee as BookingFee,
    @Semantics.amount.currencyCode: 'CurrencyCode'
    /dmo/travel_m.total_price as TotalPrice,
    /dmo/travel_m.currency_code as CurrencyCode,
    /dmo/travel_m.description as Description,
    @ObjectModel.text.element: [ 'StatusText' ]
    /dmo/travel_m.overall_status as OverallStatus,
    @Semantics.user.createdBy: true
    /dmo/travel_m.created_by as CreatedBy,
    @Semantics.systemDateTime.createdAt: true
    /dmo/travel_m.created_at as CreatedAt,
    @Semantics.user.lastChangedBy: true
    /dmo/travel_m.last_changed_by as LastChangedBy,
    @Semantics.systemDateTime.lastChangedAt: true
    /dmo/travel_m.last_changed_at as LastChangedAt,
    @Consumption.valueHelpDefinition: [{ 
        entity.name: '/DMO/I_Travel_Status_VH',
        entity.element: 'TravelStatus   '
     }]
    case overall_status
        when 'A' then 'Approved'
        when 'X' then 'Rejected'
        when 'O' then 'Open'
        else 'Unknown' end as StatusText,
    case overall_status
        when 'A' then 3
        when 'X' then 1
        when 'O' then 2
        else 4 end as IconColor,
    _Customer,
    _Agency,
    _Status,
    _Currency,
    _Booking
    --_association_name // Make association public
}
