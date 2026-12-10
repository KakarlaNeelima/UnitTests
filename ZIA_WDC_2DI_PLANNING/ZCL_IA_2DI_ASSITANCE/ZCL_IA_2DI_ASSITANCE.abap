CLASS zcl_ia_2di_assitance DEFINITION
  PUBLIC
  INHERITING FROM cl_wd_component_assistance
  CREATE PUBLIC .

  PUBLIC SECTION.

    TYPES:
      BEGIN OF ts_data,
        zid_dispo     TYPE zia_2_id_disposition,
        ztag          TYPE zia_2_day,
        zid_quali     TYPE zia_2_id_qualifications,
        zueuser       TYPE zia_2_uname,
        id_extern     TYPE zia_2_id_externals,
*        is_al         TYPE boolean,
        is_al         TYPE zia_2_is_al,
        is_sc         TYPE zia_2_is_sc,
        zno_dispo     TYPE zia_2_no_disposition,
        has_changed   TYPE boolean,
        vorname       TYPE pad_vorna,
        nachname      TYPE pad_nachn,
        firma         TYPE zia_2_company,
        telefonnummer TYPE ad_mbnmbr1,
        gsmr          TYPE zia_2_mobilenr,
        spras         TYPE langu,
        zid_quali1    TYPE zia_2_id_qualifications,
        aufnr         TYPE aufnr,
        zobjid        TYPE cr_objid,
        zobjty        TYPE cr_objty,
      END OF ts_data .
    TYPES:
      tt_dispo_quali_data TYPE STANDARD TABLE OF ts_data WITH EMPTY KEY .
    TYPES ts_po_wds TYPE zia_2_di_orders_wd_s .
    TYPES:
      tt_dispo  TYPE STANDARD TABLE OF zia_2di_dispo WITH DEFAULT KEY .
    TYPES:
*  types:
*    tt_ti_dispo TYPE STANDARD TABLE OF ts_ti_dispo WITH EMPTY KEY .
      BEGIN OF ts_log_po_data,
        mandt           TYPE mandt,
        logid           TYPE zia_2id,
        schicht         TYPE zia_2_wrkshift,
        ti_date         TYPE zia_2_day,
        zzperi          TYPE zia_2_perimeters,
        request_date    TYPE zia_2_request_date,
        request_time    TYPE zia_2_request_time,
        request_status  TYPE zia_2_request_status,
        sst_name        TYPE zia_2_if_name,
        uname           TYPE zia_2_uname,
        response_status TYPE zia_2_response_status,
      END OF ts_log_po_data .
    TYPES:
*  types:
*    tt_ti_dispo TYPE STANDARD TABLE OF ts_ti_dispo WITH EMPTY KEY .
      tt_log_po_data TYPE STANDARD TABLE OF ts_log_po_data WITH EMPTY KEY .
    TYPES:
      BEGIN OF ts_dispo_qualis,
        zid_dispo     TYPE zia_2_id_disposition,  "
        ztag          TYPE zia_2_day,             "
        zid_quali     TYPE zia_2_id_qualifications, "
        zueuser       TYPE zia_2_uname,           "
        id_extern     TYPE zia_2_id_externals,    "
