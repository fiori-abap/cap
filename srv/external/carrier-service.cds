/* checksum : 46eadb23e03fb5c750ee0ea86a43c0eb */
@cds.external : true
@CodeList.CurrencyCodes.Url : '../../../../default/iwbep/common/0001/$metadata'
@CodeList.CurrencyCodes.CollectionPath : 'Currencies'
@Aggregation.ApplySupported.Transformations : [ 'aggregate', 'groupby', 'filter' ]
@Aggregation.ApplySupported.Rollup : #None
@Common.ApplyMultiUnitBehaviorForSortingAndFiltering : true
@Capabilities.FilterFunctions : [
  'eq',
  'ne',
  'gt',
  'ge',
  'lt',
  'le',
  'and',
  'or',
  'contains',
  'startswith',
  'endswith',
  'any',
  'all'
]
service carrier_service {
  @cds.external : true
  @cds.persistence.skip : true
  @Common.Label : 'CAP Carrier Data'
  @Capabilities.SearchRestrictions.Searchable : false
  @Capabilities.InsertRestrictions.Insertable : false
  @Capabilities.DeleteRestrictions.Deletable : false
  @Capabilities.UpdateRestrictions.Updatable : false
  @Capabilities.UpdateRestrictions.QueryOptions.SelectSupported : true
  @Capabilities.FilterRestrictions.FilterExpressionRestrictions : [ { Property: Carrid, AllowedExpressions: 'MultiValue' } ]
  entity ZI_CAP_CARRIER {
    @Common.IsUpperCase : true
    @Common.Label : 'Airline'
    @Common.Heading : 'ID'
    @Common.QuickInfo : 'Airline Code'
    key Carrid : String(3) not null;
    @Common.Label : 'Airline'
    @Common.QuickInfo : 'Airline name'
    Carrname : String(20) not null;
    @Common.Label : 'Airline Currency'
    @Common.Heading : 'Curr.'
    @Common.QuickInfo : 'Local currency of airline'
    Currcode : String(5) not null;
    @Common.Label : 'URL'
    @Common.Heading : 'Airline URL'
    @Common.QuickInfo : 'Airline URL'
    Url : String(255) not null;
  };
};

