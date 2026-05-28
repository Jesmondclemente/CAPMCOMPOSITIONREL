using   { RelationComp.db as rel} from '../db/relationcomp';

service SalesOrderSrv {
    entity SalesOrderHeaderSet as projection on  rel.SalesOrderHeader;
    entity SalesOrderItemSet as projection on rel.SalesOrderItem;
}