*        is_al         TYPE boolean,
        is_al         TYPE zia_2_is_al,
        is_sc         TYPE zia_2_is_sc,
        zno_dispo     TYPE zia_2_no_disposition,
        has_changed   TYPE boolean,
        vorname       TYPE pad_vorna,
        nachname      TYPE pad_nachn,
        firma         TYPE zia_2_company,
        telefonnummer TYPE ad_mbnmbr1,
        gsmr          TYPE zia_2_mobilenr,
        spras         TYPE langu,
      END OF ts_dispo_qualis .
    TYPES:
      tt_dispo_qualis TYPE STANDARD TABLE OF ts_dispo_qualis WITH EMPTY KEY .
    TYPES:
      BEGIN OF ts_qualis,
        mandt     TYPE zia_2di_qualis-mandt,
        zid_quali TYPE zia_2di_qualis-zid_quali,
        aufnr     TYPE zia_2di_qualis-aufnr,
        zobjid    TYPE zia_2di_qualis-zobjid,
        zobjty    TYPE zia_2di_qualis-zobjty,
      END OF ts_qualis .
    TYPES:
      tt_t_qualis TYPE STANDARD TABLE OF ts_qualis WITH EMPTY KEY .
    TYPES:
      BEGIN OF ts_eam_ostat_sph_t,
        eamovrlprocsubphase     TYPE eam_ostat_sph_t-eamovrlprocsubphase,
        eamovrlprocsubphasedesc TYPE eam_ostat_sph_t-eamovrlprocsubphasedesc,
      END OF ts_eam_ostat_sph_t .
    TYPES:
      tt_t_eam_ostat_sph_t TYPE STANDARD TABLE OF ts_eam_ostat_sph_t WITH EMPTY KEY .
    TYPES:
      tt_orders TYPE STANDARD TABLE OF zia_2_di_orders_wd_s WITH DEFAULT KEY .
    TYPES:
      BEGIN OF ts_spez_as_auftrag,
        aufnr   TYPE zia_2di_orders-aufnr,
        counter TYPE i,
      END OF ts_spez_as_auftrag .
    TYPES:
      tt_spez_as_auftrag TYPE STANDARD TABLE OF ts_spez_as_auftrag WITH DEFAULT KEY .
    TYPES:
      BEGIN OF ts_auftrag,
        aufnr  TYPE zia_2di_orders-aufnr,
        tplnr  TYPE zia_2di_orders-tplnr,
        gstrp  TYPE zia_2di_orders-gstrp,
        gltrp  TYPE zia_2di_orders-gltrp,
        zzperi TYPE zia_2di_orders-zzperi,
      END OF ts_auftrag .
    TYPES:
      BEGIN OF ts_dispo_user_data,
        uname    TYPE zia_2_uname,
        bname    TYPE zia_2_uname,
        vorname  TYPE pad_vorna,
        nachname TYPE pad_nachn,
        firma    TYPE zia_2_company,
        spras    TYPE langu,
        telefon  TYPE ad_mbnmbr1,
        id_main  TYPE zia_2mains-id,
      END OF ts_dispo_user_data .
    TYPES:
      BEGIN OF  ts_aufnr,
        aufnr TYPE aufnr,
        count TYPE i,
      END OF tS_aufnr .
    TYPES:
      tt_aufnr TYPE STANDARD TABLE OF ts_aufnr WITH DEFAULT KEY .
    TYPES:
      BEGIN OF ts_arbst,
        arbst_stext	         TYPE	char32,
        design               TYPE wdui_button_design,
        tooltip	             TYPE	char128,
        image_source         TYPE char128,
        image_source_spez_as TYPE char128,
        edit_mode	           TYPE	boolean,
      END OF ts_arbst .
    TYPES:
      tt_arbst TYPE STANDARD TABLE OF ts_arbst WITH DEFAULT KEY .

    DATA:
      gt_ti_dispo      TYPE STANDARD TABLE OF zia_2di_dispo .
    CONSTANTS mc_gbt TYPE string VALUE 'GBT' ##NO_TEXT.
    CONSTANTS mc_cbt TYPE string VALUE 'CBT' ##NO_TEXT.
    CONSTANTS mc_dat_nav_gbt TYPE string VALUE 'DATE_NAVIGATOR_GBT' ##NO_TEXT.
    CONSTANTS mc_dat_nav_cbt TYPE string VALUE 'DATE_NAVIGATOR_CBT' ##NO_TEXT.
    CONSTANTS mc_btn_search TYPE string VALUE 'BTN_SUCHEN' ##NO_TEXT.
    CONSTANTS mc_ext_prefix TYPE string VALUE 'EXT' ##NO_TEXT.
    DATA gv_tunnel TYPE string .

    CLASS-METHODS wd_unlock_all_aufnr
      IMPORTING
        !ii_element TYPE REF TO if_wd_context_node .
    CLASS-METHODS wd_switch_selected_arbst
      IMPORTING
        !ii_old TYPE REF TO if_wd_context_element
        !ii_new TYPE REF TO if_wd_context_element .
    CLASS-METHODS set_ready_for_execution
      IMPORTING
        !iv_datum TYPE dats
        !iv_aufnr TYPE aufnr .
    CLASS-METHODS get_workplaces
      IMPORTING
        !iv_peri        TYPE string
        !iv_datum       TYPE dats OPTIONAL
      RETURNING
        VALUE(rt_arbst) TYPE tt_arbst .
    METHODS update_di_orders
      IMPORTING
        !is_auftrag TYPE zia_2_di_orders_wd_s .
    CLASS-METHODS get_workorders
      IMPORTING
        !iv_peri        TYPE string
        !iv_datum       TYPE dats OPTIONAL
      RETURNING
        VALUE(rt_aufnr) TYPE tt_aufnr .
    METHODS webgui_simple_call_transaction
      IMPORTING
        !iv_tcode    TYPE tcode
        !iv_okcode   TYPE syucomm
        !iv_parnam   TYPE memoryid
        !iv_parval   TYPE string
        !ii_comp_api TYPE REF TO if_wd_component .
    METHODS webgui_get_url
      IMPORTING
        !iv_tcode      TYPE tcode
        !iv_okcode     TYPE syucomm OPTIONAL
        !iv_parnam     TYPE memoryid OPTIONAL
        !iv_parval     TYPE string OPTIONAL
        !it_parameters TYPE tihttpnvp OPTIONAL
      RETURNING
        VALUE(rv_url)  TYPE string .
    CLASS-METHODS wd_clear_dispo_elemnt
      IMPORTING
        !is_dispo   TYPE zia_2_di_dispo_alv_s
        !ii_element TYPE REF TO if_wd_context_element .
    METHODS set_new_dispo_user
      CHANGING
        !cs_data TYPE zia_2_di_dispo_alv_s
      RAISING
        zcx_ia_2failure .
    METHODS get_dispo_user_data
      IMPORTING
        !iv_uname      TYPE zia_2_uname
      RETURNING
        VALUE(rs_data) TYPE ts_dispo_user_data
      RAISING
        zcx_ia_2failure .
    METHODS get_path_to_mime
      IMPORTING
        !iv_mime       TYPE string
      RETURNING
        VALUE(rv_path) TYPE string .
    CLASS-METHODS wd_set_dispo_elemnt
      IMPORTING
        !is_dispo   TYPE zia_2_di_dispo_alv_s
        !ii_element TYPE REF TO if_wd_context_element .
    CLASS-METHODS get_auftrag
      IMPORTING
        !iv_aufnr         TYPE aufnr
      RETURNING
        VALUE(rs_auftrag) TYPE ts_auftrag .
    CLASS-METHODS get_quali
      IMPORTING
        !iv_aufnr       TYPE aufnr
      RETURNING
        VALUE(rv_quali) TYPE zia_2_count_mains .
    CLASS-METHODS get_gbt_order_count
      IMPORTING
        !iv_date        TYPE dats
      RETURNING
        VALUE(rv_count) TYPE i .
    CLASS-METHODS get_spez_as_auftraege
      IMPORTING
        !iv_first_date            TYPE dats
        !iv_peri                  TYPE string
      RETURNING
        VALUE(rt_spez_as_auftrag) TYPE tt_spez_as_auftrag .
    CLASS-METHODS get_orders
      IMPORTING
        !iv_first_date    TYPE dats
        !iv_peri          TYPE string
        !iv_arbst_stext   TYPE char32
      RETURNING
        VALUE(rt_auftrag) TYPE tt_orders .
    CLASS-METHODS get_all_orders
      IMPORTING
        !iv_aufnr        TYPE aufnr
      RETURNING
        VALUE(rt_orders) TYPE tt_orders .
    CLASS-METHODS get_cbt_order_count
      IMPORTING
        !iv_date        TYPE dats
      RETURNING
        VALUE(rv_count) TYPE i .
    CLASS-METHODS get_results
      IMPORTING
        !iv_maintordovrlprocsubphase TYPE eam_ostat_sphase
      RETURNING
        VALUE(rv_string)             TYPE string .
    CLASS-METHODS get_all_quali
      IMPORTING
        !iv_aufnr       TYPE aufnr
      RETURNING
        VALUE(rt_quali) TYPE tt_t_qualis .
    CLASS-METHODS get_log_po_data
      IMPORTING
        !iv_date              TYPE dats
        !iv_peri              TYPE string
      RETURNING
        VALUE(rt_log_po_data) TYPE tt_log_po_data .
    METHODS update_dispo
      IMPORTING
        !it_dispo TYPE tt_dispo .
    METHODS get_dispo_data
      IMPORTING
        !is_auftraege   TYPE ts_po_wds
      RETURNING
        VALUE(rt_dispo) TYPE tt_dispo_quali_data .
    METHODS get_subphase
      IMPORTING
        !iv_aufnr          TYPE aufnr
      RETURNING
        VALUE(rv_subphase) TYPE string .
    CLASS-METHODS update_component
      IMPORTING
        !iv_aufnr  TYPE aufnr
        !iv_zzperi TYPE zia_2_perimeters
        !iv_zdidok TYPE zia_2_duty_doc
        !iv_zlage  TYPE zia_2_location .
    CLASS-METHODS update_status_of_order
      IMPORTING
        !iv_objnr         TYPE j_objnr
        !iv_status_number TYPE jest-stat
        !iv_inactive      TYPE char1 .
protected section.
private section.

  methods GET_EXT_MAIN_DATA
    importing
      !IV_BNAME type ZIA_2_UNAME
    returning
      value(RS_DATA) type TS_DISPO_USER_DATA
    raising
      ZCX_IA_2FAILURE .
  methods GET_INT_USER_DATA
    importing
      !IV_UNAME type ZIA_2_UNAME
    returning
      value(RS_DATA) type TS_DISPO_USER_DATA
    raising
      ZCX_IA_2FAILURE .
  methods GET_INT_MAIN_DATA
    importing
      !IV_UNAME type ZIA_2_UNAME
    returning
      value(RS_DATA) type TS_DISPO_USER_DATA
    raising
      ZCX_IA_2FAILURE .
ENDCLASS.



