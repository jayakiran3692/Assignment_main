using { po.ust as ust } from '../db/schema';

@path : '/global'
service GlobalService {

  entity POAudits as projection on ust.audit;

  entity Vendors as projection on ust.vendormaster {
    *,
    to_invoice,
    to_purchase
  };

  entity Materials as projection on ust.mastermaterial {
    *,
    to_poitem
  };

  entity POHeaders as projection on ust.poheader {
    *,
    to_vendormaster,
    to_poitem
  };

  entity POItems as projection on ust.poitem {
    *,
    to_materialmaster,
    to_poheader,
    to_gr_items,
    to_invoice_items
  };

  entity GRHeaders as projection on ust.gr_header {
    *,
    to_poheader,
    to_gr_items
  };

  entity GRItems as projection on ust.gr_item {
    *,
    to_po_items,
    to_gr_header
  };

  entity InvoiceHeaders as projection on ust.inv_header {
    *,
    to_vendor,
    to_inv_items
  };

  entity InvoiceItems as projection on ust.inv_item {
    *,
    to_po_items,
    to_in_header
  };
}