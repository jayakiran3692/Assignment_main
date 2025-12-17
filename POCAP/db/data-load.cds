using { po.ust as db } from './schema';

entity POHeaders as projection on db.poheader;
entity Vendors as projection on db.vendormaster;
entity Materials as projection on db.mastermaterial;
entity GRHeaders as projection on db.gr_header;
entity InvoiceHeaders as projection on db.inv_header;