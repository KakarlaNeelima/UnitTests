CLASS zcl_ia_2railoscope DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES zif_ia_2railoscope .

    CONSTANTS:
      BEGIN OF mc_sperrabs,
        e  TYPE zia_2_blocking_section VALUE 'E',
        e1 TYPE zia_2_blocking_section VALUE 'E1',
        e2 TYPE zia_2_blocking_section VALUE 'E2',
        e3 TYPE zia_2_blocking_section VALUE 'E3',
        w  TYPE zia_2_blocking_section VALUE 'W',
        w1 TYPE zia_2_blocking_section VALUE 'W1',
        w2 TYPE zia_2_blocking_section VALUE 'W2',
        w3 TYPE zia_2_blocking_section VALUE 'W3',
      END OF mc_sperrabs.

    METHODS constructor
      IMPORTING
        !io_schicht TYPE REF TO zcl_ia_2workshift .
    CLASS-METHODS get_instance
      IMPORTING
        VALUE(io_schicht)  TYPE REF TO zcl_ia_2workshift OPTIONAL
        VALUE(iv_schicht)  TYPE zia_2_schicht OPTIONAL
      RETURNING
        VALUE(ri_instance) TYPE REF TO zif_ia_2railoscope .
    CLASS-METHODS class_constructor .
  PROTECTED SECTION.
  PRIVATE SECTION.

    TYPES td_data_ref TYPE REF TO data .
    TYPES:
      tt_data TYPE STANDARD TABLE OF td_data_ref WITH EMPTY KEY .
    TYPES:
      tt_metid_range TYPE RANGE OF zia_2met-zid_met .
    TYPES:
      BEGIN OF ts_node_met ,
        type        TYPE string,
        name        TYPE string,
        description TYPE string,
        km          TYPE string,
        is_used     TYPE abap_bool,
      END   OF ts_node_met .
    ##NEEDED
    TYPES:
      tt_node_met TYPE STANDARD TABLE OF ts_node_met WITH EMPTY KEY .
    TYPES:
      tt_sperrabschnitt_range TYPE RANGE OF zia_2_blocking_section .
    TYPES:
      tt_string TYPE STANDARD TABLE OF string WITH EMPTY KEY .
    TYPES:
      BEGIN OF ts_node_job ,
        id            TYPE string,
        description   TYPE string,
        type          TYPE string,
        km_from       TYPE string,
        km_to         TYPE string,
        didok         TYPE string,
        qs            TYPE tt_string,
        interval_type TYPE string,
        plan_group    TYPE string,
      END   OF ts_node_job .
    TYPES:
      tt_node_jobs TYPE STANDARD TABLE OF ts_node_job WITH EMPTY KEY .
    TYPES:
      BEGIN OF ts_node_vehicle ,
        id           TYPE string,
        description  TYPE string,
        technical_id TYPE string,
      END   OF ts_node_vehicle .
    TYPES:
      tt_node_vehicles TYPE STANDARD TABLE OF ts_node_vehicle WITH EMPTY KEY .
    TYPES:
      BEGIN OF ts_node_arbstelle ,
        type        TYPE string,
        name        TYPE string,
        description TYPE string,
        btg         TYPE string,
        km_from     TYPE string,
        km_to       TYPE string,
        access      TYPE string,
        qs          TYPE tt_string,
        jobs        TYPE tt_node_jobs,
        vehicles    TYPE tt_node_vehicles,
      END   OF ts_node_arbstelle .
    ##NEEDED
    TYPES:
      tt_node_arbstelle TYPE STANDARD TABLE OF ts_node_arbstelle WITH EMPTY KEY .

    DATA gd_arbeitsstelle TYPE REF TO ts_node_arbstelle .
    DATA gv_curr_sperrabschnitt TYPE zia_2_spabs .
    CLASS-DATA mt_sperrabschnitt_tunnel TYPE tt_sperrabschnitt_range .
    DATA gv_totalsperrung TYPE abap_bool .
    DATA go_arbeitsstelle TYPE REF TO zcl_ia_2wrkplace .
    DATA gt_metid_range TYPE tt_metid_range .
    CLASS-DATA mi_singleton TYPE REF TO zif_ia_2railoscope .
    DATA go_schicht TYPE REF TO zcl_ia_2workshift .
    DATA gt_data TYPE tt_data .

    CLASS-METHODS get_km
      IMPORTING
        !iv_spabs       TYPE zia_2_sperrabschnitt
        !iv_km          TYPE zia_2_km_met
      RETURNING
        VALUE(rv_value) TYPE string .
    METHODS is_met_used
      IMPORTING
        !iv_met_id      TYPE zia_2_id_met
      RETURNING
        VALUE(rv_value) TYPE abap_bool .
    METHODS generate_met .
    CLASS-METHODS get_schicht
      RETURNING
        VALUE(ro_instance) TYPE REF TO zcl_ia_2workshift .
    METHODS select_url_base
      RETURNING
        VALUE(rv_value) TYPE string .
    METHODS get_perimeter   ##RELAX
      RETURNING
        VALUE(rv_value) TYPE zia_2_perimeters .
    METHODS get_totalsperrung
      RETURNING
        VALUE(rv_value) TYPE string .
    ##RELAX
    METHODS get_json_from_data
      RETURNING
        VALUE(rv_value) TYPE string .
    ##RELAX
    METHODS generate_data .
    METHODS clear_data .
    METHODS generate_arbeitsstellen .
    METHODS set_totalsperrung .
    METHODS generate_arbeitsstelle .
    METHODS has_totalsperrung
      RETURNING
        VALUE(rv_value) TYPE abap_bool .
    METHODS set_used_met_id
      IMPORTING
        !iv_met_id TYPE zia_2_id_met .
    METHODS get_arbeitsstelle_type
      RETURNING
        VALUE(rv_value) TYPE string .
    METHODS is_arbeitsstelle_btg
      RETURNING
        VALUE(rv_value) TYPE abap_bool .
    METHODS get_arbeitsstelle_btg
      RETURNING
        VALUE(rv_value) TYPE zia_2_id_btg .
    METHODS select_name_btg
      EXPORTING
        !ev_id_btg    TYPE zia_2_id_btg
        !ev_zktext_de TYPE zia_2_ktext40_de
        !ev_zktext_it TYPE zia_2_ktext40_it .
    METHODS get_arbeitsstelle_name
      RETURNING
        VALUE(rv_value) TYPE string .
    METHODS get_arbeitsstelle_access
      RETURNING
        VALUE(rv_value) TYPE string .
    METHODS get_arbeitsstelle_descr
      RETURNING
        VALUE(rv_value) TYPE string .
    METHODS get_arbeitsstelle_spabs_km
      EXPORTING
        !ev_spabs  TYPE zia_2_blocking_section
        !ev_km_von TYPE zia_2_km_von
        !ev_km_bis TYPE zia_2_km_bis .
    METHODS get_arbeitsstelle_auslastung
      RETURNING
        VALUE(rv_value) TYPE string .
    METHODS get_sperrabschnitte_km
      IMPORTING
        !it_sperrabschnitte_km TYPE zia_2arbstl_spabscht_km_t
        !iv_tunnel             TYPE abap_bool
      RETURNING
        VALUE(rt_values)       TYPE zia_2arbstl_spabscht_km_t .
    CLASS-METHODS get_sperrabschnitt_for_km
      IMPORTING
        !it_sperrabschnitte_km TYPE zia_2arbstl_spabscht_km_t
      RETURNING
        VALUE(rv_value)        TYPE zia_2_roehre .
    CLASS-METHODS get_km_from_sperrabschnitte
      IMPORTING
        !it_sperrabschnitte_km TYPE zia_2arbstl_spabscht_km_t
      EXPORTING
        !ev_km_von             TYPE zia_2_km_von
        !ev_km_bis             TYPE zia_2_km_bis .
    METHODS set_curr_sperrabschnitt
      IMPORTING
        !iv_value TYPE zia_2_spabs .
    METHODS generate_jobs
      RETURNING
        VALUE(rt_jobs) TYPE tt_node_jobs .
    METHODS get_job_node
      IMPORTING
        !io_auftrag   TYPE REF TO zcl_ia_2order
      RETURNING
        VALUE(rd_job) TYPE REF TO ts_node_job .
    METHODS get_curr_sperrabschnitt
      IMPORTING
        !io_auftrag     TYPE REF TO zcl_ia_2order
      RETURNING
        VALUE(rv_value) TYPE zia_2_spabs .
    METHODS generate_qs
      RETURNING
        VALUE(rt_qs) TYPE tt_string .
    ##RELAX
    METHODS generate_vehicles
      RETURNING
        VALUE(rt_vehicles) TYPE tt_node_vehicles .
    ##RELAX
    METHODS append_data
      IMPORTING
        !id_data_ref TYPE REF TO data .
    ##RELAX
    METHODS _get_test_json
      RETURNING
        VALUE(rv_value) TYPE string .
