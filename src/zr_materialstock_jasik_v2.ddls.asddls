@EndUserText.label: 'Materialbestand Einfach V2'
@ObjectModel.query.implementedBy: 'ABAP:ZCL_ASSESSMENT_JASIK_V2'
define root custom entity ZR_MATERIALSTOCK_JASIK_V2
{
  @UI.lineItem: [{ position: 10 }]
  @UI.selectionField: [{ position: 10 }]
  key Material : abap.char(40);

  @UI.lineItem: [{ position: 20 }]
  key Plant    : abap.char(4);

  @UI.lineItem: [{ position: 30 }]
  key StorageLocation : abap.char(4);

  @UI.lineItem: [{ position: 40 }]
  MaterialBaseUnit : abap.unit(3);

  @UI.lineItem: [{ position: 50 }]
  @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
  StockQty : abap.quan(13,3);
}