CLASS ZCL_IA_2DI_ASSITANCE IMPLEMENTATION.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Public Method ZCL_IA_2DI_ASSITANCE=>GET_WORKORDERS
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_PERI                        TYPE        STRING
* | [--->] IV_DATUM                       TYPE        DATS(optional)
* | [<-()] RT_AUFNR                       TYPE        TT_AUFNR
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD get_workorders.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                 *
*----------------------------------------------------------------------*
*
*-----------ÄNDERUNGSDOKUMENTATION / DOCUMENTATION OF CHANGES----------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER          *
* BESCHREIBUNG / DESCRIPTION                                           *
*----------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA        *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                             *
* Retrieves work orders with count of distinct workplaces (zti_as)    *
* for a given perimeter and date.                                     *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*
  " GET WORKORDERS
  SELECT auftrag~aufnr AS a, COUNT( DISTINCT arbst~zti_as ) AS counter
       FROM zia_2di_orders AS auftrag
       LEFT OUTER JOIN zia_2di_wrkplace AS arbst ON arbst~zdidok EQ auftrag~zdidok AND
                                                  arbst~zlage  EQ auftrag~zlage
       INTO TABLE @rt_aufnr
       WHERE gstrp <= @iv_datum
         AND gltrp >= @iv_datum
         AND auftrag~zzperi = @iv_peri
       GROUP BY auftrag~aufnr.
ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Public Method ZCL_IA_2DI_ASSITANCE=>GET_WORKPLACES
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_PERI                        TYPE        STRING
* | [--->] IV_DATUM                       TYPE        DATS(optional)
* | [<-()] RT_ARBST                       TYPE        TT_ARBST
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD get_workplaces.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                 *
*----------------------------------------------------------------------*
*
*-----------ÄNDERUNGSDOKUMENTATION / DOCUMENTATION OF CHANGES----------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER          *
* BESCHREIBUNG / DESCRIPTION                                           *
*----------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA        *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                             *
* Retrieves workplaces for the given perimeter and date, returning    *
* workplace IDs, descriptions and status icons                        *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*
  DATA: lt_mp_arbst TYPE TABLE OF zia_2_mp_workplace_wd.

  " GET WORKPLACES BASED ON TUNNEL
  SELECT DISTINCT a~zti_as, b~zktext
  FROM zia_2di_wrkplace AS a
    INNER JOIN zia_2di_wrkplact AS b
    ON a~zzperi = b~zzperi AND a~zti_as = b~zti_as
  INTO TABLE @DATA(lt_workplace)
  WHERE a~zzperi = @iv_peri AND b~zlangu = @sy-langu .

  SORT lt_workplace BY zti_as ASCENDING.

  " FILLING RESULT
  lt_mp_arbst = VALUE #( FOR <ls_workplace> IN lt_workplace
                      ( arbst_stext  = <ls_workplace>-zti_as
                        design       = 00
                        tooltip      = <ls_workplace>-zktext
                        image_source = zcl_ia_2dispo_usr=>get_dispo_status_as_icon( iv_datum    = iv_datum
                                                                                            iv_arbst    = <ls_workplace>-zti_as
                                                                                            iv_perimter = CONV zia_2_perimeters( iv_peri ) )
                        edit_mode    = abap_false
                       )
                   ).
  rt_arbst = lt_mp_arbst[] .
ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Public Method ZCL_IA_2DI_ASSITANCE=>WD_SWITCH_SELECTED_ARBST
* +-------------------------------------------------------------------------------------------------+
* | [--->] II_OLD                         TYPE REF TO IF_WD_CONTEXT_ELEMENT
* | [--->] II_NEW                         TYPE REF TO IF_WD_CONTEXT_ELEMENT
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD wd_switch_selected_arbst.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                 *
*----------------------------------------------------------------------*
*
*-----------ÄNDERUNGSDOKUMENTATION / DOCUMENTATION OF CHANGES----------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER          *
* BESCHREIBUNG / DESCRIPTION                                           *
*----------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA        *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                             *
* Method to switch the design and edit mode flags between two          *
* workplace interface instances (ii_new and ii_old).                   *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*

    DATA: ls_mp_arbst TYPE zia_2_mp_wrkpl_wd.

    " Get static attributes from new workplace instance
    ii_new->get_static_attributes( IMPORTING static_attributes = ls_mp_arbst ).
    " Set design to 01 and edit mode to false for new instance
    ls_mp_arbst-design = 01.
    ls_mp_arbst-edit_mode = abap_false.
    " Update new workplace instance with modified attributes
    ii_new->set_static_attributes( static_attributes = ls_mp_arbst ).

    " Get static attributes from old workplace instance
    ii_old->get_static_attributes( IMPORTING static_attributes = ls_mp_arbst ).
    " Set design to 00 and edit mode to false for old instance
    ls_mp_arbst-design = 00.
    ls_mp_arbst-edit_mode = abap_false.
    " Update old workplace instance with modified attributes
    ii_old->set_static_attributes( static_attributes = ls_mp_arbst ).

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Public Method ZCL_IA_2DI_ASSITANCE=>WD_UNLOCK_ALL_AUFNR
* +-------------------------------------------------------------------------------------------------+
* | [--->] II_ELEMENT                     TYPE REF TO IF_WD_CONTEXT_NODE
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD wd_unlock_all_aufnr.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                 *
*----------------------------------------------------------------------*
*
*-----------ÄNDERUNGSDOKUMENTATION / DOCUMENTATION OF CHANGES----------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER          *
* BESCHREIBUNG / DESCRIPTION                                           *
*----------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA        *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                             *
* Method to unlock all order numbers retrieved from Web Dynpro static  *
* attributes table.                                                    *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*

    " Declare internal table to store order numbers retrieved from Web Dynpro
    DATA: lt_auftraege TYPE STANDARD TABLE OF zia_2_di_orders_wd_s.

    " Retrieve static attributes (orders) from Web Dynpro component into lt_auftraege
    ii_element->get_static_attributes_table( IMPORTING table = lt_auftraege ).

    " Loop through each order and unlock it
    LOOP AT lt_auftraege ASSIGNING FIELD-SYMBOL(<ls_auftraege>).
      " Call unlock method for the order number
      zcl_ia_2di_order=>unlock( iv_aufnr = <ls_auftraege>-aufnr ).
    ENDLOOP.

  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_IA_2DI_ASSITANCE->WEBGUI_GET_URL
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_TCODE                       TYPE        TCODE
* | [--->] IV_OKCODE                      TYPE        SYUCOMM(optional)
* | [--->] IV_PARNAM                      TYPE        MEMORYID(optional)
* | [--->] IV_PARVAL                      TYPE        STRING(optional)
* | [--->] IT_PARAMETERS                  TYPE        TIHTTPNVP(optional)
* | [<-()] RV_URL                         TYPE        STRING
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD webgui_get_url.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                 *
*----------------------------------------------------------------------*
*
*-----------ÄNDERUNGSDOKUMENTATION / DOCUMENTATION OF CHANGES----------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER          *
* BESCHREIBUNG / DESCRIPTION                                           *
*----------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA        *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                             *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*

  ##NEEDED  DATA: lv_url       TYPE string,
          lv_host      TYPE string,
          lv_port      TYPE string,
          lv_protocol  TYPE string,
  ##NEEDED        lv_parameter TYPE string,
          lv_abs_url   TYPE string.

  " CALL METHOD TO GET CURRENT HTTP HOST, PORT AND PROTOCOL
  cl_http_server=>if_http_server~get_location(
    IMPORTING host         = lv_host
              port         = lv_port
              out_protocol = lv_protocol ).

  " BUILD THE BASE URL FOR WEBGUI ACCESS USING OBTAINED HOST, PORT, PROTOCOL
  CONCATENATE lv_protocol
              '://' lv_host ':' lv_port
              '/SAP/BC/GUI/SAP/ITS/WEBGUI/?SAP-CLIENT=' sy-mandt
              '&SAP-THEME=SAP_CORBU'
              '&~TRANSACTION=' iv_tcode
              INTO lv_abs_url.

  " IF A PARAMETER NAME IS PASSED, ADD IT TO URL WITH VALUE AND OKCODE
  IF iv_parnam IS NOT INITIAL.
    CONCATENATE lv_abs_url '&' iv_parnam '=' iv_parval '&~OKCODE=' iv_okcode INTO lv_abs_url.

    " ELSE IF A TABLE OF PARAMETERS IS PASSED, LOOP AND APPEND EACH PARAMETER TO URL
  ELSEIF it_parameters IS NOT INITIAL.
    FIELD-SYMBOLS: <ls_parameter> LIKE LINE OF it_parameters.
    LOOP AT it_parameters ASSIGNING <ls_parameter>.
      " APPEND PARAMETER NAME AND VALUE PROPERLY ENCODED TO URL
      CALL METHOD cl_http_server=>append_field_url
        EXPORTING
          name  = <ls_parameter>-name
          value = <ls_parameter>-value
        CHANGING
          url   = lv_abs_url.
    ENDLOOP.

    " IF OKCODE IS PASSED, APPEND IT TO THE URL
    IF iv_okcode IS NOT INITIAL.
      CONCATENATE lv_abs_url '&~OKCODE=' iv_okcode INTO lv_abs_url.
    ENDIF.
  ENDIF.

  " RETURN THE FINAL CONSTRUCTED URL
  rv_url = lv_abs_url.

ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_IA_2DI_ASSITANCE->WEBGUI_SIMPLE_CALL_TRANSACTION
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_TCODE                       TYPE        TCODE
* | [--->] IV_OKCODE                      TYPE        SYUCOMM
* | [--->] IV_PARNAM                      TYPE        MEMORYID
* | [--->] IV_PARVAL                      TYPE        STRING
* | [--->] II_COMP_API                    TYPE REF TO IF_WD_COMPONENT
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD webgui_simple_call_transaction.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                 *
*----------------------------------------------------------------------*
*
*-----------ÄNDERUNGSDOKUMENTATION / DOCUMENTATION OF CHANGES----------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER          *
* BESCHREIBUNG / DESCRIPTION                                           *
*----------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA        *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                             *
* Opens a WebGUI transaction in an external window with optional       *
* parameters.                                                         *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*
  ii_comp_api->get_window_manager( )->create_external_window( EXPORTING url = webgui_get_url( iv_tcode  = iv_tcode
                                                                                              iv_okcode = iv_okcode
                                                                                              iv_parnam = iv_parnam
                                                                                              iv_parval = iv_parval ) )->open( ).
ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_IA_2DI_ASSITANCE->GET_DISPO_USER_DATA
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_UNAME                       TYPE        ZIA_2_UNAME
* | [<-()] RS_DATA                        TYPE        TS_DISPO_USER_DATA
* | [!CX!] ZCX_IA_2FAILURE
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD get_dispo_user_data.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                 *
*----------------------------------------------------------------------*
*
*-----------ÄNDERUNGSDOKUMENTATION / DOCUMENTATION OF CHANGES----------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER          *
* BESCHREIBUNG / DESCRIPTION                                           *
*----------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA        *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                             *
* Retrieves dispo user data based on username prefix;                 *
* delegates to external or internal user data retrieval accordingly.  *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*


  " Skip processing if input username is empty
  CHECK iv_uname IS NOT INITIAL.

  " Determine user type by checking first 3 characters of username
  CASE iv_uname(3).
    WHEN mc_ext_prefix.              " External company user
      rs_data = me->get_ext_main_data( iv_uname ).
    WHEN OTHERS.                     " Internal SBB user
      rs_data = me->get_int_user_data( iv_uname ).
  ENDCASE.

ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2DI_ASSITANCE->GET_EXT_MAIN_DATA
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_BNAME                       TYPE        ZIA_2_UNAME
* | [<-()] RS_DATA                        TYPE        TS_DISPO_USER_DATA
* | [!CX!] ZCX_IA_2FAILURE
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD get_ext_main_data.
*--------------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                   *
*--------------------------------------------------------------------------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER            *
* BESCHREIBUNG / DESCRIPTION                                             *
*--------------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA          *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                               *
* Retrieves external main user data from ZIA_2MAINS table by user name.  *
* Raises exception if no data found.                                     *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*

  " Select main user data by BNAME, only active records (LOEVM = abap_false)
  SELECT SINGLE id AS id_main, bname, vorname, nachname, firma, telefonnummer AS telefon ##WARN_OK
    FROM zia_2mains
    INTO CORRESPONDING FIELDS OF @rs_data
    WHERE bname = @iv_bname
      AND loevm = @abap_false.

  " If no record found, raise an exception with error message E003 from zia_2_real
  IF sy-subrc <> 0.
    ##NEEDED    MESSAGE e003(zia_2_real) INTO DATA(lv_msg).
    zcx_ia_2failure=>raise_with_sys_msg( ).
  ENDIF.
ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2DI_ASSITANCE->GET_INT_MAIN_DATA
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_UNAME                       TYPE        ZIA_2_UNAME
* | [<-()] RS_DATA                        TYPE        TS_DISPO_USER_DATA
* | [!CX!] ZCX_IA_2FAILURE
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD get_int_main_data.
*--------------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                   *
*--------------------------------------------------------------------------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER            *
* BESCHREIBUNG / DESCRIPTION                                             *
*--------------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA          *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                               *
* Retrieves main data record for internal user by username from ZIA_2MAINS.*
* Returns initial data structure if no record found.                     *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*

  " Select main data record from ZIA_2MAINS where uname matches input
  SELECT SINGLE id AS id_main, bname, vorname, nachname, firma, telefonnummer AS telefon ##WARN_OK
    FROM zia_2mains
    INTO CORRESPONDING FIELDS OF @rs_data
    WHERE uname = @iv_uname.

  " Return immediately if no record found
  IF sy-subrc <> 0.
    RETURN.
  ENDIF.
ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Private Method ZCL_IA_2DI_ASSITANCE->GET_INT_USER_DATA
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_UNAME                       TYPE        ZIA_2_UNAME
* | [<-()] RS_DATA                        TYPE        TS_DISPO_USER_DATA
* | [!CX!] ZCX_IA_2FAILURE
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD get_int_user_data.
*--------------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                   *
*--------------------------------------------------------------------------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER            *
* BESCHREIBUNG / DESCRIPTION                                             *
*--------------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA          *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                               *
* Retrieves internal user data via utility class.                        *
* Handles exceptions and raises error if user details cannot be fetched. *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*

  TRY.
      " Call utility to get user details by username
      zcl_ia_2utilities=>get_user_details(
        EXPORTING
          iv_uname    = iv_uname
        IMPORTING
          ev_vorname  = rs_data-vorname
          ev_nachname = rs_data-nachname
          ev_tel      = rs_data-telefon
          ev_sprache  = rs_data-spras
      ).
    ##NEEDED    CATCH zcx_ia_2failure INTO DATA(lx_exc).
      " On failure, show error message E003 and raise exception
      ##NEEDED      MESSAGE e003(zia_2_real) INTO DATA(lv_dummy).
      zcx_ia_2failure=>raise_with_sys_msg( ).
  ENDTRY.

  " Set the username in output structure
  rs_data-uname = iv_uname.

  " Retrieve and set internal main ID for user
  rs_data-id_main = me->get_int_main_data( EXPORTING iv_uname = iv_uname )-id_main.

ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_IA_2DI_ASSITANCE->GET_PATH_TO_MIME
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_MIME                        TYPE        STRING
* | [<-()] RV_PATH                        TYPE        STRING
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD get_path_to_mime.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                 *
*----------------------------------------------------------------------*
*
*-----------ÄNDERUNGSDOKUMENTATION / DOCUMENTATION OF CHANGES----------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER          *
* BESCHREIBUNG / DESCRIPTION                                           *
*----------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA        *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                             *
* Constructs and returns the absolute URL or server-relative path to  *
* a MIME object within the specified Web Dynpro component.            *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*


  " Call standard utility to build MIME URL
  cl_wdr_utilities=>construct_mime_url(
    EXPORTING
      i_component_name = 'ZIA_WDC_2DISPOSITION'    " Surrounding component name
      i_mime_source    = iv_mime                    " MIME source property (filename or identifier)
    IMPORTING
      e_absolute_path  = rv_path                    " Returns absolute URL or server-relative path
  ).

ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_IA_2DI_ASSITANCE->SET_NEW_DISPO_USER
* +-------------------------------------------------------------------------------------------------+
* | [<-->] CS_DATA                        TYPE        ZIA_2_DI_DISPO_ALV_S
* | [!CX!] ZCX_IA_2FAILURE
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD set_new_dispo_user.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                 *
*----------------------------------------------------------------------*
*
*-----------ÄNDERUNGSDOKUMENTATION / DOCUMENTATION OF CHANGES----------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER          *
* BESCHREIBUNG / DESCRIPTION                                           *
*----------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA        *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                             *
* Sets new dispo user data into the passed structure, fetching user    *
* details. Raises an exception if user not found. Updates main ID if   *
* missing.                                                            *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*


  TRY.
      " Attempt to fetch dispo user data based on zueuser
      DATA(ls_data) = get_dispo_user_data( cs_data-zueuser ).
    CATCH zcx_ia_2failure.
      " Exception caught: user not found, mark flag to handle below
      DATA(lv_not_found) = abap_true.
  ENDTRY.

  " Set zueuser: use uname if available, else use bname
  cs_data-zueuser   = ( COND #( WHEN ls_data-uname IS INITIAL THEN ls_data-bname ELSE ls_data-uname ) ).

  " Update no_dispo flag based on user data availability
  cs_data-zno_dispo = COND #( WHEN ls_data-uname IS NOT INITIAL OR ls_data-bname IS NOT INITIAL THEN abap_false ELSE cs_data-zno_dispo ).

  " Update dispo structure fields with fetched user data
  cs_data-vorname       = ls_data-vorname.
  cs_data-nachname      = ls_data-nachname.
  cs_data-firma         = ls_data-firma.
  cs_data-spras         = ls_data-spras.
  cs_data-telefonnummer = ls_data-telefon.
  cs_data-id_main       = ls_data-id_main.

  " Compose full user name for display purposes
  DATA(lv_full_name) = |{ ls_data-nachname }, { ls_data-vorname }|.

  " Set zuname with logic:
  " if uname available, use full name,
  " else if bname available, append company name,
  " else if no dispo flag set, keep existing zuname
  cs_data-zuname     = COND #( WHEN ls_data-uname IS NOT INITIAL THEN lv_full_name
                               WHEN ls_data-bname IS NOT INITIAL THEN |{ lv_full_name }| & | ({ ls_data-firma })|
                               WHEN cs_data-zno_dispo = abap_true THEN  cs_data-zuname ).

  " If user found but main ID is missing, add new main record internally
  IF lv_not_found = abap_false AND ls_data-id_main IS INITIAL.
    DATA(li_ma) = zcl_ia_2evidence=>add_main( EXPORTING iv_uname = ls_data-uname ).
    IF li_ma IS BOUND.
      cs_data-id_main =  li_ma->get_data( )-id.
    ENDIF.
  ENDIF.