ENDCLASS.



CLASS ZCL_IA_2RAILOSCOPE IMPLEMENTATION.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_IA_2RAILOSCOPE->CONSTRUCTOR
* +-------------------------------------------------------------------------------------------------+
* | [--->] IO_SCHICHT                     TYPE REF TO ZCL_IA_2WORKSHIFT
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD constructor.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*----------------------------------------------------------------------*
* >000<   7.50       06.01.2026     tcs / Sivasurya K
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
*    ASSERT CONDITION io_schicht IS BOUND.
    CHECK io_schicht IS BOUND.
    go_schicht = io_schicht.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Public Method ZCL_IA_2RAILOSCOPE=>GET_INSTANCE
* +-------------------------------------------------------------------------------------------------+
* | [--->] IO_SCHICHT                     TYPE REF TO ZCL_IA_2WORKSHIFT(optional)
* | [--->] IV_SCHICHT                     TYPE        ZIA_2_SCHICHT(optional)
* | [<-()] RI_INSTANCE                    TYPE REF TO ZIF_IA_2RAILOSCOPE
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_instance.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*----------------------------------------------------------------------*
* >000<   7.50       14.10.2025     tcs / Sivasurya K
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    IF io_schicht IS NOT BOUND.
      ASSERT CONDITION iv_schicht IS NOT INITIAL.
      io_schicht = NEW zcl_ia_2workshift( iv_zschicht = iv_schicht ).
    ENDIF.
    IF get_schicht( ) <> io_schicht.
      mi_singleton ?= NEW zcl_ia_2railoscope( io_schicht = io_schicht  ).
    ENDIF.
    ri_instance = mi_singleton.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->GET_PERIMETER
* +-------------------------------------------------------------------------------------------------+
* | [<-()] RV_VALUE                       TYPE        ZIA_2_PERIMETERS
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_perimeter.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*----------------------------------------------------------------------*
* >000<   7.50       14.10.2025     tcs / Sivasurya K
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    TRY .
        rv_value = go_schicht->get_data( )-zzperi.
      ##NO_HANDLER      CATCH cx_sy_ref_is_initial.
    ENDTRY.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Private Method ZCL_IA_2RAILOSCOPE=>GET_SCHICHT
* +-------------------------------------------------------------------------------------------------+
* | [<-()] RO_INSTANCE                    TYPE REF TO ZCL_IA_2WORKSHIFT
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_schicht.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*----------------------------------------------------------------------*
* >000<   7.50       14.10.2025     tcs / Sivasurya K
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    TRY .
        ro_instance = mi_singleton->get_schicht( ).
      ##NO_HANDLER      CATCH cx_sy_ref_is_initial.
    ENDTRY.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->GET_TOTALSPERRUNG
* +-------------------------------------------------------------------------------------------------+
* | [<-()] RV_VALUE                       TYPE        STRING
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_totalsperrung.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*----------------------------------------------------------------------*
* >000<   7.50       14.10.2025     tcs / Sivasurya K
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    DATA(lv_ts) = abap_false.

    rv_value = COND #( WHEN lv_ts = abap_true THEN `-TS` ELSE `` ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->SELECT_URL_BASE
