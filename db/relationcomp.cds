namespace   RelationComp.db;

using { cuid, managed } from '@sap/cds/common';

entity SalesOrderHeader : cuid, managed {
    description : String;
    itemDetails: Composition of SalesOrderItem on itemDetails.header = $self;
}

entity SalesOrderItem : cuid,managed{
    header : association to SalesOrderHeader;
    product : String;
    quantity : Decimal(10,2);    
}