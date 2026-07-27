// using {demo as db} from '../db/schema';

// @path: '/catalog'
// service CatalogService {

//     @Capabilities: {
//         SearchRestrictions: {Searchable: false},
//         DeleteRestrictions: {Deletable: false}
//     }
//     entity Products as projection on db.Products;
// }

using {carrier_service as external} from './external/carrier-service';

@path: '/catalog'
service CatalogService {

    @readonly
    entity Carriers as
        projection on external.ZI_CAP_CARRIER {
            key Carrid   as ID,
                Carrname as name,
                Currcode as currency,
                Url      as url
        };
}