*  " Raise exception if user was not found
  IF lv_not_found = abap_true.
    ##NEEDED    MESSAGE e007(zia_2_real) INTO DATA(lv_msg).
    zcx_ia_2failure=>raise_with_sys_msg( ).
  ENDIF.

ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Public Method ZCL_IA_2DI_ASSITANCE=>WD_CLEAR_DISPO_ELEMNT
* +-------------------------------------------------------------------------------------------------+
* | [--->] IS_DISPO                       TYPE        ZIA_2_DI_DISPO_ALV_S
* | [--->] II_ELEMENT                     TYPE REF TO IF_WD_CONTEXT_ELEMENT
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD wd_clear_dispo_elemnt.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                 *
*----------------------------------------------------------------------*
*
*-----------ÄNDERUNGSDOKUMENTATION / DOCUMENTATION OF CHANGES----------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER          *
* BESCHREIBUNG / DESCRIPTION                                           *
*----------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA        *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                             *
* Method clears sensitive or user-related fields from the dispo element*
* and updates the UI element with cleared data.                       *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*
  " DECLARATION OF WORK AREA TO HOLD DISPO STRUCTURE
  DATA: ls_dispo TYPE zia_2_di_dispo_alv_s.

  " COPY INPUT STRUCTURE TO LOCAL WORK AREA
  ls_dispo = is_dispo.

  " CLEAR PERSONAL AND SENSITIVE FIELDS
  CLEAR: ls_dispo-vorname,
         ls_dispo-nachname,
         ls_dispo-zuname,
         ls_dispo-telefonnummer,
         ls_dispo-firma,
         ls_dispo-zueuser,
         ls_dispo-zutritt,
         ls_dispo-id_main,
         ls_dispo-spras.

  " SET THE CLEARED STRUCTURE BACK TO THE UI ELEMENT
  ii_element->set_static_attributes( static_attributes = ls_dispo ).
ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Public Method ZCL_IA_2DI_ASSITANCE=>WD_SET_DISPO_ELEMNT
* +-------------------------------------------------------------------------------------------------+
* | [--->] IS_DISPO                       TYPE        ZIA_2_DI_DISPO_ALV_S
* | [--->] II_ELEMENT                     TYPE REF TO IF_WD_CONTEXT_ELEMENT
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD wd_set_dispo_elemnt.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                 *
*----------------------------------------------------------------------*
*
*-----------ÄNDERUNGSDOKUMENTATION / DOCUMENTATION OF CHANGES----------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER          *
* BESCHREIBUNG / DESCRIPTION                                           *
*----------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA        *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                             *
* Sets the disposition element data into the UI element by assigning  *
* the passed structure to the static attributes of the UI element.    *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*


  " Set the static attributes of the UI element with the dispo data
  ii_element->set_static_attributes( static_attributes = is_dispo ).

ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Public Method ZCL_IA_2DI_ASSITANCE=>GET_ALL_ORDERS
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_AUFNR                       TYPE        AUFNR
* | [<-()] RT_ORDERS                      TYPE        TT_ORDERS
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD get_all_orders.
*--------------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                   *
*--------------------------------------------------------------------------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER            *
* BESCHREIBUNG / DESCRIPTION                                             *
*--------------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA          *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                               *
* Retrieves all orders matching the given order number and appends them *
* to the passed internal table.                                          *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*

  " Select all records from orders table where order number matches input
  SELECT *
    FROM zia_2di_orders AS auftrag
    APPENDING CORRESPONDING FIELDS OF TABLE @rt_orders ##TOO_MANY_ITAB_FIELDS
    WHERE aufnr = @iv_aufnr.
ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Public Method ZCL_IA_2DI_ASSITANCE=>GET_ALL_QUALI
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_AUFNR                       TYPE        AUFNR
* | [<-()] RT_QUALI                       TYPE        TT_T_QUALIS
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD get_all_quali.
*--------------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                   *
*--------------------------------------------------------------------------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER            *
* BESCHREIBUNG / DESCRIPTION                                             *
*--------------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA          *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                               *
* Retrieves all qualification records linked to a given order number.    *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*

  " Select all qualifications for the given order number
  SELECT * FROM zia_2di_qualis INTO TABLE @rt_quali WHERE aufnr EQ @iv_aufnr.
ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Public Method ZCL_IA_2DI_ASSITANCE=>GET_AUFTRAG
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_AUFNR                       TYPE        AUFNR
* | [<-()] RS_AUFTRAG                     TYPE        TS_AUFTRAG
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD get_auftrag.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                 *
*----------------------------------------------------------------------*
*
*-----------ÄNDERUNGSDOKUMENTATION / DOCUMENTATION OF CHANGES----------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER          *
* BESCHREIBUNG / DESCRIPTION                                           *
*----------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA        *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                             *
* Retrieves single order data from ZIA_2DI_ORDERS table based on the  *
* given order number (aufnr) and fills the result structure rs_auftrag.*
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*

  " Select single record from zia_2di_orders for the given order number
  SELECT SINGLE
         aufnr,
         tplnr,
         gstrp,
         gltrp,
         zzperi
    FROM zia_2di_orders
    INTO @rs_auftrag
    WHERE aufnr = @iv_aufnr.
ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Public Method ZCL_IA_2DI_ASSITANCE=>GET_CBT_ORDER_COUNT
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_DATE                        TYPE        DATS
* | [<-()] RV_COUNT                       TYPE        I
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD get_cbt_order_count.
*--------------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                   *
*--------------------------------------------------------------------------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER            *
* BESCHREIBUNG / DESCRIPTION                                             *
*--------------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA          *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                               *
* Counts distinct orders with perimeter 'CBT' active on the given date.  *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*

  " Select count of distinct orders where the date is within validity and perimeter is 'CBT'
  SELECT COUNT( DISTINCT aufnr )
    FROM zia_2di_orders
    INTO @rv_count
    WHERE gstrp <= @iv_date
      AND gltrp >= @iv_date
      AND zzperi = 'CBT'.
ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Public Method ZCL_IA_2DI_ASSITANCE=>GET_GBT_ORDER_COUNT
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_DATE                        TYPE        DATS
* | [<-()] RV_COUNT                       TYPE        I
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD get_gbt_order_count.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                 *
*----------------------------------------------------------------------*
*
*-----------ÄNDERUNGSDOKUMENTATION / DOCUMENTATION OF CHANGES----------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER          *
* BESCHREIBUNG / DESCRIPTION                                           *
*----------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA        *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                             *
* Counts distinct GBT orders for the given date in zia_2di_orders.    *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*

  " Count distinct orders with period 'GBT' active on the given date
  SELECT COUNT( DISTINCT aufnr )
    FROM zia_2di_orders
    INTO @rv_count
    WHERE gstrp <= @iv_date
      AND gltrp >= @iv_date
      AND zzperi = 'GBT'.
ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Public Method ZCL_IA_2DI_ASSITANCE=>GET_LOG_PO_DATA
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_DATE                        TYPE        DATS
* | [--->] IV_PERI                        TYPE        STRING
* | [<-()] RT_LOG_PO_DATA                 TYPE        TT_LOG_PO_DATA
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD get_log_po_data.
*--------------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                   *
*--------------------------------------------------------------------------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER            *
* BESCHREIBUNG / DESCRIPTION                                             *
*--------------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA          *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                               *
* Retrieves up to 100 purchase order log entries for the specified date  *
* and period, ordered by request date ascending.                        *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*



  SELECT * FROM zia_2po_data
   INTO CORRESPONDING FIELDS OF TABLE @rt_log_po_data UP TO 100 ROWS
      WHERE ti_date = @iv_date
   AND zzperi  = @iv_peri.

  SORT rt_log_po_data BY request_date DESCENDING
                         request_time DESCENDING.
ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Public Method ZCL_IA_2DI_ASSITANCE=>GET_ORDERS
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_FIRST_DATE                  TYPE        DATS
* | [--->] IV_PERI                        TYPE        STRING
* | [--->] IV_ARBST_STEXT                 TYPE        CHAR32
* | [<-()] RT_AUFTRAG                     TYPE        TT_ORDERS
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD get_orders.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                 *
*----------------------------------------------------------------------*
*
*-----------ÄNDERUNGSDOKUMENTATION / DOCUMENTATION OF CHANGES----------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER          *
* BESCHREIBUNG / DESCRIPTION                                           *
*----------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA        *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                             *
* Retrieves orders filtered by date, perimeter, and specific workplace*
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*

  " Select orders joined with workplaces matching the specified AS (workplace)
  SELECT *
    FROM zia_2di_orders AS auftrag
    INNER JOIN zia_2di_wrkplace AS arbst
      ON arbst~zdidok = auftrag~zdidok
     AND arbst~zlage = auftrag~zlage
     AND arbst~zti_as = @iv_arbst_stext
    INTO CORRESPONDING FIELDS OF TABLE @rt_auftrag ##TOO_MANY_ITAB_FIELDS
    WHERE gstrp <= @iv_first_date
      AND gltrp >= @iv_first_date
      AND auftrag~zzperi = @iv_peri.
ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Public Method ZCL_IA_2DI_ASSITANCE=>GET_QUALI
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_AUFNR                       TYPE        AUFNR
* | [<-()] RV_QUALI                       TYPE        ZIA_2_COUNT_MAINS
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD get_quali.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                 *
*----------------------------------------------------------------------*
*
*-----------ÄNDERUNGSDOKUMENTATION / DOCUMENTATION OF CHANGES----------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER          *
* BESCHREIBUNG / DESCRIPTION                                           *
*----------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA        *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                             *
* Counts distinct qualification IDs (zid_quali) for a given order     *
* number (aufnr) from the zia_2di_qualis table and returns the count. *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*

  " Select count of distinct qualifications for the given order number
  SELECT COUNT( DISTINCT zid_quali )
    FROM zia_2di_qualis
    INTO @rv_quali
    WHERE aufnr EQ @iv_aufnr.
ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Public Method ZCL_IA_2DI_ASSITANCE=>GET_RESULTS
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_MAINTORDOVRLPROCSUBPHASE    TYPE        EAM_OSTAT_SPHASE
* | [<-()] RV_STRING                      TYPE        STRING
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD get_results.
*--------------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                   *
*--------------------------------------------------------------------------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER            *
* BESCHREIBUNG / DESCRIPTION                                             *
*--------------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA          *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                               *
* Retrieves process subphase and its description for given subphase and  *
* current system language.                                                *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*

  " Select subphase and description for given maint order process subphase filtered by system language
  SELECT SINGLE  eamovrlprocsubphasedesc
    INTO @rv_string
    FROM eam_ostat_sph_t
    WHERE eamovrlprocsubphase = @iv_maintordovrlprocsubphase
      AND language = @sy-langu.
ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Public Method ZCL_IA_2DI_ASSITANCE=>GET_SPEZ_AS_AUFTRAEGE
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_FIRST_DATE                  TYPE        DATS
* | [--->] IV_PERI                        TYPE        STRING
* | [<-()] RT_SPEZ_AS_AUFTRAG             TYPE        TT_SPEZ_AS_AUFTRAG
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD get_spez_as_auftraege.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                 *
*----------------------------------------------------------------------*
*
*-----------ÄNDERUNGSDOKUMENTATION / DOCUMENTATION OF CHANGES----------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER          *
* BESCHREIBUNG / DESCRIPTION                                           *
*----------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA        *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                             *
* Retrieves work orders with counts of distinct workplaces (AS)       *
* for the specified date and perimeter.                               *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*

  " Select orders along with count of distinct workplaces associated
  SELECT auftrag~aufnr AS a,
         COUNT( DISTINCT arbst~zti_as ) AS counter
    FROM zia_2di_orders AS auftrag
    LEFT OUTER JOIN zia_2di_wrkplace AS arbst
      ON arbst~zdidok EQ auftrag~zdidok
     AND arbst~zlage  EQ auftrag~zlage
    INTO TABLE @rt_spez_as_auftrag
    WHERE gstrp <= @iv_first_date
      AND gltrp >= @iv_first_date
      AND auftrag~zzperi = @iv_peri
    GROUP BY auftrag~aufnr.
ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_IA_2DI_ASSITANCE->UPDATE_DI_ORDERS
* +-------------------------------------------------------------------------------------------------+
* | [--->] IS_AUFTRAG                     TYPE        ZIA_2_DI_ORDERS_WD_S
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD update_di_orders.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                 *
*----------------------------------------------------------------------*
*
*-----------ÄNDERUNGSDOKUMENTATION / DOCUMENTATION OF CHANGES----------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER          *
* BESCHREIBUNG / DESCRIPTION                                           *
*----------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA        *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                             *
* Updates the field ZIR_NUMMER in ZIA_2DI_ORDERS table based on the    *
* given order number                                                     *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*
  UPDATE zia_2di_orders
  SET zir_nummer = is_auftrag-zir_nummer
  WHERE aufnr EQ is_auftrag-aufnr.
ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_IA_2DI_ASSITANCE->UPDATE_DISPO
* +-------------------------------------------------------------------------------------------------+
* | [--->] IT_DISPO                       TYPE        TT_DISPO
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD update_dispo.
*--------------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                   *
*--------------------------------------------------------------------------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER            *
* BESCHREIBUNG / DESCRIPTION                                             *
*--------------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA          *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                               *
* Updates the dispo records in the database from the provided internal   *
* table and commits the changes immediately.                            *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*

  " Update dispo entries from internal table it_dispo
  UPDATE zia_2di_dispo
    FROM TABLE @it_dispo.

  " Commit changes and wait for completion
  COMMIT WORK AND WAIT.
ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_IA_2DI_ASSITANCE->GET_DISPO_DATA
* +-------------------------------------------------------------------------------------------------+
* | [--->] IS_AUFTRAEGE                   TYPE        TS_PO_WDS
* | [<-()] RT_DISPO                       TYPE        TT_DISPO_QUALI_DATA
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD get_dispo_data.
*--------------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                   *
*--------------------------------------------------------------------------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER            *
* BESCHREIBUNG / DESCRIPTION                                             *
*--------------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA          *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                               *
* Retrieves dispo data joined with quali data for a given order number.  *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*

  " Select dispo fields along with quali fields for the provided order number
  SELECT
     d~zid_dispo,
     d~ztag,
     d~zid_quali,
     d~zueuser,
     d~id_extern,
     d~is_al,
     d~is_sc,
     d~zno_dispo,
     d~has_changed,
     d~vorname,
     d~nachname,
     d~firma,
     d~telefonnummer,
     d~gsmr,
     d~spras,
     q~zid_quali,
     q~aufnr,
     q~zobjid,
     q~zobjty
    FROM zia_2di_dispo AS d
    INNER JOIN zia_2di_qualis AS q
      ON q~zid_quali = d~zid_quali
     AND q~aufnr = @is_auftraege-aufnr
    INTO TABLE @rt_dispo.
ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_IA_2DI_ASSITANCE->GET_SUBPHASE
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_AUFNR                       TYPE        AUFNR
* | [<-()] RV_SUBPHASE                    TYPE        STRING
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_subphase.
*--------------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                   *
*--------------------------------------------------------------------------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER            *
* BESCHREIBUNG / DESCRIPTION                                             *
*--------------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA          *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                               *
* Get Maintaince order sub phase                                        *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*
    SELECT SINGLE maintordovrlprocsubphase
     FROM afih
     INTO  @rv_subphase
     WHERE aufnr = @iv_aufnr.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Public Method ZCL_IA_2DI_ASSITANCE=>SET_READY_FOR_EXECUTION
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_DATUM                       TYPE        DATS
* | [--->] IV_AUFNR                       TYPE        AUFNR
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD set_ready_for_execution.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                 *
*----------------------------------------------------------------------*
*
*-----------ÄNDERUNGSDOKUMENTATION / DOCUMENTATION OF CHANGES----------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER          *
* BESCHREIBUNG / DESCRIPTION                                           *
*----------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA        *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                             *
* Method to set the process phase and subphase for maintenance order  *
* to "Ready for Execution" status by updating AFIH and ZIA_2DI_ORDERS. *
*----------------------------------------------------------------------*
* >001<   7.50       23.12.2025        TCS / SIVASURYA KUCHERLA        *
*         Replacing direct update with FM CO_VB_KO99_ORDER_UPDATE      *
*----------------------------------------------------------------------*
* >001<   7.50       08.06.2025        TCS / ROSHAN WADHWANI     *
*         Adding Iphas as 2                                                           *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                          *
*----------------------------------------------------------------------*

  "----------------------------------------------------------
  " Block "Ready for Execution" when disposition = YELLOW or RED
  "----------------------------------------------------------
  IF iv_aufnr IS NOT INITIAL.
    DATA: lv_maintordovrlprocphase    TYPE  eam_ostat_phase VALUE '07',
          lv_maintordovrlprocsubphase TYPE eam_ostat_sphase VALUE '0065',
          lv_iphas                    TYPE afih-iphas VALUE '2'.
    ##NEEDED    DATA: ls_order_update TYPE ko99_pm_order_update,
              lt_order_update TYPE TABLE OF ko99_pm_order_update.