* +-------------------------------------------------------------------------------------------------+
* | [<-()] RV_VALUE                       TYPE        STRING
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD select_url_base.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*----------------------------------------------------------------------*
* >000<   7.50       14.10.2025     tcs / Sivasurya K
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
*       commenting the below code as "Table ZIA_2RAILOSCOPE is deleted
*the content has been replaced by parameter RAILOSCOPE_CBT and RAILOSCOPE_GBT
*Transaktion ZSE_2_PARAMS_D_V   => Appl  ZIA_2_REAL"
*       by e564128 on 05.12.2025
    DATA lv_name TYPE name.
    DATA(lv_perimeter) = get_perimeter( ).

    lv_name = COND #( WHEN lv_perimeter EQ 'CBT'
                      THEN 'RAILOSCOPE_CBT'
                      WHEN lv_perimeter EQ 'GBT'
                      THEN 'RAILOSCOPE_GBT'
                       ).

    SELECT SINGLE value INTO @rv_value FROM zse_2_params_dep ##WARN_OK
      WHERE name  = @lv_name.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_IA_2RAILOSCOPE->ZIF_IA_2RAILOSCOPE~GET_JSON
* +-------------------------------------------------------------------------------------------------+
* | [<-()] RV_VALUE                       TYPE        STRING
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD zif_ia_2railoscope~get_json.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*----------------------------------------------------------------------*
* >000<   7.50       14.10.2025     tcs / Sivasurya K
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
  generate_data( ).
  rv_value = get_json_from_data( ).
ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_IA_2RAILOSCOPE->ZIF_IA_2RAILOSCOPE~GET_SCHICHT
* +-------------------------------------------------------------------------------------------------+
* | [<-()] RO_INSTANCE                    TYPE REF TO ZCL_IA_2WORKSHIFT
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD zif_ia_2railoscope~get_schicht.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*----------------------------------------------------------------------*
* >000<   7.50       14.10.2025     tcs / Sivasurya K
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    ro_instance = go_schicht.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_IA_2RAILOSCOPE->ZIF_IA_2RAILOSCOPE~GET_TITLE
* +-------------------------------------------------------------------------------------------------+
* | [<-()] RV_VALUE                       TYPE        STRING
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD zif_ia_2railoscope~get_title.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*----------------------------------------------------------------------*
* >000<   7.50       14.10.2025     tcs / Sivasurya K
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    DATA(ls_schicht) = go_schicht->get_data( ).

    DATA(lv_datum) = CONV char10( '' ).
    WRITE ls_schicht-start_datum TO lv_datum DD/MM/YYYY.

    DATA(lv_start) = CONV char5( '' ).
    WRITE ls_schicht-start_zeit TO lv_start USING EDIT MASK '__:__'.

    DATA(lv_end) = CONV char5( '' ).
    WRITE ls_schicht-end_zeit TO lv_end USING EDIT MASK '__:__'.

    DATA(lv_zest) = go_schicht->get_rj_est( ).

    DATA(lv_ts) = get_totalsperrung( ).

    rv_value = |{ zcl_ia_2utilities=>get_text( 'S01' ) } { lv_datum } / { lv_start } - { lv_end } { lv_zest }{ lv_ts }|.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_IA_2RAILOSCOPE->ZIF_IA_2RAILOSCOPE~GET_URL
* +-------------------------------------------------------------------------------------------------+
* | [<-()] RV_VALUE                       TYPE        STRING
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD zif_ia_2railoscope~get_url.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*----------------------------------------------------------------------*
* >000<   7.50       14.10.2025     tcs / Sivasurya K
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    rv_value = select_url_base( ).
    CHECK rv_value IS NOT INITIAL.

    DATA(lv_schicht_id) = go_schicht->get_id( ).

    DATA(lv_title) = zif_ia_2railoscope~get_title( ).

    rv_value = |{ rv_value }&title_id={ lv_title }&schicht_id={ lv_schicht_id }|.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->APPEND_DATA
* +-------------------------------------------------------------------------------------------------+
* | [--->] ID_DATA_REF                    TYPE REF TO DATA
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD append_data.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       12.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    CHECK id_data_ref IS BOUND.
    APPEND id_data_ref TO gt_data.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Public Method ZCL_IA_2RAILOSCOPE=>CLASS_CONSTRUCTOR
* +-------------------------------------------------------------------------------------------------+
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD class_constructor.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       12.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
**     mt_sperrabschnitt_tunnel = VALUE #( ( sign = 'I' option = 'EQ' low = 'E' )
    mt_sperrabschnitt_tunnel = VALUE #( ( sign = 'I' option = 'EQ' low = 'E' )
                                     ( sign = 'I' option = 'EQ' low = 'W' )
                                     ( sign = if_fsbp_const_range=>sign_include option = if_fsbp_const_range=>option_equal low = mc_sperrabs-e1 )
                                     ( sign = if_fsbp_const_range=>sign_include option = if_fsbp_const_range=>option_equal low = mc_sperrabs-e2 )
                                     ( sign = if_fsbp_const_range=>sign_include option = if_fsbp_const_range=>option_equal low = mc_sperrabs-e3 )
                                     ( sign = if_fsbp_const_range=>sign_include option = if_fsbp_const_range=>option_equal low = mc_sperrabs-w1 )
                                     ( sign = if_fsbp_const_range=>sign_include option = if_fsbp_const_range=>option_equal low = mc_sperrabs-w2 )
                                     ( sign = if_fsbp_const_range=>sign_include option = if_fsbp_const_range=>option_equal low = mc_sperrabs-w3 )
).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->CLEAR_DATA
* +-------------------------------------------------------------------------------------------------+
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD clear_data.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       02.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    CLEAR go_arbeitsstelle.
    CLEAR gt_data.
    CLEAR gt_metid_range.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->GENERATE_ARBEITSSTELLE
* +-------------------------------------------------------------------------------------------------+
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD generate_arbeitsstelle.

