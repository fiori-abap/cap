namespace demo;

entity Products {
    key ID     : Integer;
        name   : String(100);
        price  : Decimal(15, 2);
        stock  : Integer;
        status : String(20);
}