* Fill global internal Table PM_ORDER_DATA_TAB
    lt_order_update = VALUE #( ( aufnr = iv_aufnr
                                 iphas = lv_iphas
                                 maintordovrlprocphase    = lv_maintordovrlprocphase
                                 maintordovrlprocsubphase = lv_maintordovrlprocsubphase ) ).
    " Update AFIH table
    CALL FUNCTION 'CO_VB_KO99_ORDER_UPDATE' IN UPDATE TASK
      TABLES
        ko99_pm_order_tab = lt_order_update.
    "--------------------------------------------------------------------"
    " Update process subphase in ZIA_2DI_ORDERS (custom table)
    "--------------------------------------------------------------------"
    UPDATE zia_2di_orders
       SET maintordovrlprocsubphase = @lv_maintordovrlprocsubphase
     WHERE aufnr = @iv_aufnr.

    COMMIT WORK.
  ENDIF.

ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Public Method ZCL_IA_2DI_ASSITANCE=>UPDATE_COMPONENT
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_AUFNR                       TYPE        AUFNR
* | [--->] IV_ZZPERI                      TYPE        ZIA_2_PERIMETERS
* | [--->] IV_ZDIDOK                      TYPE        ZIA_2_DUTY_DOC
* | [--->] IV_ZLAGE                       TYPE        ZIA_2_LOCATION
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD update_component.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                 *
*----------------------------------------------------------------------*
*
*-----------ÄNDERUNGSDOKUMENTATION / DOCUMENTATION OF CHANGES----------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER          *
* BESCHREIBUNG / DESCRIPTION                                           *
*----------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA        *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                             *
*----------------------------------------------------------------------*
* >001<   7.50       06.03.2026        TCS / Roshan Wadhwani           *
*         Updating components of order                                 *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                          *
*----------------------------------------------------------------------*
  DATA : lt_components TYPE STANDARD TABLE OF bapi_alm_order_component_e,
         ls_component  TYPE bapi_alm_order_component,
         lt_component  TYPE STANDARD TABLE OF bapi_alm_order_component,
         lt_return0    TYPE STANDARD TABLE OF bapiret2.

  CONSTANTS lc_obj_typ_comp TYPE obj_typ    VALUE 'COMPONENT'.
  CONSTANTS lc_method_chng  TYPE swo_method VALUE 'CHANGE'.
  CONSTANTS lc_method_save  TYPE swo_method VALUE 'SAVE'.


  DATA(lt_methods)  = VALUE bapi_alm_order_method_t( ).
  DATA(lt_return)   = VALUE bapiret2_t( ).
  DATA(lt_comp_upd) = VALUE bapi_alm_order_component_ut( ).
  DATA(lv_index)    = VALUE int4( ).


  ##WARN_OK  SELECT SINGLE zid_arbst
      FROM zia_2di_wrkplace
      INTO @DATA(lv_zid_arbst)
     WHERE zzperi = @iv_zzperi
       AND zdidok = @iv_zdidok
       AND zlage = @iv_zlage.

  IF sy-subrc = 0.

    CALL FUNCTION 'BAPI_ALM_ORDER_GET_DETAIL'
      EXPORTING
        number        = iv_aufnr
      TABLES
        et_components = lt_components
        return        = lt_return0.

    LOOP AT lt_components INTO DATA(ls_components).      "#EC CI_NESTED

      lv_index = lv_index + 1.

      ls_components-recipient_location_code = lv_zid_arbst.
      ##ENH_OK
      MOVE-CORRESPONDING ls_components TO ls_component.
      APPEND ls_component TO lt_component.
      CLEAR ls_component.

      CLEAR : ls_components.


      APPEND VALUE #( recipient_location_code = abap_true ) TO lt_comp_upd.

      APPEND VALUE #( ) TO lt_methods ASSIGNING FIELD-SYMBOL(<ls_methods>).
      <ls_methods>-refnumber     = lv_index.
      <ls_methods>-objecttype    = lc_obj_typ_comp.
      <ls_methods>-method        = lc_method_chng.
      <ls_methods>-objectkey(12) = iv_aufnr.

      APPEND VALUE #( refnumber = lv_index method = lc_method_save ) TO lt_methods.

    ENDLOOP.

    CALL FUNCTION 'BAPI_ALM_ORDER_MAINTAIN'
      TABLES
        it_methods      = lt_methods
        it_component    = lt_component
        it_component_up = lt_comp_upd
        return          = lt_return.
    IF NOT line_exists( lt_return[ type = 'E' ] ) AND
       NOT line_exists( lt_return[ type = 'A' ] ) AND
       NOT line_exists( lt_return[ type = 'X' ] ).
      CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
        EXPORTING
          wait = abap_true.
    ELSE.
      CALL FUNCTION 'BAPI_TRANSACTION_ROLLBACK'.
      ##ENH_OK
    ENDIF.


  ENDIF.


ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Static Public Method ZCL_IA_2DI_ASSITANCE=>UPDATE_STATUS_OF_ORDER
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_OBJNR                       TYPE        J_OBJNR
* | [--->] IV_STATUS_NUMBER               TYPE        JEST-STAT
* | [--->] IV_INACTIVE                    TYPE        CHAR1
* +--------------------------------------------------------------------------------------</SIGNATURE>
METHOD update_status_of_order.
*--------------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA                                   *
*--------------------------------------------------------------------------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER            *
* BESCHREIBUNG / DESCRIPTION          :UPDATE_STATUS_OF_ORDER                                   *
*--------------------------------------------------------------------------*
* >000<   7.50       14.07.2026        TCS / ROSHAN WADHWANI       *
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM                               *
* Retrieves internal user data via utility class.                        *
* Handles exceptions and raises error if user details cannot be fetched. *
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)     *
*         ...                                                           *
*----------------------------------------------------------------------*
  IF iv_status_number(1) = 'I'."For Internal status

    DATA : lt_status TYPE tt_jstat,
           ls_status TYPE jstat.

    DATA(lo_cut) = cl_itob_ustat_functions=>get_instance_class( ).
