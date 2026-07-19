using {CatalogService} from '../srv/catalog-service';

annotate CatalogService.Products with @UI: {

    SelectionFields    : [
        ID,
        name,
        status
    ],

    LineItem           : [
        {
            Value: ID,
            Label: '商品ID'
        },
        {
            Value: name,
            Label: '商品名称'
        },
        {
            Value: price,
            Label: '价格'
        },
        {
            Value: stock,
            Label: '库存'
        },
        {
            Value: status,
            Label: '状态'
        }
    ],

    // HeaderInfo         : {
    //     TypeName      : '商品',
    //     TypeNamePlural: '商品一览',
    //     Title         : {Value: name},
    //     Description   : {Value: status}
    // },

    Facets             : [{
        $Type : 'UI.CollectionFacet',
        ID    : 'ProductInformation',
        Label : '商品信息',
        Facets: [{
            $Type : 'UI.ReferenceFacet',
            ID    : 'GeneralInformation',
            Label : '基本信息',
            Target: '@UI.FieldGroup#General'
        }]
    }],

    FieldGroup #General: {Data: [
        {
            Value: ID,
            Label: '商品ID'
        },
        {
            Value: name,
            Label: '商品名称'
        },
        {
            Value: price,
            Label: '价格'
        },
        {
            Value: stock,
            Label: '库存'
        },
        {
            Value: status,
            Label: '状态'
        }
    ]}
};

annotate CatalogService.Products with {
    ID     @Common.Label: '商品ID';
    name   @Common.Label: '商品名称';
    status @Common.Label: '状态';
};

annotate CatalogService.Products with @Capabilities: {FilterRestrictions: {
    $Type             : 'Capabilities.FilterRestrictionsType',
    RequiredProperties: [ID]
}};
