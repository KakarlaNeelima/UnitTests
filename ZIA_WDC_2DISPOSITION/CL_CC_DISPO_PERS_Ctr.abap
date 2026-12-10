class CL_CC_DISPO_PERS_Ctr implementation.
 
*=======================
method 
Constructor. "#EC NEEDED
*=======================
" Do NOT modify the Constructor, any changes will not be saved !
 
  Me->Wd_This =    Wd_This.
  Me->Wd_Context = Wd_Context.
  Me->Wd_Comp_Controller = Wd_This->get_ComponentController_Ctr( ).
endmethod.
 
* +-------------------------------------------------------------------+
* |  general methods                                                  |
* +-------------------------------------------------------------------+

method WDDOEXIT . "#EC NEEDED
endmethod.

METHOD wddoinit.

  wd_this->go_msg_manager       = zcl_ia_2message_manager=>get_instance( ).
  wd_this->go_nachweise         = NEW zcl_ia_2evidence( ).
  wd_this->go_assist            = NEW zcl_ia_2assist_cc_dispo_pers( ).
  wd_this->go_schicht           = wd_comp_controller->go_schicht.
*
  IF wd_this->wd_cpuse_evidence_log( )->has_active_component( ) = abap_false.
    wd_this->wd_cpuse_evidence_log( )->create_component( ).
    wd_this->gi_nachweise_log_ctr = wd_this->wd_cpifc_evidence_log( ).
  ENDIF.

  wd_this->go_assist->set_controller_data( io_schicht = wd_this->go_schicht io_nachweise = wd_this->go_nachweise ).
  wd_context->get_child_node( name = wd_this->wdctx_pers_dispo_alv )->invalidate( ).

ENDMETHOD.

METHOD check_schicht_filter_gen .
  DATA(ls_filter)         = VALUE wd_this->element_prior_selection( ).
  ##NEEDED DATA(lt_schichten_data) = VALUE wd_this->elements_schichten_data( ).


  IF io_schicht IS NOT BOUND.
    RETURN.
  ENDIF.

  wd_context->get_child_node( name = wd_this->wdctx_prior_selection )->get_static_attributes( IMPORTING static_attributes = ls_filter ).

  DATA(lt_sp_schicht) = io_schicht->get_sp_schicht( ).

  IF ls_filter-ri = abap_true.
    IF line_exists( lt_sp_schicht[ zintervallart = zif_ia_2_constant=>mc_intervallart-ri ] ).
      rv_data = abap_true.
      RETURN.
    ENDIF.
  ENDIF.

  IF ls_filter-ji = abap_true.
    IF line_exists( lt_sp_schicht[ zintervallart = zif_ia_2_constant=>mc_intervallart-ji ] ).
      rv_data = abap_true.
      RETURN.
    ENDIF.
  ENDIF.

  IF ls_filter-li = abap_true.
    IF line_exists( lt_sp_schicht[ zintervallart = zif_ia_2_constant=>mc_intervallart-li ] ).
      rv_data = abap_true.
      RETURN.
    ENDIF.
  ENDIF.

  IF ls_filter-ts = abap_true.
    IF line_exists( lt_sp_schicht[ zintervallart = zif_ia_2_constant=>mc_intervallart-ts ] ).
      rv_data = abap_true.
      RETURN.
    ENDIF.
  ENDIF.

ENDMETHOD.

METHOD config_pers_alv .
  DATA lt_columns         TYPE salv_wd_t_column_ref.
  DATA li_column_settings TYPE REF TO if_salv_wd_column_settings.
  DATA lo_input           TYPE REF TO cl_salv_wd_uie_input_field.
  DATA lo_cb_zal          TYPE REF TO cl_salv_wd_uie_checkbox.
  ##NEEDED DATA lo_cb_zako         TYPE REF TO cl_salv_wd_uie_checkbox.
  ##NEEDED DATA lo_cb_zbg          TYPE REF TO cl_salv_wd_uie_checkbox.
  DATA lo_cb_nicht_belegt TYPE REF TO cl_salv_wd_uie_checkbox.
  DATA lo_cb_po_tel       TYPE REF TO cl_salv_wd_uie_checkbox.
  DATA lo_img             TYPE REF TO cl_salv_wd_uie_image.
  ##NEEDED DATA lo_add_button      TYPE REF TO cl_salv_wd_uie_button.

  FIELD-SYMBOLS <ls_column> LIKE LINE OF lt_columns.
  FIELD-SYMBOLS <lo_column> TYPE REF TO cl_salv_wd_column.

  li_column_settings ?= io_alv_model.
  lt_columns = li_column_settings->get_columns( ).

  io_alv_model->if_salv_wd_table_settings~set_read_only( value = abap_false ).
  io_alv_model->if_salv_wd_table_settings~set_selection_mode( value = cl_wd_table=>e_selection_mode-none ).
  io_alv_model->if_salv_wd_std_functions~set_edit_append_row_allowed( value = abap_false ).
  io_alv_model->if_salv_wd_std_functions~set_edit_check_available( value = abap_false ).
  io_alv_model->if_salv_wd_table_settings~set_cell_action_event_enabled( value = abap_true ).
  io_alv_model->if_salv_wd_std_functions~set_view_list_allowed( value = abap_true ).
  io_alv_model->if_salv_wd_std_functions~set_export_allowed( value = abap_true ).
  io_alv_model->if_salv_wd_std_functions~set_pdf_allowed( value = abap_false ).
  io_alv_model->if_salv_wd_std_functions~set_dialog_settings_allowed( value = abap_true ).
  io_alv_model->if_salv_wd_table_settings~set_data_check( if_salv_wd_c_table_settings=>data_check ).


  LOOP AT lt_columns ASSIGNING  <ls_column>.
    ASSIGN <ls_column>-r_column TO <lo_column>.

    IF <lo_column>->get_id( ) EQ 'AUFNR' OR
       <lo_column>->get_id( ) EQ 'ZSCHICHT' OR
       <lo_column>->get_id( ) EQ 'READ_ONLY' OR
       <lo_column>->get_id( ) EQ 'TOOLTIP' OR
       <lo_column>->get_id( ) EQ 'IMG_SOURCE_STATUS' OR
       <lo_column>->get_id( ) EQ 'IMG_SOURCE_AKO' OR
       <lo_column>->get_id( ) EQ 'IMG_SOURCE_BG' OR
       <lo_column>->get_id( ) EQ 'IMG_SOURCE_SC' OR
       <lo_column>->get_id( ) EQ 'IMG_SOURCE_THF' OR
       <lo_column>->get_id( ) EQ 'IMG_SOURCE_ZUTRITT' OR
       <lo_column>->get_id( ) EQ 'LO_ARBEITSSTELLE' OR
       <lo_column>->get_id( ) EQ 'DISPO_BEREICH' OR
       <lo_column>->get_id( ) EQ 'LO_FAHRZEUG' OR
       <lo_column>->get_id( ) EQ 'LO_SITZPLATZ' OR
       <lo_column>->get_id( ) EQ 'LO_NACHWEIS_LOG' OR
       <lo_column>->get_id( ) EQ 'VORNAME' OR
       <lo_column>->get_id( ) EQ 'NACHNAME' OR
       <lo_column>->get_id( ) EQ 'FIRMA' OR
       <lo_column>->get_id( ) EQ 'TELEFONNUMMER' OR
       <lo_column>->get_id( ) EQ 'ZARBSTL' OR
       <lo_column>->get_id( ) EQ 'IS_SELECTED' OR
       <lo_column>->get_id( ) EQ 'LOCK_TEXT' OR
       <lo_column>->get_id( ) EQ 'START_DATUM' OR
       <lo_column>->get_id( ) EQ 'BEMERKUNG' OR
       <lo_column>->get_id( ) EQ 'FZ_BESCHR' OR
       <lo_column>->get_id( ) EQ 'ENABLED' OR
       <lo_column>->get_id( ) EQ 'SPRAS' OR
       <lo_column>->get_id( ) EQ 'ZID_FZG_PLATZ' OR
       <lo_column>->get_id( ) EQ 'ID_MAIN'.

      <lo_column>->set_visible( value = cl_wd_uielement=>e_visible-none ).
    ENDIF.

