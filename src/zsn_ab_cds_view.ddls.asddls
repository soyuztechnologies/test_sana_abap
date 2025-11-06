@AbapCatalog.sqlViewName: 'ZSNABCDSVIEW'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Example of a cds view (obsolete)'
@Metadata.ignorePropagatedAnnotations: true
define view ZSN_AB_CDS_VIEW as select from zsn_ab_bp
{
    key bp_id as BpId,
    //data expression language - code push down
    case bp_role
        when '01' then 'Customer'
        when '02' then 'Supplier'
        else 'Unknown' 
        end as BpRole,
    company_name as CompanyName,
    country as Country,
    region as Region
} 
