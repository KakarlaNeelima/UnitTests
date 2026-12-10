class CL_V_DISPO_VIS_Ctr implementation.
 
*=======================
method 
Constructor. "#EC NEEDED
*=======================
" Do NOT modify the Constructor, any changes will not be saved !
 
  Me->Wd_This =    Wd_This.
  Me->Wd_Context = Wd_Context.
  Me->Wd_Comp_Controller = Wd_This->get_ComponentController_Ctr( ).
  Me->Wd_Assist =    Wd_Assist.
endmethod.
 
* +-------------------------------------------------------------------+
* |  general methods                                                  |
* +-------------------------------------------------------------------+

method WDDOAFTERACTION . "#EC NEEDED
endmethod.

method WDDOBEFOREACTION . "#EC NEEDED
*  data lo_api_controller type ref to if_wd_view_controller.
*  data lo_action         type ref to if_wd_action.

*  lo_api_controller = wd_this->wd_get_api( ).
*  lo_action = lo_api_controller->get_current_action( ).

*  if lo_action is bound.
*    case lo_action->name.
*      when '...'.

*    endcase.
*  endif.
endmethod.

method WDDOEXIT . "#EC NEEDED
endmethod.

method WDDOINIT .
  DATA: ls_auftrag TYPE wd_this->element_t_auftraege.
  wd_context->get_child_node( name = wd_this->wdctx_t_auftraege )->get_lead_selection( )->get_static_attributes( IMPORTING static_attributes = ls_auftrag ).

  "*******************
  "* Sichern
  "***************
  wd_this->wd_get_api( )->get_embedding_window( )->subscribe_to_button_event(
    EXPORTING
      button            = if_wd_window=>co_button_yes
      button_text       = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/SAVE_EN' )
      action_name       = wd_this->get_ok_act( )->name
      action_view       = wd_this->wd_get_api( )
      is_default_button = abap_true
  ).

  "Sichern nur aktiv im Änderungsmodus
  IF ls_auftrag-enabled EQ abap_false.
    wd_this->wd_get_api( )->get_embedding_window( )->set_button_enabled( EXPORTING button     = if_wd_window=>co_button_yes
                                                                                   is_enabled = abap_false ).
  ENDIF.


  "*******************
  "* Abbrechen
  "***************
  wd_this->wd_get_api( )->get_embedding_window( )->subscribe_to_button_event(
    EXPORTING
      button            = if_wd_window=>co_button_no
      button_text       = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/CANCEL_EN' )
      action_name       = wd_this->get_cancel_act( )->name
      action_view       = wd_this->wd_get_api( )
  ).

  wd_this->wd_get_api( )->get_embedding_window( )->set_window_maximize( is_maximized = abap_true ).

  wd_comp_controller->render_ti_quali_alv( ).
  wd_comp_controller->render_ti_dispo_alv( ).

endmethod.

method WDDOMODIFYVIEW . "#EC NEEDED
endmethod.

method WDDOONCONTEXTMENU . "#EC NEEDED
endmethod.

METHOD cell_gsmr .
  CASE iv_cmp_usage_name.
    WHEN: 'ALV_TI_QUALI'.
      DATA ls_dispo_quali TYPE wd_this->element_t_dispo_quali.

      wd_context->get_child_node( name = wd_this->wdctx_t_dispo_quali )->get_element( index = iv_index )->get_static_attributes( IMPORTING static_attributes = ls_dispo_quali ).
      wd_context->get_child_node( name = wd_this->wdctx_t_dispo_quali )->set_lead_selection_index( index = iv_index ).

      ##NEEDED     DATA(lv_gsmr_disponiert) = wd_comp_controller->set_gsmr( is_dispo = ls_dispo_quali
                                                                    iv_cmp_usage_name = iv_cmp_usage_name ).
    WHEN: 'ALV_TI_DISPO'.
      DATA ls_dispo_mains TYPE wd_this->element_t_dispo_mains.

      wd_context->get_child_node( name = wd_this->wdctx_t_dispo_mains )->get_element( index = iv_index )->get_static_attributes( IMPORTING static_attributes = ls_dispo_mains ).
      wd_context->get_child_node( name = wd_this->wdctx_t_dispo_mains )->set_lead_selection_index( index = iv_index ).

      lv_gsmr_disponiert = wd_comp_controller->set_gsmr( is_dispo = ls_dispo_mains
                                                         iv_cmp_usage_name = iv_cmp_usage_name ).
  ENDCASE.
