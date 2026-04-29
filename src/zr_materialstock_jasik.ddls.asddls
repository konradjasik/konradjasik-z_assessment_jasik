@EndUserText.label: 'Datenmodell für Materialbestand via API'

/* Diese Annotation verbindet das Datenmodell mit der ABAP-Logik-Klasse */
@ObjectModel.query.implementedBy: 'ABAP:ZCL_ASSESSMENT_JASIK'

define root custom entity ZR_MATERIALSTOCK_JASIK
{
  /* UI-Annotationen steuern die Anzeige im Fiori Elements Preview */
  @UI.lineItem: [{ position: 10 }]      // Position in der Tabellenspalte
  @UI.selectionField: [{ position: 10 }] // Erzeugt ein Filterfeld oben
  @EndUserText.label: 'Materialnummer'
  key Material : abap.char(40);

  @UI.lineItem: [{ position: 20 }]
  @EndUserText.label: 'Werk'
  key Plant    : abap.char(4);

  @UI.lineItem: [{ position: 30 }]
  @EndUserText.label: 'Lagerort'
  key StorageLocation : abap.char(4);

  @UI.lineItem: [{ position: 40 }]
  @EndUserText.label: 'Einheit'
  MaterialBaseUnit : abap.unit(3);

  @UI.lineItem: [{ position: 50 }]
  @EndUserText.label: 'Bestandsmenge'
  /* Verknüpft die Menge mit der Mengeneinheit für korrekte Formatierung */
  @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
  MatlWrhsStkQtyInBaseUnit : abap.quan(13,3);
}
