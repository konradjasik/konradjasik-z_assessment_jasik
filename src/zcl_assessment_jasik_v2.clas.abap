CLASS zcl_assessment_jasik_v2 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_rap_query_provider.
ENDCLASS.

CLASS zcl_assessment_jasik_v2 IMPLEMENTATION.

  METHOD if_rap_query_provider~select.
    " Interne Tabelle für die Geschäftsdaten
    DATA lt_business_data TYPE STANDARD TABLE OF zr_materialstock_jasik_v2.

    " Lokale Dummy-Daten – keine externen HTTP-Aufrufe, um die UCON-Blockade der Trial-Umgebung zu umgehen!
    lt_business_data = VALUE #(
      ( Material = 'DUMMY-MAT-001' Plant = '1010' StorageLocation = '101A' MaterialBaseUnit = 'PC' )
      ( Material = 'DUMMY-MAT-002' Plant = '2020' StorageLocation = '202B' MaterialBaseUnit = 'KG' )
    ).

    " Rückgabe der Anzahl der Datensätze und der Daten selbst an das RAP-Framework
    io_response->set_total_number_of_records( lines( lt_business_data ) ).
    io_response->set_data( lt_business_data ).
  ENDMETHOD.

ENDCLASS.