*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       12.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*

    DATA(ls_arbeitsstelle) = go_arbeitsstelle->get_data( ).

    set_used_met_id( iv_met_id = ls_arbeitsstelle-zmet ).

    gd_arbeitsstelle = NEW ts_node_arbstelle( ).

    gd_arbeitsstelle->type = get_arbeitsstelle_type( ).

    IF gd_arbeitsstelle->type = 'BTGarbeitsstelle'. " Überprüfen Sie den Typ der Arbeitstelle.
      ##NEEDED
      select_name_btg( IMPORTING ev_id_btg = DATA(lv_name) ev_zktext_de = DATA(lv_btg_de) ev_zktext_it = DATA(lv_btg_it)  ). " Anruf neue Methode für liefern GBT Arbeistelle Details(ID, TextDE, TextIT)
      gd_arbeitsstelle->name = lv_name. " Satz von Namen
    ELSE."  nicht 'BTGarbeitsstelle'
      gd_arbeitsstelle->name = get_arbeitsstelle_name( ).
    ENDIF.

    gd_arbeitsstelle->access = get_arbeitsstelle_access( ).

    gd_arbeitsstelle->description = get_arbeitsstelle_descr( ).

    IF gd_arbeitsstelle->type = 'BTGarbeitsstelle'. " Überprüfen Sie den Typ der Arbeitstelle
      IF sy-langu = 'D'. " angemeldete Sprache ist DE
        gd_arbeitsstelle->btg = lv_name. "Satz von BTG
      ELSE. " angemeldete Sprache ist IT
        gd_arbeitsstelle->btg = lv_name. " Satz von BTG
      ENDIF.
*    ELSE.  " nicht 'BTGarbeitsstelle'     " Commented in M02
*      gd_arbeitsstelle->btg = get_arbeitsstelle_btg( ). DEL>001< Für nonBTG Arbeitstellen ist BTG nicht notwendig
    ENDIF.

    get_arbeitsstelle_spabs_km( IMPORTING ev_spabs  = DATA(lv_spabs)
                                          ev_km_von = DATA(lv_km_von)
                                          ev_km_bis = DATA(lv_km_bis) ).

    lv_spabs = COND #( WHEN lv_spabs IS NOT INITIAL THEN lv_spabs(1) ELSE lv_spabs ).

    set_curr_sperrabschnitt( lv_spabs ).

    gd_arbeitsstelle->km_from = get_km( iv_spabs = lv_spabs
                                        iv_km    = lv_km_von ).
    gd_arbeitsstelle->km_to = get_km( iv_spabs = lv_spabs
                                      iv_km    = lv_km_bis ).

    gd_arbeitsstelle->jobs = generate_jobs( ).

    IF NOT has_totalsperrung( ).
      gd_arbeitsstelle->qs = generate_qs( ).
      gd_arbeitsstelle->vehicles = generate_vehicles( ).
      IF gd_arbeitsstelle->name IS NOT INITIAL.
        IF gd_arbeitsstelle->name(1) CS 'N' OR gd_arbeitsstelle->name(1) CS 'C'.                                      "Fahrzeugen in Nxx(GBT) und CxxCBT) Arbeitstellen
          SORT gd_arbeitsstelle->vehicles  DESCENDING BY id.                                                          " sollten für Railoscope absteigen sortiert
        ELSE.                                                                                                         " sonst aufsteigen sortiert
          SORT gd_arbeitsstelle->vehicles  ASCENDING BY id."Sorting of the vehicles by ID. JIRA task ID:SAPCBT-894
        ENDIF.
      ENDIF.                                                                                                        " ende Koditionale Sortierung
    ENDIF.

    APPEND gd_arbeitsstelle TO gt_data.

    CLEAR gd_arbeitsstelle.



  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->GENERATE_ARBEITSSTELLEN
* +-------------------------------------------------------------------------------------------------+
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD generate_arbeitsstellen.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       12.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    DATA(li_arbstellen_i) = go_schicht->get_arbeitsstellen( )->get_values_iterator( ).
    WHILE li_arbstellen_i->has_next( ).
      set_totalsperrung( ).
      go_arbeitsstelle ?= li_arbstellen_i->get_next( ).

      generate_arbeitsstelle( ).

      set_totalsperrung( ).
      IF has_totalsperrung( ).
        generate_arbeitsstelle( ).
      ENDIF.

      CLEAR go_arbeitsstelle.
    ENDWHILE.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->GENERATE_DATA
* +-------------------------------------------------------------------------------------------------+
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD generate_data.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       02.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    clear_data( ).
    generate_arbeitsstellen( ).
    IF get_perimeter( ) = 'GBT'.
      generate_met( ).
    ENDIF.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->GENERATE_JOBS
* +-------------------------------------------------------------------------------------------------+
* | [<-()] RT_JOBS                        TYPE        TT_NODE_JOBS
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD generate_jobs.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       12.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    DATA(li_auftrag_i) = go_arbeitsstelle->get_auftraege( )->get_values_iterator( ).
    WHILE li_auftrag_i->has_next( ).
      DATA(lo_auftrag) = CAST zcl_ia_2order( li_auftrag_i->get_next( ) ).

      IF has_totalsperrung( ).
        CHECK lo_auftrag->is_in_ts( ).
      ELSE.
        CHECK NOT lo_auftrag->is_in_ts( ).
      ENDIF.

      DATA(ld_job) = get_job_node( io_auftrag = lo_auftrag ).
      CHECK ld_job IS BOUND.

      APPEND ld_job->* TO rt_jobs.

    ENDWHILE.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->GENERATE_MET
* +-------------------------------------------------------------------------------------------------+
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD generate_met.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       02.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    DATA(lt_met) = zcl_ia_2met=>zif_ia_2_met~get_mets( ).

    LOOP AT lt_met ASSIGNING FIELD-SYMBOL(<ls_met>).

      DATA(ld_met) = NEW ts_node_met( type = `met` ).

      ld_met->name = <ls_met>-met_name.
      ld_met->description = <ls_met>-met_descr.
      ld_met->km = get_km( iv_spabs = <ls_met>-zzest
                           iv_km    = <ls_met>-zkm ).
      ld_met->is_used = is_met_used( <ls_met>-zid_met ).

      APPEND ld_met TO gt_data.

    ENDLOOP.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->GENERATE_QS
* +-------------------------------------------------------------------------------------------------+
* | [<-()] RT_QS                          TYPE        TT_STRING
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD generate_qs.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       12.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    DATA(li_auftrag_i) = go_arbeitsstelle->get_auftraege( )->get_values_iterator( ).
    WHILE li_auftrag_i->has_next( ).
      DATA(lo_auftrag) = CAST zcl_ia_2order( li_auftrag_i->get_next( ) ).

      DATA(ls_auftrag) = lo_auftrag->get_data( ).
      CHECK ls_auftrag-zstdkz = 'Q'.

      APPEND ls_auftrag-zlage TO rt_qs.

    ENDWHILE.
    "Commented for ATC checks