ENDMETHOD.

METHOD cell_ueuser .
  DATA lo_element TYPE REF TO if_wd_context_element.
  DATA lv_invalid_user TYPE zia_2_di_dispo_alv_s-zueuser.
  CASE iv_cmp_usage_name.
    WHEN: 'ALV_TI_QUALI'.
      DATA ls_dispo_quali TYPE wd_this->element_t_dispo_quali.
      lo_element =  wd_context->get_child_node( name = wd_this->wdctx_t_dispo_quali )->get_element( index = iv_index ).
      lo_element->get_static_attributes( IMPORTING static_attributes = ls_dispo_quali ).
      wd_context->get_child_node( name = wd_this->wdctx_t_dispo_quali )->set_lead_selection_index( index = iv_index ).

      DATA(lv_ueuser_disponiert) = wd_comp_controller->set_name_for_ueuser( is_dispo = ls_dispo_quali
                                                                            iv_cmp_usage_name = iv_cmp_usage_name ).
      lv_invalid_user = ls_dispo_quali-zueuser.
    WHEN: 'ALV_TI_DISPO'.
      DATA ls_dispo_mains TYPE wd_this->element_t_dispo_mains.

      lo_element = wd_context->get_child_node( name = wd_this->wdctx_t_dispo_mains )->get_element( index = iv_index ).
      lo_element->get_static_attributes( IMPORTING static_attributes = ls_dispo_mains ).

      wd_context->get_child_node( name = wd_this->wdctx_t_dispo_mains )->set_lead_selection_index( index = iv_index ).

      lv_ueuser_disponiert = wd_comp_controller->set_name_for_ueuser( is_dispo = ls_dispo_mains
                                                                      iv_cmp_usage_name = iv_cmp_usage_name ).
      lv_invalid_user = ls_dispo_mains-zueuser.
  ENDCASE.
  IF lv_ueuser_disponiert EQ abap_false.
    MESSAGE e390(zia_2_real) WITH lv_invalid_user INTO DATA(lv_message).
    wd_this->wd_get_api( )->get_message_manager( )->report_attribute_error_message( EXPORTING message_text      = lv_message
                                                                                                    element           = lo_element
                                                                                                    attribute_name    = 'ZUEUSER'
                                                                                                    cancel_navigation = abap_true  ).
    "Hinweisfester anzeigen
*    wd_this->show_pop_ueuser( ).
  ENDIF.
ENDMETHOD.

METHOD clear_dispo_at_index .
  CASE iv_cmp_usage_name.
    WHEN: 'ALV_TI_QUALI'.
      DATA ls_dispo_quali TYPE wd_this->element_t_dispo_quali.
      wd_context->get_child_node( name = wd_this->wdctx_t_dispo_quali )->get_element( index = iv_index )->get_static_attributes( IMPORTING static_attributes = ls_dispo_quali ).
      wd_assist->wd_clear_dispo_elemnt( EXPORTING is_dispo   = ls_dispo_quali
                                                  ii_element = wd_context->get_child_node( name = wd_this->wdctx_t_dispo_quali )->get_element( index = iv_index ) ).
    WHEN: 'ALV_TI_DISPO'.
      DATA ls_dispo_mains TYPE wd_this->element_t_dispo_mains.
      wd_context->get_child_node( name = wd_this->wdctx_t_dispo_mains )->get_element( index = iv_index )->get_static_attributes( IMPORTING static_attributes = ls_dispo_mains ).
      wd_assist->wd_clear_dispo_elemnt( EXPORTING is_dispo   = ls_dispo_mains
                                                  ii_element = wd_context->get_child_node( name = wd_this->wdctx_t_dispo_mains )->get_element( index = iv_index ) ).
  ENDCASE.

ENDMETHOD.

