using {demo as db} from '../db/schema';

@path: '/catalog'
service CatalogService {

    @Capabilities: {
        SearchRestrictions: {Searchable: false},
        DeleteRestrictions: {Deletable: false}
    }
    entity Products as projection on db.Products;
}