*    SORT rt_qs .
*    DELETE ADJACENT DUPLICATES FROM rt_qs.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->GENERATE_VEHICLES
* +-------------------------------------------------------------------------------------------------+
* | [<-()] RT_VEHICLES                    TYPE        TT_NODE_VEHICLES
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD generate_vehicles.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       12.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    DATA(li_fahrzeuge_i) = go_arbeitsstelle->get_fahrzeuge( )->get_values_iterator( ).
    WHILE li_fahrzeuge_i->has_next( ).
      DATA(lo_fahrzeug) = CAST zcl_ia_2vehicle( li_fahrzeuge_i->get_next( ) ).
      ##NEEDED
      DATA(ls_fahrzeug) = lo_fahrzeug->get_data( ).

      APPEND INITIAL LINE TO rt_vehicles REFERENCE INTO DATA(ld_vehicle).

      ld_vehicle->id = lo_fahrzeug->get_bezeichnung( ).

      ld_vehicle->description = lo_fahrzeug->get_kurztext( ).
      ld_vehicle->technical_id = lo_fahrzeug->get_fztype_img_source( iv_full = abap_false ).

    ENDWHILE.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->GET_ARBEITSSTELLE_ACCESS
* +-------------------------------------------------------------------------------------------------+
* | [<-()] RV_VALUE                       TYPE        STRING
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_arbeitsstelle_access.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       12.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*

    rv_value = COND #( WHEN go_arbeitsstelle->is_schiene( )
                       THEN `Schiene`
                       ELSE COND #( WHEN go_arbeitsstelle->is_pneu( )
                                    THEN `Strasse`
                                    ELSE `` ) ).


  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->GET_ARBEITSSTELLE_AUSLASTUNG
* +-------------------------------------------------------------------------------------------------+
* | [<-()] RV_VALUE                       TYPE        STRING
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_arbeitsstelle_auslastung.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       12.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    rv_value = `100`.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->GET_ARBEITSSTELLE_BTG
* +-------------------------------------------------------------------------------------------------+
* | [<-()] RV_VALUE                       TYPE        ZIA_2_ID_BTG
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_arbeitsstelle_btg.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       12.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    go_arbeitsstelle->get_btg( IMPORTING   ev_id_btg = rv_value ).
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->GET_ARBEITSSTELLE_DESCR
* +-------------------------------------------------------------------------------------------------+
* | [<-()] RV_VALUE                       TYPE        STRING
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_arbeitsstelle_descr.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       12.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    get_arbeitsstelle_spabs_km( IMPORTING ev_km_von = DATA(lv_km_von)
                                         ev_km_bis = DATA(lv_km_bis) ).
    DATA(lv_auslastung) = get_arbeitsstelle_auslastung( ).
    rv_value = |Arbeitsstelle { gd_arbeitsstelle->name }, Kilometer { lv_km_von } bis { lv_km_bis }, (Auslastung: { lv_auslastung }%) |.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->GET_ARBEITSSTELLE_NAME
* +-------------------------------------------------------------------------------------------------+
* | [<-()] RV_VALUE                       TYPE        STRING
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_arbeitsstelle_name.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       12.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    rv_value = go_arbeitsstelle->get_kurztext( ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->GET_ARBEITSSTELLE_SPABS_KM
* +-------------------------------------------------------------------------------------------------+
* | [<---] EV_SPABS                       TYPE        ZIA_2_BLOCKING_SECTION
* | [<---] EV_KM_VON                      TYPE        ZIA_2_KM_VON
* | [<---] EV_KM_BIS                      TYPE        ZIA_2_KM_BIS
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_arbeitsstelle_spabs_km.

*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       12.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*

    DATA(lt_as_sp_km) = go_arbeitsstelle->get_sperrabschnitte_km( ).

    DATA(lt_sp_km) = get_sperrabschnitte_km( it_sperrabschnitte_km = lt_as_sp_km
                                             iv_tunnel             = abap_true ).
    IF lt_sp_km IS INITIAL.
      lt_sp_km = get_sperrabschnitte_km( it_sperrabschnitte_km = lt_as_sp_km
                                         iv_tunnel             = abap_false ).
    ENDIF.

    ev_spabs = get_sperrabschnitt_for_km( it_sperrabschnitte_km = lt_sp_km ).

    get_km_from_sperrabschnitte( EXPORTING it_sperrabschnitte_km = lt_sp_km
                                 IMPORTING ev_km_von             = ev_km_von
                                           ev_km_bis             = ev_km_bis ).


  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->GET_ARBEITSSTELLE_TYPE
* +-------------------------------------------------------------------------------------------------+
* | [<-()] RV_VALUE                       TYPE        STRING
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_arbeitsstelle_type.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       12.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    rv_value = COND #( WHEN is_arbeitsstelle_btg( ) THEN `BTGarbeitsstelle` ELSE `arbeitsstelle` ).
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->GET_CURR_SPERRABSCHNITT
* +-------------------------------------------------------------------------------------------------+
* | [--->] IO_AUFTRAG                     TYPE REF TO ZCL_IA_2ORDER
* | [<-()] RV_VALUE                       TYPE        ZIA_2_SPABS
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_curr_sperrabschnitt.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       12.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    rv_value = COND #( WHEN gv_curr_sperrabschnitt IN mt_sperrabschnitt_tunnel "mt_sperrabschnitt_tunnel
                       THEN gv_curr_sperrabschnitt
                       ELSE io_auftrag->get_sperrabschnitt( ) ).
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->GET_JOB_NODE
* +-------------------------------------------------------------------------------------------------+
* | [--->] IO_AUFTRAG                     TYPE REF TO ZCL_IA_2ORDER
* | [<-()] RD_JOB                         TYPE REF TO TS_NODE_JOB
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_job_node.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       12.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    DATA(ls_auftrag) = io_auftrag->get_data( ).

    rd_job = NEW #( id = |{ ls_auftrag-aufnr ALPHA = OUT }| ).

    rd_job->description = ls_auftrag-ktext.

    rd_job->type = ls_auftrag-auart.

    DATA(lv_spabs) = get_curr_sperrabschnitt( io_auftrag = io_auftrag ).
    DATA(ls_km) = io_auftrag->get_km_by_est( iv_est = lv_spabs ).
    rd_job->km_from = get_km( iv_spabs = lv_spabs
                              iv_km    = ls_km-zkmin ).