*--> Begin Insert >002<
    IF <lo_column>->get_id( ) EQ 'ZEST_TXT'.
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/SPERRABSCHNITT' ) ).
    ENDIF.
*--> End Insert >002<

    IF <lo_column>->get_id( ) EQ 'ZAKO'.
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/CPM' ) ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'ZSC'.
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/SC' ) ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'ZTHF'.
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/THF' ) ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'ZBG'.
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/BG' ) ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'ZAL'.
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/AL' ) ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'ZID_BTG'.
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/BTG' ) ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'ZQUALI_TXT'.
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value    = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/DESIGNATION' ) ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'ZKMIN'.
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/KM_VON' ) ).
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value    = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'ZKMAX'.
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value    = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/KM_BIS' ) ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'ZKM_AO_VON'.
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/KM_VON' ) ).
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value    = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'ZKM_AO_BIS'.
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value    = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/KM_BIS' ) ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'ZAKSORT'.
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value    = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/AKS_ORT' ) ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'TOOLTIP'.
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/TOOLTIP' ) ).
    ENDIF.


    IF <lo_column>->get_id( ) EQ 'NICHT_BELEGT'.
      lo_cb_nicht_belegt  = NEW #(  checked_fieldname = 'NICHT_BELEGT' ).
*        EXPORTING
*         .
      IF wd_this->gv_edit_mode = abap_true.
        lo_cb_nicht_belegt->set_enabled_fieldname( value = 'ENABLED' ).
      ELSE.
        lo_cb_nicht_belegt->set_enabled( value = abap_false ).
      ENDIF.
      lo_cb_nicht_belegt->set_tooltip_fieldname( 'LOCK_TEXT' ).
      <lo_column>->set_cell_editor( value =  lo_cb_nicht_belegt ).
      <lo_column>->set_h_align( cl_wd_table_column=>e_h_align-center ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'ZUEUSER'.
      lo_input = NEW #( value_fieldname = 'ZUEUSER' ).
*        EXPORTING
*        .
      lo_input->set_suggest_values( abap_true ).

      IF wd_this->gv_edit_mode = abap_true.
        lo_input->set_enabled_fieldname( value = 'ENABLED' ).
      ELSE.
        lo_input->set_enabled( value = abap_false ).
      ENDIF.

      lo_input->set_tooltip_fieldname( 'LOCK_TEXT' ).
      <lo_column>->set_cell_editor( value =  lo_input ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'ZUNAME'.
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value    = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/NAME' ) ).
    ENDIF.

    "Checkbox
    IF <lo_column>->get_id( ) EQ 'ZAKO'.
      lo_img = NEW #( ).
      lo_img->set_source_fieldname( value = 'IMG_SOURCE_AKO' ).
      lo_img->set_adjust_image_size( value = abap_true ).
      <lo_column>->set_cell_editor( value =  lo_img ).
      <lo_column>->set_h_align( value = cl_wd_table_column=>e_h_align-center ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'ZBG'.
      lo_img = NEW #( ).
      lo_img->set_source_fieldname( value = 'IMG_SOURCE_BG' ).
      lo_img->set_adjust_image_size( value = abap_true ).
      <lo_column>->set_cell_editor( value =  lo_img ).
      <lo_column>->set_h_align( value = cl_wd_table_column=>e_h_align-center ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'ZSC'.
      lo_img = NEW #( ).
      lo_img->set_source_fieldname( value = 'IMG_SOURCE_SC' ).
      lo_img->set_adjust_image_size( value = abap_true ).
      <lo_column>->set_cell_editor( value =  lo_img ).
      <lo_column>->set_h_align( value = cl_wd_table_column=>e_h_align-center ).
    ENDIF.


    IF <lo_column>->get_id( ) EQ 'ZUTRITT'.
      DATA(lo_la) = NEW cl_salv_wd_uie_link_to_action( ).
      lo_la->set_image_source_fieldname( value = 'IMG_SOURCE_ZUTRITT' ).
      <lo_column>->set_cell_editor( value =  lo_la ).
      <lo_column>->set_h_align( value = cl_wd_table_column=>e_h_align-center ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'ZTHF'.
      lo_img = NEW #( ).
      lo_img->set_source_fieldname( value = 'IMG_SOURCE_THF' ).
      lo_img->set_adjust_image_size( value = abap_true ).
      <lo_column>->set_cell_editor( value =  lo_img ).
      <lo_column>->set_h_align( value = cl_wd_table_column=>e_h_align-center ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'ZAL'.
      lo_cb_zal = NEW #( checked_fieldname = 'ZAL' ).

      IF wd_this->gv_edit_mode = abap_true.
        lo_cb_zal->set_enabled_fieldname( value = 'ENABLED' ).
      ELSE.
        lo_cb_zal->set_enabled( value = abap_false ).
      ENDIF.
      lo_cb_zal->set_tooltip_fieldname( 'LOCK_TEXT' ).
      <lo_column>->set_cell_editor( value =  lo_cb_zal ).
    ENDIF.


    IF <lo_column>->get_id( ) EQ 'PO_TEL'.
      lo_cb_po_tel  = NEW #( checked_fieldname = 'PO_TEL' ).

      IF wd_this->gv_edit_mode = abap_true.
        lo_cb_po_tel->set_enabled_fieldname( value = 'ENABLED' ).
      ELSE.
        lo_cb_po_tel->set_enabled( value = abap_false ).
      ENDIF.
      <lo_column>->set_width( '20' ).
      <lo_column>->get_header( )->set_header_text_wrapping( abap_true ).
      <lo_column>->set_h_align( cl_wd_table_column=>e_h_align-center ).
      <lo_column>->set_cell_editor( value =  lo_cb_po_tel ).
    ENDIF.


    "Tool Tipp Für die Qulaifikation
    IF <lo_column>->get_id( ) EQ 'ZQUALI'.
      DATA(lo_la_quali) = NEW cl_salv_wd_uie_link_to_action( ).
      lo_la_quali->set_text_fieldname( value = 'ZQUALI' ).
      <lo_column>->set_cell_editor( value =  lo_la_quali ).
      <lo_column>->set_h_align( value = cl_wd_table_column=>e_h_align-begin_of_line ).
    ENDIF.

    "Status - Icon
    IF <lo_column>->get_id( ) EQ 'ZSTAT_BEARB'.
      lo_img = NEW #( ).
      lo_img->set_source_fieldname( value = 'IMG_SOURCE_STATUS' ).
      lo_img->set_adjust_image_size( value = abap_true ).
      lo_img->set_width( value = '10' ).
      lo_img->set_height( value = '10' ).
      <lo_column>->set_cell_editor( value =  lo_img ).
      <lo_column>->set_h_align( value = cl_wd_table_column=>e_h_align-center ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'FZG_NR'.
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value    = if_salv_wd_c_ddic_binding=>ddic_bind_none ). ">001< +
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/DISPO_VEHICLE_NUMBER' ) ).        ">001< +
      <lo_column>->r_cell_editor->set_tooltip_fieldname( value = 'FZ_BESCHR' ).
    ENDIF.

    ">001< + begin
    IF <lo_column>->get_id( ) = 'BDTER'.
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value    = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/DISPO_V_DATUM' ) ).
    ENDIF.

    IF <lo_column>->get_id( ) = 'BDZTP'.
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value    = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/V-TIME' ) ).
    ENDIF.

    IF <lo_column>->get_id( ) = 'SUPPLY_TYPE'.
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value    = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/DISPO_SUPPLY_DISPOSAL' ) ).
    ENDIF.

    IF <lo_column>->get_id( ) = 'LINUMBER'.
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value    = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/DISPO_LI_NR' ) ).
    ENDIF.
    ">001< + end
  ENDLOOP.

  io_alv_model->if_salv_wd_table_settings~set_width( value = '100%' ).
  io_alv_model->if_salv_wd_table_settings~set_visible_row_count( value = -1 ).

ENDMETHOD.

METHOD config_pers_alv_on_edit .
  DATA lo_alv_model               TYPE REF TO cl_salv_wd_config_table.
  DATA li_ref_interfacecontroller TYPE REF TO iwci_salv_wd_table.
  DATA li_ref_cmp_usage           TYPE REF TO if_wd_component_usage.
  DATA li_column_settings         TYPE REF TO if_salv_wd_column_settings.
  DATA lt_columns                 TYPE salv_wd_t_column_ref.
  DATA lo_input                   TYPE REF TO cl_salv_wd_uie_input_field.
  DATA lo_cb_zal                  TYPE REF TO cl_salv_wd_uie_checkbox.
  ##NEEDED DATA lo_cb_zako                 TYPE REF TO cl_salv_wd_uie_checkbox.
  ##NEEDED DATA lo_cb_zbg                  TYPE REF TO cl_salv_wd_uie_checkbox.
  DATA lo_cb_nicht_belegt         TYPE REF TO cl_salv_wd_uie_checkbox.
  DATA lo_cb_po_tel               TYPE REF TO cl_salv_wd_uie_checkbox.


  li_ref_cmp_usage = wd_this->wd_cpuse_alv_personaldaten( ).
  IF li_ref_cmp_usage->has_active_component( ) IS INITIAL.
    li_ref_cmp_usage->create_component( ).
  ENDIF.

  li_ref_interfacecontroller = wd_this->wd_cpifc_alv_personaldaten( ).
  lo_alv_model               = li_ref_interfacecontroller->get_model( ).
  li_column_settings        ?= lo_alv_model.
  lt_columns                 = li_column_settings->get_columns( ).

  LOOP AT lt_columns ASSIGNING  FIELD-SYMBOL(<ls_column>).
    ASSIGN <ls_column>-r_column TO FIELD-SYMBOL(<lo_column>).

    IF <lo_column>->get_id( ) EQ 'NICHT_BELEGT'.
      lo_cb_nicht_belegt = NEW #( checked_fieldname = 'NICHT_BELEGT' ).
      IF wd_this->gv_edit_mode = abap_true.
        lo_cb_nicht_belegt->set_enabled_fieldname( value = 'ENABLED' ).
      ELSE.
        lo_cb_nicht_belegt->set_enabled( value = abap_false ).
      ENDIF.
      lo_cb_nicht_belegt->set_tooltip_fieldname( 'LOCK_TEXT' ).
      <lo_column>->set_cell_editor( value =  lo_cb_nicht_belegt ).
      <lo_column>->set_h_align( cl_wd_table_column=>e_h_align-center ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'ZUEUSER'.
      lo_input = NEW #( value_fieldname = 'ZUEUSER' ).
      lo_input->set_suggest_values( abap_true ).

      IF wd_this->gv_edit_mode = abap_true.
        lo_input->set_enabled_fieldname( value = 'ENABLED' ).
      ELSE.
        lo_input->set_enabled( value = abap_false ).
      ENDIF.

      lo_input->set_tooltip_fieldname( 'LOCK_TEXT' ).
      <lo_column>->set_cell_editor( value =  lo_input ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'ZAL'.
      lo_cb_zal = NEW #( checked_fieldname = 'ZAL' ).

      IF wd_this->gv_edit_mode = abap_true.
        lo_cb_zal->set_enabled_fieldname( value = 'ENABLED' ).
      ELSE.
        lo_cb_zal->set_enabled( value = abap_false ).
      ENDIF.
      lo_cb_zal->set_tooltip_fieldname( 'LOCK_TEXT' ).
      <lo_column>->set_cell_editor( value =  lo_cb_zal ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'PO_TEL'.
      lo_cb_po_tel = NEW #( checked_fieldname = 'PO_TEL' ).

      IF wd_this->gv_edit_mode = abap_true.
        lo_cb_po_tel->set_enabled_fieldname( value = 'ENABLED' ).
      ELSE.
        lo_cb_po_tel->set_enabled( value = abap_false ).
      ENDIF.
      <lo_column>->set_width( '20' ).
      <lo_column>->get_header( )->set_header_text_wrapping( abap_true ).
      <lo_column>->set_h_align( cl_wd_table_column=>e_h_align-center ).
      <lo_column>->set_cell_editor( value =  lo_cb_po_tel ).
    ENDIF.
  ENDLOOP.

ENDMETHOD.

METHOD exc_on_cell_nicht_belegt.
  DATA(ls_pers_alv) = VALUE wd_comp_controller->element_pers_dispo_alv( ).

  DATA(li_pers_alv_el) = wd_context->get_child_node( name = wd_this->wdctx_pers_dispo_alv )->get_element( index = io_param->index ).
  li_pers_alv_el->get_static_attributes( IMPORTING static_attributes = ls_pers_alv ).

  CLEAR: ls_pers_alv-zuname, ls_pers_alv-zueuser, ls_pers_alv-telefonnummer.
  IF ls_pers_alv-nicht_belegt = abap_true.
    ls_pers_alv-zuname = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/SEAT_NOT_OCCUPIED' ).
  ENDIF.

  TRY.
      wd_this->go_assist->set_new_dispo_user( CHANGING cs_data = ls_pers_alv ).
    ##NO_HANDLER   CATCH zcx_ia_2failure.
  ENDTRY.

  ls_pers_alv-lo_sitzplatz->set_nicht_belegt( ls_pers_alv-nicht_belegt ).
  ls_pers_alv-lo_sitzplatz->save( ).
  li_pers_alv_el->set_static_attributes( static_attributes = ls_pers_alv   ).
  wd_context->get_child_node( name = wd_this->wdctx_pers_dispo_alv
                            )->get_static_attributes_table( IMPORTING table = wd_this->mt_alv_pers ).

ENDMETHOD.

METHOD exc_on_cell_po_tel.
  DATA li_pers_alv_el TYPE REF TO if_wd_context_element.
  DATA(ls_pers_alv) = VALUE wd_comp_controller->element_pers_dispo_alv( ).


  li_pers_alv_el ?= wd_context->get_child_node( name = wd_this->wdctx_pers_dispo_alv )->get_element( index = io_param->index ).
  li_pers_alv_el->get_static_attributes( IMPORTING static_attributes = ls_pers_alv ).

  ASSIGN wd_this->mt_alv_pers[ io_param->index ] TO FIELD-SYMBOL(<ls_alv_pers>).
  IF <ls_alv_pers> IS ASSIGNED.
    <ls_alv_pers>-po_tel = ls_pers_alv-po_tel.
  ENDIF.

  ls_pers_alv-lo_sitzplatz->set_po_tel( ls_pers_alv-po_tel ).
  ls_pers_alv-lo_sitzplatz->save( ).
  li_pers_alv_el->set_static_attributes( static_attributes = ls_pers_alv  ).

ENDMETHOD.

METHOD exc_on_cell_zal .
  DATA: li_pers_alv_el TYPE REF TO if_wd_context_element.
  DATA(ls_pers_alv) = VALUE wd_comp_controller->element_pers_dispo_alv( ).

  li_pers_alv_el ?= wd_context->get_child_node( name = wd_this->wdctx_pers_dispo_alv )->get_element( index = io_param->index ).
  li_pers_alv_el->get_static_attributes( IMPORTING static_attributes = ls_pers_alv ).

  ASSIGN wd_this->mt_alv_pers[ io_param->index ] TO FIELD-SYMBOL(<ls_alv_pers>).
  IF <ls_alv_pers> IS ASSIGNED.
    <ls_alv_pers>-zal = ls_pers_alv-zal.
  ENDIF.

  ls_pers_alv-lo_sitzplatz->set_al( ls_pers_alv-zal ).
  ls_pers_alv-lo_sitzplatz->save( ).
  li_pers_alv_el->set_static_attributes( static_attributes = ls_pers_alv  ).

ENDMETHOD.

METHOD exc_on_cell_zquali.

  DATA(lt_auftraege_pro_fzg_plz) = VALUE wd_this->elements_auftraege_for_fzg_pl( ).

  DATA(ls_pers_alv) = VALUE wd_this->element_pers_dispo_alv( ).

  wd_context->get_child_node( name = wd_this->wdctx_pers_dispo_alv
                            )->get_element( index = io_param->index
                            )->get_static_attributes( IMPORTING static_attributes = ls_pers_alv ).


  DATA(li_auftraege_i) = CAST if_object_collection_iterator( ls_pers_alv-lo_sitzplatz->get_auftraege( )->get_values_iterator( ) ).

  WHILE li_auftraege_i->has_next( ).
    DATA(lo_auftrag) = CAST zcl_ia_2order( li_auftraege_i->get_next( ) ).

    APPEND INITIAL LINE TO lt_auftraege_pro_fzg_plz ASSIGNING FIELD-SYMBOL(<ls_auftraege_pro_fzg_plz>).
    <ls_auftraege_pro_fzg_plz>-aufnr = lo_auftrag->get_data( )-aufnr.
    <ls_auftraege_pro_fzg_plz>-ktext = lo_auftrag->get_data( )-ktext.

  ENDWHILE.

  wd_context->get_child_node( name = wd_this->wdctx_auftraege_for_fzg_pl )->bind_table( EXPORTING new_items            = lt_auftraege_pro_fzg_plz                 " Liste von Elementen oder Modeldaten
                                                                                                  set_initial_elements = abap_true        " Falls TRUE setzen der initialen Elemente, sonst Anfügen
  ).


  DATA:  ls_popup_gen_table  TYPE wd_this->element_popup_gen_table.

  ls_popup_gen_table-title = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/AUFTR_PRO_FZG_PL' ).  "Aufträge pro Mitarbeiter.
  ls_popup_gen_table-node_to_schow_as_table = wd_context->get_child_node( name = wd_this->wdctx_auftraege_for_fzg_pl ).

  wd_context->get_child_node( name = wd_this->wdctx_popup_gen_table )->set_static_attributes( static_attributes = ls_popup_gen_table ).

  wd_comp_controller->wd_get_api(
                   )->get_window_manager(
                   )->create_and_open_popup( window_name = 'W_POPUP_GEN_TABLE'
                                             buttons     = wd_comp_controller->wd_get_api( )->get_window_manager( )->get_buttons_close( ) ).

ENDMETHOD.

METHOD exc_on_cell_zueuser.
  DATA(ls_pers_alv)  = VALUE wd_comp_controller->element_pers_dispo_alv( ).

  DATA(li_pers_alv_el) = wd_context->get_child_node( name = wd_this->wdctx_pers_dispo_alv )->get_element( index = io_param->index ).
  li_pers_alv_el->get_static_attributes( IMPORTING static_attributes = ls_pers_alv ).

  ASSIGN wd_this->mt_alv_pers[ zid_fzg_platz = ls_pers_alv-zid_fzg_platz ] TO FIELD-SYMBOL(<ls_alv_pers>).
  IF <ls_alv_pers> IS NOT ASSIGNED.
    RETURN.
  ENDIF.

  TRY.
      <ls_alv_pers>-zueuser = ls_pers_alv-zueuser.
      wd_this->go_assist->set_new_dispo_user( CHANGING cs_data = <ls_alv_pers> ).
      wd_this->go_assist->set_zutritt_status( CHANGING cs_data = <ls_alv_pers> ).
    CATCH zcx_ia_2failure.
      wd_this->show_popup_ueuser( ).
  ENDTRY.
  IF <ls_alv_pers>-nicht_belegt = abap_false.                                  "user has been found - restore qauli texts
    <ls_alv_pers>-zquali     = <ls_alv_pers>-lo_sitzplatz->get_quali_ktext( ).
    <ls_alv_pers>-zquali_txt = <ls_alv_pers>-lo_sitzplatz->get_quali_txt( ).
  ENDIF.
  <ls_alv_pers>-telefonnummer = <ls_alv_pers>-lo_sitzplatz->get_telefonnummer( ).

  wd_context->get_child_node( name = wd_this->wdctx_pers_dispo_alv )->bind_table( new_items = wd_this->mt_alv_pers ).


ENDMETHOD.

METHOD exc_on_cell_zutritt.
  DATA(ls_pers_alv) = VALUE wd_this->element_pers_dispo_alv( ).


  wd_context->get_child_node( name = wd_this->wdctx_pers_dispo_alv
                            )->get_element( index = io_param->index
                            )->get_static_attributes( IMPORTING static_attributes = ls_pers_alv ).
**
  wd_context->get_child_node( name = wd_this->wdctx_s_log_entry )->get_element(
        )->set_attribute( EXPORTING value =  ls_pers_alv-lo_nachweis_log name  = 'O_LOG' ).

  wd_comp_controller->wd_get_api( )->get_window_manager(
    )->create_window_for_cmp_usage(
       interface_view_name  = 'W_EVIDENCE_LOG'
       component_usage_name = 'EVIDENCE_LOG'
       title                = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/EVIDENCE_LOG' )
    )->open( ).

ENDMETHOD.

METHOD filter_pers_alv_data.
  DATA(lt_alv_pers)    = VALUE zia_2pers_dispo_alv_t( ).
  DATA(ls_date_nav)    = VALUE wd_this->element_date_navigator( ).
  DATA(ls_prior_sel)   = VALUE wd_this->element_prior_selection( ).
  DATA(lv_dropdown_fb) = VALUE string( ).
  DATA(lv_dropdown_as) = VALUE string( ).


  CHECK wd_this->mt_alv_pers IS NOT INITIAL.

  wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_static_attributes( IMPORTING static_attributes = ls_date_nav ).

  wd_context->get_child_node( name = wd_this->wdctx_fachbereiche )->get_lead_selection( )->get_attribute(
    EXPORTING name  = 'KTEXT' IMPORTING value = lv_dropdown_fb ).

  wd_context->get_child_node( name = wd_this->wdctx_arbeitsstellen )->get_lead_selection( )->get_attribute(
    EXPORTING name  = 'ZARBSTL'  IMPORTING value = lv_dropdown_as ).

  wd_context->get_child_node( name = wd_this->wdctx_prior_selection )->get_static_attributes(
    IMPORTING static_attributes = ls_prior_sel   ).


  LOOP AT wd_this->mt_alv_pers ASSIGNING FIELD-SYMBOL(<ls_data>).

    CHECK abap_true = COND #( WHEN ls_prior_sel-offen = abap_true OR ls_prior_sel-disponiert = abap_true THEN abap_true ).

    IF ls_prior_sel-offen = abap_true.
      CHECK abap_true = COND #( WHEN ls_prior_sel-disponiert = abap_true  THEN abap_true    "show all ( offene + disponiert )
                                WHEN <ls_data>-nicht_belegt  = abap_false AND
                                     <ls_data>-zueuser         IS INITIAL THEN abap_true ).


    ENDIF.
    IF ls_prior_sel-disponiert = abap_true.
      CHECK abap_true = COND #( WHEN ls_prior_sel-offen     = abap_true    THEN abap_true  "show all ( offene + disponiert )
                                WHEN <ls_data>-nicht_belegt = abap_true    OR
                                     <ls_data>-zueuser        IS NOT INITIAL THEN abap_true ).

    ENDIF.

    IF lv_dropdown_fb <> cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/ALL_SCHEDULING_AREAS' ).
      CHECK <ls_data>-dispo_bereich = lv_dropdown_fb.
    ENDIF.

    IF lv_dropdown_as <> 999.
      CHECK lv_dropdown_as = <ls_data>-zarbstl.
    ENDIF.

    IF ls_date_nav-perimeter = 'GBT'.                                      "Check valid only for GBT
      DATA(lv_eiz) = <ls_data>-lo_arbeitsstelle->get_data( )-zid_eiz.
      IF lv_eiz = '0010' AND ls_prior_sel-ers = abap_false OR
         lv_eiz = '0020' AND ls_prior_sel-bia = abap_false.
        CONTINUE.
      ENDIF.
    ENDIF.

    APPEND <ls_data> TO lt_alv_pers.
  ENDLOOP.

  wd_this->mt_alv_pers = lt_alv_pers.

ENDMETHOD.

METHOD get_resb_data .
  DATA lt_aufnr       TYPE aufnr_t.
  DATA lo_auftrag     TYPE REF TO zcl_ia_2order.
  DATA lo_auftraege   TYPE REF TO cl_object_map.
  DATA lo_auftraege_i TYPE REF TO cl_object_collection_iterator.

  IF io_schicht IS BOUND.
    lo_auftraege    = io_schicht->get_auftraege( ).
    lo_auftraege_i ?= lo_auftraege->get_values_iterator( ).
    WHILE lo_auftraege_i->has_next( ) = abap_true.
      lo_auftrag ?= lo_auftraege_i->get_next( ).
      APPEND VALUE #( aufnr = lo_auftrag->get_data( )-aufnr ) TO lt_aufnr.
    ENDWHILE.
  ENDIF.

  IF iv_aufnr IS NOT INITIAL.
    APPEND VALUE #( aufnr = iv_aufnr ) TO lt_aufnr.
  ENDIF.

  DATA(lo_assist) = NEW zcl_ia_2lofpm_clh_wd_assist( ).


  IF lt_aufnr IS NOT INITIAL.
    rt_data = lo_assist->get_rt_data( iv_aufnr = iv_aufnr it_aufnr = lt_aufnr ).
*    SELECT aufnr,bdter,bdztp
*      FROM resb
*      INTO CORRESPONDING FIELDS OF TABLE @rt_data
*      FOR ALL ENTRIES IN @lt_aufnr
*      WHERE aufnr = @lt_aufnr-aufnr.
*    IF sy-subrc <> 0.
*      RETURN.
*    ENDIF.
  ENDIF.

ENDMETHOD.

METHOD get_supply_type_as_text .
  CONSTANTS lc_separator TYPE string VALUE ';'.
  DATA(lt_string) = VALUE string_t( ).


  DATA(lv_supply_type) = io_arbstl->get_supply_type_as_text( ).
  SPLIT lv_supply_type AT lc_separator INTO TABLE lt_string.

  "Versorgung(V) + Entsorgung(E) --> 'Versorgung und Entsorgung'
  IF line_exists( lt_string[ table_line = zif_ia_2_constant=>mc_supply_type-versorgung ] ) AND
     line_exists( lt_string[ table_line = zif_ia_2_constant=>mc_supply_type-entsorgung ] ).
    rv_data = cl_wd_utilities=>get_otr_text_by_alias( 'ZIA_2GBT_PG2/DISPO_SUPPLY_DISPOSAL' ).
    RETURN.
  ENDIF.

  "Versorgung(V) --> 'Versorgung'
  IF line_exists( lt_string[ table_line = zif_ia_2_constant=>mc_supply_type-versorgung  ] ).
    rv_data = cl_wd_utilities=>get_otr_text_by_alias( 'ZIA_2GBT_PG2/SUPPLY' ).
    RETURN.
  ENDIF.

  "Entsorgung(E) --> 'Entsorgung'
  IF line_exists( lt_string[ table_line = zif_ia_2_constant=>mc_supply_type-entsorgung  ] ).
    rv_data = cl_wd_utilities=>get_otr_text_by_alias( 'ZIA_2GBT_PG2/DISPOSAL' ).
    RETURN.
  ENDIF.

  "Keine Logistikfahrt(K) --> 'Keine Logistikfahrt'
  IF line_exists( lt_string[ table_line = zif_ia_2_constant=>mc_supply_type-keine_fahrt  ] ).
    rv_data = cl_wd_utilities=>get_otr_text_by_alias( 'ZIA_2GBT_PG2/DISPO_NO_LOGISTICS_TRIP' ).
    RETURN.
  ENDIF.

ENDMETHOD.

METHOD is_in_pers_dispo.
  DATA(ls_ui_design) = VALUE wd_this->element_ui_design( ).
  wd_context->get_child_node( name = wd_this->wdctx_ui_design )->get_static_attributes( IMPORTING static_attributes = ls_ui_design ).

  rv_value = COND #( WHEN ls_ui_design-in_pers_dispo = abap_true THEN abap_true ELSE abap_false ).

ENDMETHOD.

METHOD lock_sitzplaetze.

  LOOP AT wd_this->mt_alv_pers ASSIGNING FIELD-SYMBOL(<ls_pers_alv>).
    CHECK <ls_pers_alv>-lo_sitzplatz IS BOUND.
    TRY.
        CLEAR <ls_pers_alv>-lock_text.
        <ls_pers_alv>-lo_sitzplatz->lock( ).
        <ls_pers_alv>-enabled = abap_true.
      CATCH zcx_ia_2failure INTO DATA(lx_exception).
        DATA(lv_error_flag) = abap_true.
        DATA(lt_bapiret) = lx_exception->get_bapiret( ).
        ASSIGN lt_bapiret[ 1 ]-message TO FIELD-SYMBOL(<lv_msg>).
        IF sy-subrc = 0 .
          <ls_pers_alv>-lock_text = <lv_msg>.
        ENDIF.
    ENDTRY.
  ENDLOOP.

  IF lv_error_flag = abap_true.

*    MESSAGE e072(zia_2_real) INTO DATA(lv_dummy).
*    MESSAGE e072(zia_2_real) INTO DATA(lv_dummy).
    wd_comp_controller->go_message_manager->display_sys_message( ).
  ENDIF.

ENDMETHOD.

METHOD render_pers_alv .
  DATA lo_alv_model               TYPE REF TO cl_salv_wd_config_table.
  DATA li_ref_interfacecontroller TYPE REF TO iwci_salv_wd_table.
  DATA li_ref_cmp_usage           TYPE REF TO if_wd_component_usage.


  li_ref_cmp_usage = wd_this->wd_cpuse_alv_personaldaten( ).

  IF li_ref_cmp_usage->has_active_component( ) IS INITIAL.
    li_ref_cmp_usage->create_component( ).
  ENDIF.

  li_ref_interfacecontroller = wd_this->wd_cpifc_alv_personaldaten( ).
  lo_alv_model = li_ref_interfacecontroller->get_model( ).
  wd_this->config_pers_alv( io_alv_model = lo_alv_model ).

ENDMETHOD.

METHOD save_column_zueuser.

  ASSIGN wd_this->mt_alv_pers[ is_mod_cell-index ] TO FIELD-SYMBOL(<ls_alv_pers>).
  IF <ls_alv_pers> IS NOT ASSIGNED.
    RETURN.
  ENDIF.

  TRY.
      ASSIGN is_mod_cell-r_value->* TO FIELD-SYMBOL(<lv_value>).
      CHECK <lv_value> IS ASSIGNED.
      <ls_alv_pers>-zueuser = CONV #( <lv_value> ).
      wd_this->go_assist->set_new_dispo_user( CHANGING cs_data = <ls_alv_pers> ).
    CATCH zcx_ia_2failure.
      IF lines( wd_this->go_msg_manager->get_messages( ) ) = 0.    "Add header message
        ##NEEDED       MESSAGE e007(zia_2_real) INTO DATA(lv_msg).
        wd_this->go_msg_manager->add_sys_message( ).
      ENDIF.
*      MESSAGE e009(zia_2_real) WITH <ls_alv_pers>-zueuser INTO lv_msg.
      MESSAGE e139(zia_2_real) WITH <ls_alv_pers>-zueuser INTO lv_msg.
      wd_this->go_msg_manager->add_sys_message( ).
  ENDTRY.

  wd_this->go_assist->set_zutritt_status( CHANGING cs_data = <ls_alv_pers> ).

ENDMETHOD.

METHOD set_alv_resb_data .
  DATA lo_arbeitsstelle_i TYPE REF TO cl_object_collection_iterator.
  DATA lo_auftraege_i     TYPE REF TO cl_object_collection_iterator.
  DATA lo_auftrag         TYPE REF TO zcl_ia_2order.
  DATA lo_arbstelle       TYPE REF TO zcl_ia_2wrkplace.
  DATA(lt_resb)           = VALUE resb_t( ).
  DATA(lt_aufnr)          = VALUE aufnr_t( ).

  lt_resb = it_resb.
  IF lt_resb IS INITIAL.
    lt_resb =  wd_this->get_resb_data( io_schicht = wd_this->go_schicht ).
  ENDIF.

  IF iv_aufnr IS INITIAL.
    lo_arbeitsstelle_i ?= wd_this->go_schicht->get_arbeitsstellen( )->get_values_iterator( ).
    WHILE lo_arbeitsstelle_i->has_next( ).
      lo_arbstelle ?= lo_arbeitsstelle_i->get_next( ).
      CHECK lo_arbstelle->get_id( ) = io_arbstelle->get_id( ).
      lo_auftraege_i ?= lo_arbstelle->get_auftraege( )->get_values_iterator( ).
      WHILE lo_auftraege_i->has_next( ).
        lo_auftrag ?= lo_auftraege_i->get_next( ).
        APPEND lo_auftrag->get_data( )-aufnr TO lt_aufnr.
      ENDWHILE.
    ENDWHILE.
  ELSE.
    APPEND iv_aufnr TO lt_aufnr.
  ENDIF.

  LOOP AT lt_aufnr ASSIGNING FIELD-SYMBOL(<ls_aufnr>).
    LOOP AT lt_resb ASSIGNING FIELD-SYMBOL(<ls_resb>) WHERE aufnr = <ls_aufnr>-aufnr. "#EC CI_NESTED
      CHECK <ls_resb>-bdter IS NOT INITIAL.
      cs_alv-bdter = <ls_resb>-bdter.
      cs_alv-bdztp = <ls_resb>-bdztp.
      EXIT.
    ENDLOOP.
    IF cs_alv-bdter IS NOT INITIAL.
      EXIT.
    ENDIF.
  ENDLOOP.
ENDMETHOD.

METHOD show_popup_ueuser .
  DATA(lv_msg_txt) = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/U_USER_NOT_FOUND' ).
  IF sy-msgid = 'ZIA_2_REAL' AND sy-msgno = 750.
    MESSAGE e750(zia_2_real) INTO lv_msg_txt.
  ENDIF.   ">001< INS
  wd_comp_controller->open_popup_message( io_view_object   = wd_this->wd_get_api( )
                                          it_text          = VALUE #( ( lv_msg_txt ) )
                                          iv_message_type  = if_wd_window=>co_msg_type_warning
                                          iv_button_kind   = if_wd_window=>co_buttons_ok
                                          iv_close_button  = abap_false
                                          iv_window_title  = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/DANGER' )
                                          iv_width         = '250'
                                          iv_height        = '100' ).

ENDMETHOD.

METHOD unlock_sitzplaetze .
  IF wd_this->mt_alv_pers IS INITIAL.
    RETURN.
  ENDIF.

  LOOP AT wd_this->mt_alv_pers ASSIGNING FIELD-SYMBOL(<ls_alv_pers>).
    <ls_alv_pers>-lo_sitzplatz->unlock( ).
    <ls_alv_pers>-enabled = abap_false.
  ENDLOOP.
ENDMETHOD.

* +-------------------------------------------------------------------+
* |  event handlers                                                   |
* +-------------------------------------------------------------------+

METHOD on_alv_cell_action .

  wd_context->get_child_node( name = wd_this->wdctx_pers_dispo_alv )->get_static_attributes_table( IMPORTING table = wd_this->mt_alv_pers ). ">001< +

  CASE r_param->column.
    WHEN 'ZUEUSER'.
      wd_this->exc_on_cell_zueuser( r_param ).
    WHEN 'ZAL'.
      wd_this->exc_on_cell_zal( r_param ).
    WHEN  'NICHT_BELEGT'.
      wd_this->exc_on_cell_nicht_belegt( r_param ).
    WHEN 'ZUTRITT'.
      wd_this->exc_on_cell_zutritt( r_param ).
    WHEN 'ZQUALI'.
      wd_this->exc_on_cell_zquali( r_param ).
    WHEN 'PO_TEL'.
      wd_this->exc_on_cell_po_tel( r_param ).
    WHEN OTHERS.
      RETURN.
  ENDCASE.


  ASSIGN wd_this->mt_alv_pers[ r_param->index ] TO FIELD-SYMBOL(<ls_alv_pers>).
  IF <ls_alv_pers> IS ASSIGNED.
    wd_comp_controller->fire_dispo_changed_evt( io_arbstl = <ls_alv_pers>-lo_arbeitsstelle ).
  ENDIF.
  wd_comp_controller->fire_dispo_changed_evt( io_schicht = wd_this->go_schicht  ).

  wd_comp_controller->fire_refresh_markings_evt(
    EXPORTING iv_start_date = wd_this->go_schicht->get_data( )-start_datum
              iv_end_date   = wd_this->go_schicht->get_data( )-start_datum
  ).

ENDMETHOD.

METHOD on_alv_data_check .
  IF NOT wd_this->is_in_pers_dispo( ).
    RETURN.
  ENDIF.

  CLEAR wd_this->gt_modified_cells.
  wd_this->gt_modified_cells = r_param->t_modified_cells.
ENDMETHOD.

METHOD on_btn_edit .
  wd_this->gv_edit_mode = iv_edit_mode.

  IF wd_this->gv_edit_mode = abap_true.
    IF wd_this->is_in_pers_dispo( ).
      wd_this->lock_sitzplaetze( ).
    ELSE.
      wd_this->unlock_sitzplaetze( ).
    ENDIF.
  ENDIF.

  IF wd_this->gv_edit_mode = abap_false.
    wd_this->unlock_sitzplaetze( ).
  ENDIF.

  wd_context->get_child_node( name = wd_this->wdctx_pers_dispo_alv )->bind_table( set_initial_elements = abap_true new_items = wd_this->mt_alv_pers ).

  wd_this->config_pers_alv_on_edit( ). ">001< +
ENDMETHOD.

METHOD on_btn_save.

  IF NOT wd_this->is_in_pers_dispo( ).
    RETURN.
  ENDIF.

  CHECK wd_this->gt_modified_cells IS NOT INITIAL.
  wd_this->go_msg_manager->reset( ).

  LOOP AT wd_this->gt_modified_cells ASSIGNING FIELD-SYMBOL(<ls_mod_cells>).
    CASE <ls_mod_cells>-attribute.
      WHEN 'ZUEUSER'.
        wd_this->save_column_zueuser( <ls_mod_cells> ).
      WHEN OTHERS.
        CONTINUE.
    ENDCASE.
  ENDLOOP.

  wd_this->go_msg_manager->display_messages( ).
  wd_context->get_child_node( name = wd_this->wdctx_pers_dispo_alv )->bind_table( new_items = wd_this->mt_alv_pers set_initial_elements = abap_true ).
  wd_comp_controller->fire_dispo_changed_evt( io_schicht = wd_this->go_schicht  ).
  wd_comp_controller->fire_refresh_markings_evt( iv_start_date = wd_this->go_schicht->get_data( )-start_datum iv_end_date = wd_this->go_schicht->get_data( )-start_datum ).

ENDMETHOD.

METHOD on_exit_cocpit .
  wd_this->gv_edit_mode = abap_false.
  wd_this->unlock_sitzplaetze( ).
ENDMETHOD.

METHOD on_filter_changed .
  IF NOT wd_this->is_in_pers_dispo( ).
    RETURN.
  ENDIF.

  wd_this->unlock_sitzplaetze( ).
  wd_context->get_child_node( name = wd_this->wdctx_pers_dispo_alv )->invalidate( ).
  wd_context->get_child_node( name = wd_this->wdctx_pers_dispo_alv )->get_static_attributes_table( IMPORTING table = wd_this->mt_alv_pers ).

  IF wd_this->gv_edit_mode = abap_true.
    wd_this->lock_sitzplaetze( ).
  ENDIF.

  wd_context->get_child_node( name = wd_this->wdctx_pers_dispo_alv )->bind_table( set_initial_elements = abap_true new_items = wd_this->mt_alv_pers ).

ENDMETHOD.

METHOD on_new_schicht_selected .
  wd_this->go_schicht = io_schicht.
  wd_this->go_assist->set_controller_data( io_schicht = io_schicht ).

  IF wd_this->is_in_pers_dispo( ).
    wd_context->get_child_node( name = wd_this->wdctx_pers_dispo_alv )->invalidate( ).

  ENDIF.
ENDMETHOD.

METHOD on_refresh_dispo.
  DATA(lv_dropdown_as) = VALUE string( ).

  IF NOT wd_this->is_in_pers_dispo( ).
    RETURN.
  ENDIF.

  DATA(lo_schicht) = COND #( WHEN io_schicht IS BOUND THEN io_schicht ELSE wd_this->go_schicht ).
  IF lo_schicht IS NOT BOUND.
    RETURN.
  ENDIF.

  IF iv_all = abap_true.
    lo_schicht->reload( ).
  ENDIF.

  IF iv_all = abap_false.
    wd_context->get_child_node( name = wd_this->wdctx_arbeitsstellen )->get_lead_selection( )->get_attribute(
    EXPORTING name = 'ZARBSTL' IMPORTING value = lv_dropdown_as ).

    DATA(lo_arbeitsstellen_i) = CAST cl_object_collection_iterator( lo_schicht->get_arbeitsstellen( )->get_values_iterator( ) ).
    WHILE lo_arbeitsstellen_i->has_next( ) = abap_true.
      DATA(lo_arbeitsstelle) = CAST zcl_ia_2wrkplace( lo_arbeitsstellen_i->get_next( ) ).

      IF lv_dropdown_as <> 999.
        CHECK lv_dropdown_as = lo_arbeitsstelle->get_data( )-zarbstl.
      ENDIF.

      lo_arbeitsstelle->reload( ).

    ENDWHILE.
  ENDIF.

  wd_context->get_child_node( name = wd_this->wdctx_pers_dispo_alv )->invalidate( ).
  wd_context->get_child_node( name = wd_this->wdctx_pers_dispo_alv )->get_static_attributes_table( IMPORTING table = wd_this->mt_alv_pers ).  "invoke supply function

ENDMETHOD.

METHOD on_to_pers_dispo .
  wd_this->gv_edit_mode = iv_edit_mode.
  wd_context->get_child_node( name = wd_this->wdctx_pers_dispo_alv )->invalidate( ).
ENDMETHOD.

* +-------------------------------------------------------------------+
* |  supply methods                                                   |
* +-------------------------------------------------------------------+

method AUFTRAEGE_FOR_FZG_PL . "#EC NEEDED
* General Notes
* =============
* A common scenario for a supply method is to aquire key
* informations from the parameter <parent_element> and then
* to invoke a data provider.
* A free navigation thru the context, especially to nodes on
* the same or deeper hierachical level is strongly discouraged,
* because such a strategy may easily lead to unresolvable
* situations!!

*  if necessary, get static attributes of parent element
*  DATA ls_parent_attributes TYPE wd_this->element_context.
*  parent_element->get_static_attributes(
*    IMPORTING
*      static_attributes = ls_parent_attributes ).

*
** data declaration
*  DATA lt_auftraege_for_fzg_pl TYPE wd_this->Elements_auftraege_for_fzg_pl.
*  DATA ls_auftraege_for_fzg_pl LIKE LINE OF lt_auftraege_for_fzg_pl.
** @TODO compute values
** e.g. call a data providing FuBa
*
** bind all the elements
*  node->bind_table(
*    new_items            =  lt_auftraege_for_fzg_pl
*    set_initial_elements = abap_true ).
*
endmethod.

METHOD supply_pers_alv_data .
  DATA ls_alv_dispo        TYPE zia_2_pers_dispo_alv_s.
  DATA lo_arbeitsstellen_i TYPE REF TO cl_object_collection_iterator.
  DATA lo_fahrzeuge_i      TYPE REF TO cl_object_collection_iterator.
  DATA lo_sitzplaetze_i    TYPE REF TO cl_object_collection_iterator.


  CLEAR wd_this->mt_alv_pers.
  IF wd_this->go_schicht IS NOT BOUND.
    node->bind_table( new_items = wd_this->mt_alv_pers  set_initial_elements = abap_true ).
    RETURN.
  ENDIF.

  IF NOT wd_this->check_schicht_filter_gen( EXPORTING io_schicht = wd_this->go_schicht ).
    node->bind_table( new_items = wd_this->mt_alv_pers  set_initial_elements = abap_true ).
    RETURN.
  ENDIF.
  wd_this->gt_resb = wd_this->get_resb_data( io_schicht = wd_this->go_schicht ).

  lo_arbeitsstellen_i ?= wd_this->go_schicht->get_arbeitsstellen( )->get_values_iterator( ).
  WHILE lo_arbeitsstellen_i->has_next( ) = abap_true.
    DATA(lo_arbeitsstelle) = CAST zcl_ia_2wrkplace( lo_arbeitsstellen_i->get_next( ) ).
    lo_fahrzeuge_i   ?= lo_arbeitsstelle->get_fahrzeuge( )->get_values_iterator( ).

    WHILE lo_fahrzeuge_i->has_next( ) = abap_true.
      DATA(lo_fahrzeug) = CAST zcl_ia_2vehicle( lo_fahrzeuge_i->get_next( ) ).
      lo_sitzplaetze_i ?= lo_fahrzeug->get_sitzplaetze( )->get_values_iterator( ).

      WHILE lo_sitzplaetze_i->has_next( ) = abap_true.
        DATA(lo_sitzplatz) = CAST zcl_ia_2seat( lo_sitzplaetze_i->get_next( ) ).

        CHECK lo_sitzplatz->has_quali( ). "is_frei
        ls_alv_dispo-zid_fzg_platz    = lo_sitzplatz->get_id( ).
        ls_alv_dispo-lo_arbeitsstelle = lo_arbeitsstelle.
        ls_alv_dispo-lo_fahrzeug      = lo_fahrzeug.
        ls_alv_dispo-lo_sitzplatz     = lo_sitzplatz.
        ls_alv_dispo-start_datum      = wd_this->go_schicht->get_data( )-start_datum.
        ls_alv_dispo-zarbstl          = lo_arbeitsstelle->get_data( )-zarbstl.
        ls_alv_dispo-zastxt           = lo_arbeitsstelle->get_text_id( lo_fahrzeug->get_zugangsart( ) ).
        ls_alv_dispo-zkmin            = lo_arbeitsstelle->get_data( )-zkmin.
        ls_alv_dispo-zkmax            = lo_arbeitsstelle->get_data( )-zkmax.
        ls_alv_dispo-zest_txt         = lo_arbeitsstelle->get_sperrabschnitte_as_text( ).
        ls_alv_dispo-bemerkung        = lo_fahrzeug->get_fzg_bemerkung( ).
        ls_alv_dispo-fz_beschr        = lo_fahrzeug->get_kurztext( ).
        ls_alv_dispo-zstat_bearb      = lo_fahrzeug->get_status( ).
        ls_alv_dispo-zal              = lo_sitzplatz->is_al( ).
        ls_alv_dispo-zquali_txt       = lo_sitzplatz->get_quali_txt( ).
        ls_alv_dispo-zquali           = lo_sitzplatz->get_quali_ktext( ).
        ls_alv_dispo-po_tel           = lo_sitzplatz->get_data( )-is_po_tel.
        ls_alv_dispo-fzg_nr           = lo_fahrzeug->get_bezeichnung( ) .

        lo_arbeitsstelle->get_btg( IMPORTING ev_id_btg = ls_alv_dispo-zid_btg ).

        DATA(lv_icon) = COND string( WHEN lo_sitzplatz->is_cpm( ) THEN '@0V@' ELSE 'GREY.PNG' ).
        ls_alv_dispo-img_source_ako = wd_comp_controller->get_path_to_mime( lv_icon ).

        lv_icon = COND #( WHEN lo_sitzplatz->is_sc( ) THEN '@0V@' ELSE 'GREY.PNG' ).
        ls_alv_dispo-img_source_sc = wd_comp_controller->get_path_to_mime( lv_icon ).

        lv_icon = COND #( WHEN lo_sitzplatz->is_thf( ) THEN '@0V@' ELSE 'GREY.PNG' ).
        ls_alv_dispo-img_source_thf = wd_comp_controller->get_path_to_mime( lv_icon ).

        lv_icon = COND #( WHEN lo_sitzplatz->is_bg( ) THEN '@0V@' ELSE 'GREY.PNG' ).
        ls_alv_dispo-img_source_bg = wd_comp_controller->get_path_to_mime( lv_icon ).

        DATA(lv_otr) = COND string( WHEN lo_arbeitsstelle->get_data( )-zid_eiz = '0010' THEN 'ZIA_2GBT_PG2/ER'
                                    WHEN lo_arbeitsstelle->get_data( )-zid_eiz = '0020' THEN 'ZIA_2GBT_PG2/BIA' ).
        ls_alv_dispo-zeiz     = cl_wd_utilities=>get_otr_text_by_alias( alias = lv_otr ).

        wd_this->go_assist->set_user_data( CHANGING cs_data = ls_alv_dispo ).
        wd_this->go_assist->set_zutritt_status( CHANGING cs_data = ls_alv_dispo ).
        wd_this->go_assist->set_source_status_img( CHANGING cs_data = ls_alv_dispo ).

        lo_sitzplatz->get_arbsort_km_range( EXPORTING io_arbtsstl = lo_arbeitsstelle
                                            IMPORTING ev_km_min   = ls_alv_dispo-zkm_ao_von
                                                      ev_km_max   = ls_alv_dispo-zkm_ao_bis ).

        ">001< + begin
        ls_alv_dispo-meeting_place = wd_this->go_schicht->get_parameter( )->get_data( )-meeting_place.
        ls_alv_dispo-linumber      = lo_arbeitsstelle->get_linumber_as_text( ).
        ls_alv_dispo-supply_type   =  wd_this->get_supply_type_as_text( lo_arbeitsstelle ).
        wd_this->set_alv_resb_data( EXPORTING it_resb = wd_this->gt_resb io_arbstelle = lo_arbeitsstelle CHANGING cs_alv = ls_alv_dispo ).
        ">001< + end

        APPEND ls_alv_dispo TO wd_this->mt_alv_pers.
        CLEAR ls_alv_dispo.

      ENDWHILE.
    ENDWHILE.
  ENDWHILE.

  wd_this->filter_pers_alv_data( ).
  node->bind_table( new_items = wd_this->mt_alv_pers  set_initial_elements = abap_true ).

ENDMETHOD.

endclass.
 