*##NEEDED           lv_client TYPE mandt.

    IF iv_status_number = 'I0117'.

      SELECT SINGLE orderinternalid
        FROM i_logisticsorderbasic
        INTO @DATA(lv_aufpl)
       WHERE orderid = @iv_objnr+2(20).

      IF sy-subrc = 0.
        SELECT objectinternalid
          INTO TABLE @DATA(lt_objnr)
          FROM i_orderoperationbasic
         WHERE orderinternalid = @lv_aufpl.

        IF sy-subrc = 0.
          ##NEEDED          LOOP AT lt_objnr INTO DATA(ls_objnr).
            CLEAR lt_status.

            ls_status-stat = iv_status_number.
            APPEND ls_status TO lt_status.
            CLEAR ls_status.

            lo_cut->if_itob_ustat_functions~status_change_intern(
          EXPORTING
            iv_client = sy-mandt
            iv_objnr  = iv_objnr
          CHANGING
            ct_status = lt_status ).


          ENDLOOP.



        ENDIF.
      ENDIF.
    ELSE.

      ls_status-stat = iv_status_number.
      ls_status-inact = iv_inactive.
      APPEND ls_status TO lt_status.
      CLEAR ls_status.

      lo_cut->if_itob_ustat_functions~status_change_intern(
    EXPORTING
      iv_client = sy-mandt
      iv_objnr  = iv_objnr
    CHANGING
      ct_status = lt_status ).