*    rd_job->km_to = get_km( iv_spabs = lv_spabs  DEL>001< Ändern Sie ls km-min in ls km-zmax
*                            iv_km    = ls_km-zkmin ). DEL>001< Ändern Sie ls km-min in ls km-zmax
    rd_job->km_to = get_km( iv_spabs = lv_spabs iv_km = ls_km-zkmax ). "INS>001< Ändern Sie ls km-min in ls km-zmax

    rd_job->didok = ls_auftrag-zdidok.

    IF ls_auftrag-zstdkz = 'Q'. "INS >001< Wenn das Standortkennzeichen (ZSTDKZ) hinzufügen Q ist
      rd_job->qs = VALUE #( ( |{ ls_auftrag-zlage }| ) ). "INS >001< Wenn das Standortkennzeichen (ZSTDKZ) hinzufügen Q ist
    ELSE. "INS >001< Wenn das Standortkennzeichen (ZSTDKZ) hinzufügen nicht Q ist
      rd_job->qs =  VALUE #( ( |{ space }| ) ). "INS >001< Wert ist Raum
    ENDIF."INS >001<

    rd_job->interval_type = ls_auftrag-zintervall.
    rd_job->plan_group    = ls_auftrag-ingrp.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->GET_JSON_FROM_DATA
* +-------------------------------------------------------------------------------------------------+
* | [<-()] RV_VALUE                       TYPE        STRING
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_json_from_data.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       02.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    rv_value = /ui2/cl_json=>serialize( data        = gt_data
                                        compress    = abap_true
                                        pretty_name = /ui2/cl_json=>pretty_mode-camel_case ).
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Private Method ZCL_IA_2RAILOSCOPE=>GET_KM
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_SPABS                       TYPE        ZIA_2_SPERRABSCHNITT
* | [--->] IV_KM                          TYPE        ZIA_2_KM_MET
* | [<-()] RV_VALUE                       TYPE        STRING
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_km.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       02.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    DATA(lv_km) = CONV string( iv_km ).

    REPLACE ALL OCCURRENCES OF `.` IN lv_km WITH `` IN CHARACTER MODE.

    rv_value = |/{ iv_spabs }/{ lv_km }|.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Private Method ZCL_IA_2RAILOSCOPE=>GET_KM_FROM_SPERRABSCHNITTE
* +-------------------------------------------------------------------------------------------------+
* | [--->] IT_SPERRABSCHNITTE_KM          TYPE        ZIA_2ARBSTL_SPABSCHT_KM_T
* | [<---] EV_KM_VON                      TYPE        ZIA_2_KM_VON
* | [<---] EV_KM_BIS                      TYPE        ZIA_2_KM_BIS
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_km_from_sperrabschnitte.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       12.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    LOOP AT it_sperrabschnitte_km ASSIGNING FIELD-SYMBOL(<ls_sperrabschnitte_km>).
      ev_km_von = COND #( WHEN ev_km_von IS INITIAL THEN <ls_sperrabschnitte_km>-zkmin
                          ELSE COND #( WHEN ev_km_von <= <ls_sperrabschnitte_km>-zkmin THEN ev_km_von ELSE <ls_sperrabschnitte_km>-zkmin ) ).
      ev_km_bis = COND #( WHEN ev_km_bis >= <ls_sperrabschnitte_km>-zkmax THEN ev_km_bis ELSE <ls_sperrabschnitte_km>-zkmax ).
    ENDLOOP.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->GET_SPERRABSCHNITTE_KM
* +-------------------------------------------------------------------------------------------------+
* | [--->] IT_SPERRABSCHNITTE_KM          TYPE        ZIA_2ARBSTL_SPABSCHT_KM_T
* | [--->] IV_TUNNEL                      TYPE        ABAP_BOOL
* | [<-()] RT_VALUES                      TYPE        ZIA_2ARBSTL_SPABSCHT_KM_T
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_sperrabschnitte_km.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       12.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    rt_values = it_sperrabschnitte_km.

    IF iv_tunnel = abap_true.
      DELETE rt_values WHERE sperrabschnitt NOT IN mt_sperrabschnitt_tunnel."mt_sperrabschnitt_tunnel.
      IF has_totalsperrung( ).
        DELETE rt_values WHERE zintervallart <> zcl_ia_2utilities2=>mc_intervart_sp_ts.
      ELSE.
        DELETE rt_values WHERE zintervallart = zcl_ia_2utilities2=>mc_intervart_sp_ts.
      ENDIF.
    ELSE.
      DELETE rt_values WHERE sperrabschnitt IN mt_sperrabschnitt_tunnel."mt_sperrabschnitt_tunnel.
    ENDIF.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Private Method ZCL_IA_2RAILOSCOPE=>GET_SPERRABSCHNITT_FOR_KM
* +-------------------------------------------------------------------------------------------------+
* | [--->] IT_SPERRABSCHNITTE_KM          TYPE        ZIA_2ARBSTL_SPABSCHT_KM_T
* | [<-()] RV_VALUE                       TYPE        ZIA_2_ROEHRE
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_sperrabschnitt_for_km.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       12.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    DATA(lt_sperrabschnitte_km) = it_sperrabschnitte_km[].

    SORT lt_sperrabschnitte_km BY sperrabschnitt.

    LOOP AT lt_sperrabschnitte_km ASSIGNING FIELD-SYMBOL(<ls_sperrabschnitte_km>).
      rv_value = COND #( WHEN rv_value IS INITIAL THEN <ls_sperrabschnitte_km>-sperrabschnitt
                         ELSE |{ rv_value }{ <ls_sperrabschnitte_km>-sperrabschnitt+1 }| ).
    ENDLOOP.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->HAS_TOTALSPERRUNG