method SHOW_POP_UEUSER .

   DATA: lo_popup TYPE REF TO if_wd_window,
        lt_text  TYPE string_table.

  APPEND INITIAL LINE TO lt_text ASSIGNING FIELD-SYMBOL(<lv_text>).
  <lv_text> = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/U_USER_NOTFOUND' ).
  APPEND INITIAL LINE TO lt_text ASSIGNING <lv_text>.
  <lv_text> = '  '.

  "Popup erstellen
  lo_popup = wd_comp_controller->wd_get_api( )->get_window_manager( )->create_popup_to_confirm( text         = lt_text
                                                                                                message_type = if_wd_window=>co_msg_type_warning
                                                                                                button_kind  = if_wd_window=>co_buttons_ok
                                                                                                close_button = abap_false
                                                                                                window_title = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIO_3/ACHTUNG' ) ).

  "Anpassung der Grösse vom Popup
  lo_popup->set_window_size( EXPORTING width       = '320'
                                       height      = '60'
                                       size_is_fix = abap_false ).

endmethod.

* +-------------------------------------------------------------------+
* |  event handlers                                                   |
* +-------------------------------------------------------------------+

method ONACTIONCANCEL .
  wd_this->wd_get_api( )->get_embedding_window( )->close( ).
endmethod.

METHOD onactioncopy_template .
  DATA: lt_t_dispo_quali TYPE wd_this->elements_t_dispo_quali,
        lt_t_dispo_mains TYPE wd_this->elements_t_dispo_mains,
        ls_s_eckdaten    TYPE wd_this->element_s_eckdaten,
        ls_date_nav      TYPE wd_this->element_date_navigator.

  wd_context->get_child_node( name = wd_this->wdctx_t_dispo_quali )->get_static_attributes_table( IMPORTING table = lt_t_dispo_quali ).
  wd_context->get_child_node( name = wd_this->wdctx_t_dispo_mains )->get_static_attributes_table( IMPORTING table = lt_t_dispo_mains ).
  wd_context->get_child_node( name = wd_this->wdctx_s_eckdaten )->get_static_attributes( IMPORTING static_attributes = ls_s_eckdaten ).
  wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_static_attributes( IMPORTING static_attributes = ls_date_nav ).

  LOOP AT lt_t_dispo_mains ASSIGNING FIELD-SYMBOL(<ls_t_dispo_mains>).

    "TEMPLATE NUR IM ZEITRAUM ÜBERNEHMEN
    CHECK <ls_t_dispo_mains>-datum >= ls_s_eckdaten-begda AND
          <ls_t_dispo_mains>-datum <= ls_s_eckdaten-endda AND
          <ls_t_dispo_mains>-enabled EQ abap_true.

    READ TABLE lt_t_dispo_quali WITH KEY id_quali = <ls_t_dispo_mains>-id_quali ASSIGNING FIELD-SYMBOL(<ls_t_dispo_quali>).

    <ls_t_dispo_mains>-zsc = <ls_t_dispo_quali>-zsc.
    <ls_t_dispo_mains>-zal = <ls_t_dispo_quali>-zal.

    <ls_t_dispo_mains>-id_main = <ls_t_dispo_quali>-id_main.
    <ls_t_dispo_mains>-zueuser = <ls_t_dispo_quali>-zueuser.
    <ls_t_dispo_mains>-firma = <ls_t_dispo_quali>-firma.
    <ls_t_dispo_mains>-vorname = <ls_t_dispo_quali>-vorname.
    <ls_t_dispo_mains>-nachname = <ls_t_dispo_quali>-nachname.
    <ls_t_dispo_mains>-telefonnummer = <ls_t_dispo_quali>-telefonnummer.
    <ls_t_dispo_mains>-spras = <ls_t_dispo_quali>-spras.

    <ls_t_dispo_mains>-zuname = <ls_t_dispo_quali>-zuname.

    <ls_t_dispo_mains>-zno_dispo = <ls_t_dispo_quali>-zno_dispo.
    <ls_t_dispo_mains>-gsmr = <ls_t_dispo_quali>-gsmr.


    "NEUES LOGOBJEKT ERSTELLEN, ODER DAS LOG INITIALISIEREN
    IF <ls_t_dispo_mains>-lo_nachweis_log IS INITIAL.
      <ls_t_dispo_mains>-lo_nachweis_log = NEW ZCL_IA_2certificates_LOG( ).
    ELSE.
      <ls_t_dispo_mains>-lo_nachweis_log->clear( ).
    ENDIF.

    "ZUTRITT
    wd_comp_controller->mo_nachweise->set_perimeter( iv_perimeter = CONV zia_2_perimeters( ls_date_nav-perimeter ) ).
    IF zcl_ia_2di_dispo=>has_zutritt( EXPORTING io_nachweise = wd_comp_controller->mo_nachweise
                                                 iv_id_dispo  = <ls_t_dispo_mains>-id_dispo
                                                 iv_id_main = <ls_t_dispo_mains>-id_main
*                                                 IV_UNAME = CONV ZIO_UNAME( <LS_T_DISPO_MAINS>-ZUEUSER )
                                      CHANGING  co_nachweis_log = <ls_t_dispo_mains>-lo_nachweis_log ).
      "CONTEXT DATEN
      <ls_t_dispo_mains>-img_source_zutritt = wd_assist->get_path_to_mime( iv_mime = '~Icon/Approve' ).
    ELSE.

      "CONTEXT DATEN
      <ls_t_dispo_mains>-img_source_zutritt = wd_assist->get_path_to_mime( iv_mime = '~Icon/Reject' ).
    ENDIF.

  ENDLOOP.

  wd_context->get_child_node( name = wd_this->wdctx_t_dispo_mains )->bind_table( EXPORTING new_items = lt_t_dispo_mains ).



ENDMETHOD.

METHOD onactionok .

  DATA: lt_t_dispo_mains TYPE wd_this->elements_t_dispo_mains,
        lt_ti_dispo      TYPE STANDARD TABLE OF zia_2di_dispo,
        lv_has_error     TYPE boolean.

  wd_context->get_child_node( name = wd_this->wdctx_t_dispo_mains )->get_static_attributes_table( IMPORTING table = lt_t_dispo_mains ).

  LOOP AT lt_t_dispo_mains ASSIGNING FIELD-SYMBOL(<ls_dispo_mains>).

    "*******************
    "* Validierung von U/UE-User
    "***************
    DATA(lv_index) = syst-tabix.
    IF <ls_dispo_mains>-zueuser IS NOT INITIAL OR
       ( <ls_dispo_mains>-zueuser IS INITIAL AND
         <ls_dispo_mains>-zno_dispo IS INITIAL AND
         <ls_dispo_mains>-id_main IS INITIAL ).

      wd_context->get_child_node( name = wd_this->wdctx_t_dispo_mains )->set_lead_selection_index( index = lv_index ).

      DATA(lv_ueuser_disponiert) = wd_comp_controller->set_name_for_ueuser( is_dispo = <ls_dispo_mains>
                                                                            iv_cmp_usage_name = 'ALV_TI_DISPO' ).

      IF lv_ueuser_disponiert EQ abap_false.
        MESSAGE e390(zia_2_real) WITH <ls_dispo_mains>-zueuser INTO DATA(lv_message).
        wd_this->wd_get_api( )->get_message_manager( )->report_attribute_error_message( EXPORTING message_text      = lv_message
                                                                                                  element           = wd_context->get_child_node( name = wd_this->wdctx_t_dispo_mains )->get_element( index = lv_index )
                                                                                                  attribute_name    = 'ZUEUSER'
                                                                                                  cancel_navigation = abap_true  ).
        lv_has_error = abap_true.
        CONTINUE.
      ELSE.
        wd_context->get_child_node( name = wd_this->wdctx_t_dispo_mains )->get_lead_selection( )->get_static_attributes( IMPORTING static_attributes = <ls_dispo_mains> ).
      ENDIF.
    ENDIF.

    APPEND INITIAL LINE TO lt_ti_dispo ASSIGNING FIELD-SYMBOL(<ls_ti_dispo>).

    <ls_ti_dispo>-zid_dispo = <ls_dispo_mains>-id_dispo.
    <ls_ti_dispo>-ztag = <ls_dispo_mains>-datum.
    <ls_ti_dispo>-zid_quali = <ls_dispo_mains>-id_quali.
*    <ls_ti_dispo>-uname = <ls_dispo_mains>-zuname.  "Wird dynamisch generiert.
    <ls_ti_dispo>-id_extern = <ls_dispo_mains>-id_main.
    <ls_ti_dispo>-zueuser = <ls_dispo_mains>-zueuser.
    <ls_ti_dispo>-is_al = <ls_dispo_mains>-zal.
    <ls_ti_dispo>-is_sc = <ls_dispo_mains>-zsc.
    <ls_ti_dispo>-vorname = <ls_dispo_mains>-vorname.
    <ls_ti_dispo>-nachname = <ls_dispo_mains>-nachname.
    <ls_ti_dispo>-firma = <ls_dispo_mains>-firma.
    <ls_ti_dispo>-telefonnummer = <ls_dispo_mains>-telefonnummer.
    <ls_ti_dispo>-spras = <ls_dispo_mains>-spras.
    <ls_ti_dispo>-zno_dispo = <ls_dispo_mains>-zno_dispo.
    <ls_ti_dispo>-gsmr = <ls_dispo_mains>-gsmr.

  ENDLOOP.
  IF lv_has_error IS NOT INITIAL.
    RETURN.
  ENDIF.

  wd_assist->update_dispo( it_dispo = lt_ti_dispo ).

  WAIT UP TO 1 SECONDS.

  wd_this->wd_get_api( )->get_embedding_window( )->close( ).


  " Check disposition status for selected order/date
  DATA(lv_status) = zcl_ia_2di_order=>get_dispo_status(
                      iv_aufnr = wd_comp_controller->gv_aufnr
                      iv_datum = wd_comp_controller->gv_selected_date ).

  " If YELLOW → mark that main view should show a warning
  IF lv_status = abap_undefined.
    wd_comp_controller->set_ws_warn( iv_pending = abap_true ).
  ELSE.
    wd_comp_controller->clear_ws_warn( ).
  ENDIF.


  wd_comp_controller->invalidate( io_event = wdevent ).

ENDMETHOD.

method ON_CELL_ACTION_DISPO .
   "Enter in der Zelle U/UE-User
  IF r_param->column EQ 'ZUEUSER'.
    cell_ueuser( iv_index = r_param->index
                 iv_cmp_usage_name = r_param->if_salv_wd_table_event~cmp_usage_name ).
  ENDIF.

  "Enter in der Zelle U/UE-User
  IF r_param->column EQ 'GSMR'.
    cell_gsmr( iv_index = r_param->index
               iv_cmp_usage_name = r_param->if_salv_wd_table_event~cmp_usage_name ).
  ENDIF.

  "CheckBox ZNO_DISPO
  IF r_param->column EQ 'ZNO_DISPO'.

    ASSIGN r_param->value->* TO FIELD-SYMBOL(<lv_check_box>).

    IF <lv_check_box> EQ 'X'.
      clear_dispo_at_index( iv_index = r_param->index
                            iv_cmp_usage_name = r_param->if_salv_wd_table_event~cmp_usage_name  ).
    ENDIF.

  ENDIF.

  "CheckBox ZNO_DISPO
  IF r_param->column EQ 'ZUTRITT'.

    wd_context->get_child_node( name = wd_this->wdctx_t_dispo_mains )->set_lead_selection_index( index = r_param->index ).
    wd_comp_controller->invalidate( io_event = wdevent ).


  ENDIF.
endmethod.

method ON_CELL_ACTION_QUALI .
  "Enter in der Zelle U/UE-User
  IF r_param->column EQ 'ZUEUSER'.
    cell_ueuser( iv_index = r_param->index
                 iv_cmp_usage_name = r_param->if_salv_wd_table_event~cmp_usage_name ).

  ENDIF.

  "CheckBox ZNO_DISPO
  IF r_param->column EQ 'ZNO_DISPO'.

    ASSIGN r_param->value->* TO FIELD-SYMBOL(<lv_check_box>).

    IF <lv_check_box> EQ 'X'.
      clear_dispo_at_index( iv_index = r_param->index
                            iv_cmp_usage_name = r_param->if_salv_wd_table_event~cmp_usage_name  ).
    ENDIF.

  ENDIF.

endmethod.

* +-------------------------------------------------------------------+
* |  supply methods                                                   |
* +-------------------------------------------------------------------+

method SUPPLY_ECKDATEN .
  DATA: ls_eckdaten       TYPE wd_this->element_s_eckdaten,
        ls_date_navigator TYPE wd_this->element_date_navigator,
        ls_date_nav       TYPE wd_this->element_date_navigator_gbt,
        ls_auftrag        TYPE wd_this->element_t_auftraege.

  wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_element( )->get_static_attributes( IMPORTING static_attributes = ls_date_navigator ).
  wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_child_node( name = ls_date_navigator-last_klicked_calender )->get_element( )->get_static_attributes( IMPORTING static_attributes = ls_date_nav ).
  wd_context->get_child_node( name = wd_this->wdctx_t_auftraege )->get_lead_selection( )->get_static_attributes( IMPORTING static_attributes = ls_auftrag ).

  ls_eckdaten-gstrp = ls_auftrag-gstrp.
  ls_eckdaten-begda = ls_auftrag-gstrp.
  ls_eckdaten-gltrp = ls_auftrag-gltrp.
  ls_eckdaten-endda = ls_auftrag-gltrp.
  ls_eckdaten-firstselecteddate = ls_date_nav-firstselecteddate.

  node->bind_structure( new_item             = ls_eckdaten
                        set_initial_elements = abap_true ).
endmethod.

endclass.
 