*      *&---Set order status to ready for scheduling
      ##NEEDED
      DATA lv_aufnr TYPE aufnr.
      WRITE iv_objnr+2(20) TO lv_aufnr.

      ##NEEDED      cl_eams_bo_order=>s_get_instance( )->if_eams_bo_order~reset_ready_for_scheduling(
              EXPORTING
                it_ord_id       = VALUE #( ( eams_aufnr = lv_aufnr ) )
              IMPORTING
                et_message      = DATA(lt_message)
                et_index_failed = DATA(lt_index_failed) ).



**&----Commit work on success or roll BACK the changes
      IF line_exists( lt_message[ msgty = 'E' ] ) OR line_exists( lt_message[ msgty = 'A' ] ).
        CALL FUNCTION 'BAPI_TRANSACTION_ROLLBACK'.

      ELSE.
        CALL FUNCTION 'BAPI_TRANSACTION_COMMIT'
          EXPORTING
            wait = abap_true.

      ENDIF.


    ENDIF.

  ENDIF.


  IF iv_status_number(1) = 'E'. "For External status


    ##UNHANDLED_FUNC_EXCEPTION_OK CALL FUNCTION 'STATUS_CHANGE_EXTERN' "#EC CI_SUBRC
      EXPORTING
        objnr       = iv_objnr
        user_status = iv_status_number
        set_inact   = iv_inactive.


  ENDIF.

ENDMETHOD.
ENDCLASS.