* +-------------------------------------------------------------------------------------------------+
* | [<-()] RV_VALUE                       TYPE        ABAP_BOOL
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD has_totalsperrung.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       12.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    rv_value = gv_totalsperrung.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->IS_ARBEITSSTELLE_BTG
* +-------------------------------------------------------------------------------------------------+
* | [<-()] RV_VALUE                       TYPE        ABAP_BOOL
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD is_arbeitsstelle_btg.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       12.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    rv_value = boolc( get_arbeitsstelle_btg( ) IS NOT INITIAL ).
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->IS_MET_USED
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_MET_ID                      TYPE        ZIA_2_ID_MET
* | [<-()] RV_VALUE                       TYPE        ABAP_BOOL
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD is_met_used.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       02.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    rv_value = boolc( iv_met_id IN gt_metid_range ).
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->SELECT_NAME_BTG
* +-------------------------------------------------------------------------------------------------+
* | [<---] EV_ID_BTG                      TYPE        ZIA_2_ID_BTG
* | [<---] EV_ZKTEXT_DE                   TYPE        ZIA_2_KTEXT40_DE
* | [<---] EV_ZKTEXT_IT                   TYPE        ZIA_2_KTEXT40_IT
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD select_name_btg.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       12.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    DATA: ls_data TYPE  zia_2order.
    TRY.
        ls_data =  go_arbeitsstelle->get_auftrag( iv_index = 1 )->get_data( ).
        ##WARN_OK
        SELECT SINGLE zid_btg, zktext_de, zktext_it
        FROM zia_2building INTO @DATA(ls_btg)
        WHERE zdidok = @ls_data-zdidok AND
              zlage  = @ls_data-zlage .

        ev_id_btg = ls_btg-zid_btg.
        ev_zktext_de = ls_btg-zktext_de.
        ev_zktext_it = ls_btg-zktext_it.
        ##NO_HANDLER
                                                      "#EC NEED_CX_ROOT
      CATCH cx_no_check.
    ENDTRY.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->SET_CURR_SPERRABSCHNITT
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_VALUE                       TYPE        ZIA_2_SPABS
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD set_curr_sperrabschnitt.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       12.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    gv_curr_sperrabschnitt = iv_value.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->SET_TOTALSPERRUNG
* +-------------------------------------------------------------------------------------------------+
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD set_totalsperrung.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       12.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*
    TRY .
        gv_totalsperrung = go_arbeitsstelle->has_ts( ).
      CATCH cx_sy_ref_is_initial.
        gv_totalsperrung = abap_false.
    ENDTRY.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->SET_USED_MET_ID
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_MET_ID                      TYPE        ZIA_2_ID_MET
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD set_used_met_id.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       12.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*

    CHECK iv_met_id IS NOT INITIAL.

    READ TABLE gt_metid_range ASSIGNING FIELD-SYMBOL(<ls_metid_range>) WITH KEY low = iv_met_id BINARY SEARCH.
    IF <ls_metid_range> IS NOT ASSIGNED.
      INSERT VALUE #( sign = 'I' option = 'EQ' low = iv_met_id ) INTO gt_metid_range INDEX sy-tabix.
    ENDIF.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2RAILOSCOPE->_GET_TEST_JSON
* +-------------------------------------------------------------------------------------------------+
* | [<-()] RV_VALUE                       TYPE        STRING
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD _get_test_json.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description :
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       12.08.2026     tcs / Venkateswarlu Batta(E559441)
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*         ...
*----------------------------------------------------------------------*

