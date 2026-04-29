CLASS zcl_assessment_jasik DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    " Interface für die Verarbeitung von OData-Anfragen im RAP-Framework
    INTERFACES if_rap_query_provider.
    " Interface für den direkten Testlauf in Eclipse via F9
    INTERFACES if_oo_adt_classrun.

    " Definition von lokalen Strukturen, die exakt dem JSON-Format der API entsprechen
    TYPES: BEGIN OF ty_api_node,
             Material                 TYPE string,
             Plant                    TYPE string,
             StorageLocation          TYPE string,
             MaterialBaseUnit         TYPE string,
             MatlWrhsStkQtyInBaseUnit TYPE p LENGTH 13 DECIMALS 3,
           END OF ty_api_node,
           tty_api_node TYPE STANDARD TABLE OF ty_api_node WITH EMPTY KEY,

           " Das OData-Protokoll kapselt Ergebnisse oft in einem 'd' Objekt
           BEGIN OF ty_api_d,
             results TYPE tty_api_node,
           END OF ty_api_d,

           " Die oberste Ebene der API-Antwort
           BEGIN OF ty_api_response,
             d TYPE ty_api_d,
           END OF ty_api_response.

ENDCLASS.

CLASS zcl_assessment_jasik IMPLEMENTATION.

  METHOD if_rap_query_provider~select.
    " Interne Tabelle zur Speicherung der gemappten Geschäftsdaten
    DATA lt_business_data TYPE STANDARD TABLE OF ZR_MATERIALSTOCK_JASIK.
    " Struktur zur Aufnahme der deserialisierten JSON-Antwort
    DATA ls_api_response  TYPE ty_api_response.

" API-Endpunkt und Authentifizierung (Sandbox API Business Hub)
    DATA(lv_url) = |https://sandbox.api.sap.com/s4hanacloud/sap/opu/odata/sap/API_MATERIAL_STOCK_SRV/A_MaterialStock?$top=5&$format=json|.
    DATA(lv_api_key) = |iBo63EVRMO9Lfj6tdSNx8OGdJArraf5g|.

    TRY.
        " Erstellung des HTTP-Clients über die Ziel-URL
        DATA(lo_http_client) = cl_web_http_client_manager=>create_by_http_destination(
                                 cl_http_destination_provider=>create_by_url( lv_url ) ).

        DATA(lo_request) = lo_http_client->get_http_request( ).

        " Setzen der notwendigen Header-Felder für den API-Aufruf
        lo_request->set_header_field( i_name = 'APIKey' i_value = lv_api_key ).
        lo_request->set_header_field( i_name = 'Accept' i_value = 'application/json' ).

        " Ausführen des GET-Requests
        DATA(lo_response) = lo_http_client->execute( if_web_http_client=>get ).
        DATA(lv_json) = lo_response->get_text( ).

        " Deserialisierung: Umwandlung des JSON-Textes in die ABAP-Struktur ls_api_response
        /ui2/cl_json=>deserialize( EXPORTING json = lv_json
                                   CHANGING  data = ls_api_response ).

        " Mapping: Kopieren der API-Ergebnisse in das Format unseres CDS-Datenmodells
        lt_business_data = CORRESPONDING #( ls_api_response-d-results ).

        " Rückgabe der Daten an das Framework zur Anzeige in Fiori
        io_response->set_total_number_of_records( lines( lt_business_data ) ).
        io_response->set_data( lt_business_data ).

        " Ressourcenfreigabe
        lo_http_client->close( ).

      CATCH cx_root INTO DATA(lx_root).
        " Fehlerbehandlung: Im Falle einer Exception wird kein Absturz erzeugt, sondern die Liste bleibt leer
    ENDTRY.
  ENDMETHOD.

METHOD if_oo_adt_classrun~main.
    DATA(lv_url) = |https://sandbox.api.sap.com/s4hanacloud/sap/opu/odata/sap/API_MATERIAL_STOCK_SRV/A_MaterialStock?$top=5&$format=json|.
    DATA(lv_api_key) = |iBo63EVRMO9Lfj6tdSNx8OGdJArraf5g|.

    TRY.
        DATA(lo_http_client) = cl_web_http_client_manager=>create_by_http_destination(
                                 cl_http_destination_provider=>create_by_url( lv_url ) ).
        DATA(lo_request) = lo_http_client->get_http_request( ).

        " Übergabe des API-Keys aus der Aufgabenstellung
        lo_request->set_header_field( i_name = 'APIKey' i_value = lv_api_key ).
        lo_request->set_header_field( i_name = 'Accept' i_value = 'application/json' ).

        DATA(lo_response) = lo_http_client->execute( if_web_http_client=>get ).

        " Direkte Ausgabe des Ergebnisses in der Eclipse-Konsole
        out->write( 'Erfolg! Ergebnis der S/4HANA API:' ).
        out->write( lo_response->get_text( ) ).
        lo_http_client->close( ).
      CATCH cx_root INTO DATA(lx_root).
        out->write( lx_root->get_text( ) ).
    ENDTRY.
  ENDMETHOD.

ENDCLASS.