*    DATA lv_object TYPE string.
*
*    lv_object = | "type": "arbeitsstelle", "name": "N02", "description": "Arbeitsstellendetails Regel-/ Jokerintervall Schiene - N02", kmFrom: "/E/108169", "kmTo": "/E/111918",|.
*    lv_object = |{ lv_object } "qs": ["QS1110"], "access": "Schiene" |.
*    rv_value = |{ rv_value }\{{ lv_object }\},|.
*
*    lv_object = | "type": "arbeitsstelle", "name": "N01", "description": "Arbeitsstellendetails Regel-/ Jokerintervall Schiene - N01", kmFrom: "/E/115669", "kmTo": "/E/122835",|.
*    lv_object = |{ lv_object } "access": "Schiene" |.
*    rv_value = |{ rv_value }\{{ lv_object }\},|.
*
*    lv_object = | "type": "arbeitsstelle", "name": "S01", "description": "Arbeitsstellendetails Regel-/ Jokerintervall Schiene - S01", "kmFrom": "/E/128140", "kmTo": "/E/130947",|.
*    lv_object = |{ lv_object } "qs": ["QS1300" , "QS1297","QS1288", "QS1300", "QS1291","QS1306" ], "access": "Schiene" |.
*    rv_value = |{ rv_value }\{{ lv_object }\},|.
*
*    lv_object = | "type": "arbeitsstelle", "name": "S02", "description": "Arbeitsstellendetails Regel-/ Jokerintervall Schiene - S02", "kmFrom": "/E/133756", "kmTo": "/E/143770",|.
*    lv_object = |{ lv_object } "qs": ["QS1363" , "QS1359","QS1372", "QS1356", "QS1341" ], "access": "Schiene" |.
*    rv_value = |{ rv_value }\{{ lv_object }\},|.
*
*    lv_object = | "type": "arbeitsstelle", "name": "S03", "description": "Arbeitsstellendetails Regel-/ Jokerintervall Schiene - S03", "kmFrom": "/E/152208", "kmTo": "/E/154082",|.
*    lv_object = |{ lv_object } "access": "Schiene" |.
*    rv_value = |{ rv_value }\{{ lv_object }\},|.
*
*    lv_object = | "type": "met", "name": "MET-1", "description": "MET Standort 1", "km": "/E/120740", "isUsed": true |.
*    rv_value = |{ rv_value }\{{ lv_object }\},|.
*
*    lv_object = | "type": "met", "name": "MET-2", "description": "MET Standort 2", "km": "/E/140380", "isUsed": false |.
*    rv_value = |{ rv_value }\{{ lv_object }\},|.
*
*    lv_object = | "type": "met", "name": "MET-3", "description": "MET Standort 3", "km": "/W/221050", "isUsed": false |.
*    rv_value = |{ rv_value }\{{ lv_object }\},|.
*
*    lv_object = | "type": "met", "name": "MET-4", "description": "MET Standort 4", "km": "/W/240610", "isUsed": false |.
*    rv_value = |{ rv_value }\{{ lv_object }\},|.
*
*    rv_value = |[ { rv_value } ]|.

    DATA lv_object TYPE string.
    CONSTANTS:
      lc_object1  TYPE string VALUE ' "type": "arbeitsstelle", "name": "N02", "description": "Arbeitsstellendetails Regel-/ Jokerintervall Schiene - N02", kmFrom: "/E/108169", "kmTo": "/E/111918", ',
      lc_object2  TYPE string VALUE ' "type": "arbeitsstelle", "name": "N01", "description": "Arbeitsstellendetails Regel-/ Jokerintervall Schiene - N01", kmFrom: "/E/115669", "kmTo": "/E/122835", ',
      lc_object3  TYPE string VALUE ' "type": "arbeitsstelle", "name": "S01", "description": "Arbeitsstellendetails Regel-/ Jokerintervall Schiene - S01", "kmFrom": "/E/128140", "kmTo": "/E/130947", ',
      lc_object4  TYPE string VALUE ' "type": "arbeitsstelle", "name": "S02", "description": "Arbeitsstellendetails Regel-/ Jokerintervall Schiene - S02", "kmFrom": "/E/133756", "kmTo": "/E/143770", ',
      lc_object5  TYPE string VALUE ' "type": "arbeitsstelle", "name": "S03", "description": "Arbeitsstellendetails Regel-/ Jokerintervall Schiene - S03", "kmFrom": "/E/152208", "kmTo": "/E/154082", ',
      lc_object6  TYPE string VALUE ' "type": "met", "name": "MET-1", "description": "MET Standort 1", "km": "/E/120740", "isUsed": true ',
      lc_object7  TYPE string VALUE ' "type": "met", "name": "MET-2", "description": "MET Standort 2", "km": "/E/140380", "isUsed": false ',
      lc_object8  TYPE string VALUE ' "type": "met", "name": "MET-3", "description": "MET Standort 3", "km": "/W/221050", "isUsed": false ',
      lc_object9  TYPE string VALUE ' "type": "met", "name": "MET-4", "description": "MET Standort 4", "km": "/W/240610", "isUsed": false ',
      lc_object11 TYPE string VALUE '"qs": ["QS1110"], "access": "Schiene"',
      lc_object22 TYPE string VALUE '"access": "Schiene"',
      lc_object33 TYPE string VALUE '"qs": ["QS1300" , "QS1297","QS1288", "QS1300", "QS1291","QS1306" ], "access": "Schiene"',
      lc_object44 TYPE string VALUE '"qs": ["QS1363" , "QS1359","QS1372", "QS1356", "QS1341" ], "access": "Schiene"'.

    lv_object = lc_object1."| "type": "arbeitsstelle", "name": "N02", "description": "Arbeitsstellendetails Regel-/ Jokerintervall Schiene - N02", kmFrom: "/E/108169", "kmTo": "/E/111918",|.
    lv_object = |{ lv_object } { lc_object11 } |. ""qs": ["QS1110"], "access": "Schiene" |.
    rv_value = |{ rv_value }\{{ lv_object }\},|.

    lv_object = lc_object2."| "type": "arbeitsstelle", "name": "N01", "description": "Arbeitsstellendetails Regel-/ Jokerintervall Schiene - N01", kmFrom: "/E/115669", "kmTo": "/E/122835",|.
    lv_object = |{ lv_object } { lc_object22 } |. ""access": "Schiene" |.
    rv_value = |{ rv_value }\{{ lv_object }\},|.

    lv_object = lc_object3."| "type": "arbeitsstelle", "name": "S01", "description": "Arbeitsstellendetails Regel-/ Jokerintervall Schiene - S01", "kmFrom": "/E/128140", "kmTo": "/E/130947",|.
    lv_object = |{ lv_object } { lc_object33 } |. ""qs": ["QS1300" , "QS1297","QS1288", "QS1300", "QS1291","QS1306" ], "access": "Schiene" |.
    rv_value = |{ rv_value }\{{ lv_object }\},|.

    lv_object = lc_object4."| "type": "arbeitsstelle", "name": "S02", "description": "Arbeitsstellendetails Regel-/ Jokerintervall Schiene - S02", "kmFrom": "/E/133756", "kmTo": "/E/143770",|.
    lv_object = |{ lv_object } { lc_object44 } |. ""qs": ["QS1363" , "QS1359","QS1372", "QS1356", "QS1341" ], "access": "Schiene" |.
    rv_value = |{ rv_value }\{{ lv_object }\},|.

    lv_object = lc_object5."| "type": "arbeitsstelle", "name": "S03", "description": "Arbeitsstellendetails Regel-/ Jokerintervall Schiene - S03", "kmFrom": "/E/152208", "kmTo": "/E/154082",|.
    lv_object = |{ lv_object } { lc_object22 } |.""access": "Schiene" |.
    rv_value = |{ rv_value }\{{ lv_object }\},|.

    lv_object = lc_object6."| "type": "met", "name": "MET-1", "description": "MET Standort 1", "km": "/E/120740", "isUsed": true |.
    rv_value = |{ rv_value }\{{ lv_object }\},|.

    lv_object = lc_object7."| "type": "met", "name": "MET-2", "description": "MET Standort 2", "km": "/E/140380", "isUsed": false |.
    rv_value = |{ rv_value }\{{ lv_object }\},|.

    lv_object = lc_object8."| "type": "met", "name": "MET-3", "description": "MET Standort 3", "km": "/W/221050", "isUsed": false |.
    rv_value = |{ rv_value }\{{ lv_object }\},|.

    lv_object = lc_object9."| "type": "met", "name": "MET-4", "description": "MET Standort 4", "km": "/W/240610", "isUsed": false |.
    rv_value = |{ rv_value }\{{ lv_object }\},|.

    rv_value = |[ { rv_value } ]|.

  ENDMETHOD.
ENDCLASS.