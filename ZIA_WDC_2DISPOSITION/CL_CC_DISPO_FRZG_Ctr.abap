class CL_CC_DISPO_FRZG_Ctr implementation.
 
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

METHOD wddoinit .
  wd_this->go_schicht = wd_comp_controller->go_schicht.
  wd_context->get_child_node( name = wd_this->wdctx_fzg_dispo_alv )->invalidate( ).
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

METHOD config_frzg_alv .
  DATA: lt_columns         TYPE salv_wd_t_column_ref,
        li_column_settings TYPE REF TO if_salv_wd_column_settings,
        lo_input           TYPE REF TO cl_salv_wd_uie_input_field,
        lo_img             TYPE REF TO cl_salv_wd_uie_image.

  FIELD-SYMBOLS: <ls_column> LIKE LINE OF lt_columns,
                 <lo_column> TYPE REF TO  cl_salv_wd_column.

  li_column_settings ?= io_alv_model.
  lt_columns = li_column_settings->get_columns( ).

  "Editierbar machen
  io_alv_model->if_salv_wd_table_settings~set_read_only( value = abap_false ).
  io_alv_model->if_salv_wd_table_settings~set_selection_mode( value = cl_wd_table=>e_selection_mode-none ).
  io_alv_model->if_salv_wd_std_functions~set_edit_append_row_allowed( value = abap_false ).
  io_alv_model->if_salv_wd_std_functions~set_edit_check_available( value = abap_false ).

  "Header Line ausblenden
  io_alv_model->if_salv_wd_std_functions~set_view_list_allowed( value = abap_false ).
  io_alv_model->if_salv_wd_std_functions~set_export_allowed( value = abap_true ).
  io_alv_model->if_salv_wd_std_functions~set_pdf_allowed( value = abap_false ).
  io_alv_model->if_salv_wd_std_functions~set_dialog_settings_allowed( value = abap_false ).
  io_alv_model->if_salv_wd_table_settings~set_cell_action_event_enabled( value = abap_true ).
  io_alv_model->if_salv_wd_table_settings~set_data_check( if_salv_wd_c_table_settings=>data_check ).

  LOOP AT lt_columns ASSIGNING  <ls_column>.
    ASSIGN <ls_column>-r_column TO <lo_column>.

    IF <lo_column>->get_id( ) EQ 'AUFNR' OR
       <lo_column>->get_id( ) EQ 'ZARBSTL' OR
       <lo_column>->get_id( ) EQ 'ZSCHICHT' OR
       <lo_column>->get_id( ) EQ 'READ_ONLY' OR
       <lo_column>->get_id( ) EQ 'IS_SELECTED' OR
       <lo_column>->get_id( ) EQ 'TOOLTIP' OR
       <lo_column>->get_id( ) EQ 'IMG_SOURCE_FZ' OR
       <lo_column>->get_id( ) EQ 'LO_ARBEITSSTELLE' OR
       <lo_column>->get_id( ) EQ 'LO_FAHRZEUG' OR
       <lo_column>->get_id( ) EQ 'IMG_SOURCE_STATUS' OR
       <lo_column>->get_id( ) EQ 'TPLNR' OR
       <lo_column>->get_id( ) EQ 'FZ_MODUL_BESCHR' OR
       <lo_column>->get_id( ) EQ 'ENABLED' OR
       <lo_column>->get_id( ) EQ 'START_DATUM' OR
       <lo_column>->get_id( ) EQ 'LOCK_TEXT'.

      <lo_column>->set_visible( value = cl_wd_uielement=>e_visible-none ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'ZEST'.
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/ZEST' ) ).
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value    = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
    ENDIF.

*--> Begin Insert >001<
    IF <lo_column>->get_id( ) EQ 'ZEST_TXT'.
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/SPERRABSCHNITT' ) ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'SUPPLY_TYPE_TXT'.
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/VERSORGUNGSART' ) ).
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value    = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
    ENDIF.
*--> End Insert >001<


    IF <lo_column>->get_id( ) EQ 'ZARBSTL_TXT'.
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/AS' ) ).
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value    = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'FZG_IMG'.
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/VEHICLES' ) ).
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value    = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'FZ_BESCHR'.
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/VEHICLES' ) ).
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value    = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'FZ_MODUL_BESCHR'.
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/MODULES' ) ).
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value    = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'ZKMIN'.
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/KM_VON' ) ).
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value    = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'ZKMAX'.
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/KM_BIS' ) ).
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value    = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'ZSTAT_BEARB'.
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/STATUS' ) ).
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value    = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'UIC_NUMMER'.
      lo_input = NEW #( value_fieldname = <lo_column>->get_id( ) ).
      IF wd_this->gv_edit_mode = abap_true.
        lo_input->set_enabled_fieldname( value = 'ENABLED' ).
      ELSE.
        lo_input->set_enabled( value = abap_false ).
      ENDIF.
      lo_input->set_tooltip_fieldname('LOCK_TEXT').
      <lo_column>->set_cell_editor( value =  lo_input ).
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/UIC_NUMMER_2' ) ).
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'BEMERKUNG'.
      lo_input = NEW #( value_fieldname = <lo_column>->get_id( ) ).
      IF wd_this->gv_edit_mode = abap_true.
        lo_input->set_enabled_fieldname( value = 'ENABLED' ).
      ELSE.
        lo_input->set_enabled( value = abap_false ).
      ENDIF.
      lo_input->set_tooltip_fieldname('LOCK_TEXT').
      <lo_column>->set_cell_editor( value =  lo_input ).
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/REMARK' ) ).
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'ZSTAT_BEARB'.
      lo_img = NEW #( ).
      lo_img->set_source_fieldname( value = 'IMG_SOURCE_STATUS' ).
      lo_img->set_adjust_image_size( value = abap_true ).
      lo_img->set_width( value = '10' ).
      lo_img->set_height( value = '10' ).
      <lo_column>->set_cell_editor( value =  lo_img ).
      <lo_column>->set_h_align( value = cl_wd_table_column=>e_h_align-center ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'FZG_IMG'.
      lo_img = NEW #( ).
      lo_img->set_source_fieldname( value = 'IMG_SOURCE_FZ' ).
      lo_img->set_adjust_image_size( value = abap_true ).
      lo_img->set_width( value = '220' ).
      lo_img->set_height( value = '30' ).
      <lo_column>->set_cell_editor( value =  lo_img ).
      <lo_column>->set_h_align( value = cl_wd_table_column=>e_h_align-center ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'FZG_NR'.
      <lo_column>->r_cell_editor->set_tooltip_fieldname( value = 'FZ_BESCHR' ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'ORIENTIERUNG'.
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/ORIENTATION' ) ).
      <lo_column>->r_header->set_tooltip( value = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/ORIENTATION' ) ).
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value    = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
    ENDIF.

  ENDLOOP.

  io_alv_model->if_salv_wd_table_settings~set_width( value = '100%').
  io_alv_model->if_salv_wd_table_settings~set_visible_row_count( value = -1 ).

ENDMETHOD.

METHOD config_frzg_alv_on_edit .
  DATA lo_alv_model               TYPE REF TO cl_salv_wd_config_table.
  DATA li_ref_interfacecontroller TYPE REF TO iwci_salv_wd_table.
  DATA li_ref_cmp_usage           TYPE REF TO if_wd_component_usage.
  DATA lt_columns                 TYPE salv_wd_t_column_ref.
  DATA li_column_settings         TYPE REF TO if_salv_wd_column_settings.
  DATA lo_input                   TYPE REF TO cl_salv_wd_uie_input_field.

  li_ref_cmp_usage = wd_this->wd_cpuse_alv_fahrzeugdaten( ).

  IF li_ref_cmp_usage->has_active_component( ) IS INITIAL.
    li_ref_cmp_usage->create_component( ).
  ENDIF.

  li_ref_interfacecontroller = wd_this->wd_cpifc_alv_fahrzeugdaten( ).
  lo_alv_model               = li_ref_interfacecontroller->get_model( ).
  li_column_settings        ?= lo_alv_model.
  lt_columns                 = li_column_settings->get_columns( ).

  LOOP AT lt_columns ASSIGNING FIELD-SYMBOL(<ls_column>).
    ASSIGN <ls_column>-r_column TO FIELD-SYMBOL(<lo_column>).

    IF <lo_column>->get_id( ) EQ 'UIC_NUMMER'.
      lo_input = NEW #( value_fieldname = <lo_column>->get_id( ) ).
      IF wd_this->gv_edit_mode = abap_true.
        lo_input->set_enabled_fieldname( value = 'ENABLED' ).
      ELSE.
        lo_input->set_enabled( value = abap_false ).
      ENDIF.
      lo_input->set_tooltip_fieldname('LOCK_TEXT').
      <lo_column>->set_cell_editor( value =  lo_input ).
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/UIC_NUMMER_2' ) ).
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'BEMERKUNG'.
      lo_input = NEW #( value_fieldname = <lo_column>->get_id( ) ).
      IF wd_this->gv_edit_mode = abap_true.
        lo_input->set_enabled_fieldname( value = 'ENABLED' ).
      ELSE.
        lo_input->set_enabled( value = abap_false ).
      ENDIF.
      lo_input->set_tooltip_fieldname('LOCK_TEXT').
      <lo_column>->set_cell_editor( value =  lo_input ).
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/REMARK' ) ).
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
    ENDIF.
  ENDLOOP.

ENDMETHOD.

METHOD exc_on_cell_bemerkung .
  DATA(ls_frzg_alv)    =  VALUE wd_comp_controller->element_fzg_dispo_alv( ).

  DATA(li_frzg_alv_el) = wd_context->get_child_node( name = wd_this->wdctx_fzg_dispo_alv )->get_element( index = io_param->index ).
  li_frzg_alv_el->get_static_attributes( IMPORTING static_attributes = ls_frzg_alv ).

  DATA(lo_fahrzeug)  = ls_frzg_alv-lo_fahrzeug.
  DATA(lv_bemerkung) = ls_frzg_alv-bemerkung.
  lo_fahrzeug->set_fzg_bemerkung( lv_bemerkung ).
  lo_fahrzeug->save( ).

  li_frzg_alv_el->set_static_attributes( static_attributes = ls_frzg_alv ).
ENDMETHOD.

METHOD exc_on_cell_uicnummer.
  DATA(ls_frzg_alv) =  VALUE wd_comp_controller->element_fzg_dispo_alv( ).
  DATA(lt_frzg_alv) = VALUE wd_this->elements_fzg_dispo_alv( ).

  DATA(li_frzg_alv_el) = wd_context->get_child_node( name = wd_this->wdctx_fzg_dispo_alv )->get_element( index = io_param->index ).
  li_frzg_alv_el->get_static_attributes( IMPORTING static_attributes = ls_frzg_alv ).

  DATA(lo_fahrzeug)   = ls_frzg_alv-lo_fahrzeug.
  DATA(lv_uic_nummer) = ls_frzg_alv-uic_nummer.

  IF lo_fahrzeug IS BOUND.
    lo_fahrzeug->set_status( COND #( WHEN lv_uic_nummer IS INITIAL THEN abap_false ELSE abap_true  ) ).
    lo_fahrzeug->set_uic_nummer( ls_frzg_alv-uic_nummer ).
    lo_fahrzeug->save( ).
  ENDIF.

  DATA(lv_icon) = CONV string( COND #( WHEN ls_frzg_alv-uic_nummer IS NOT INITIAL THEN 'GREEN.PNG'  ELSE 'LIGHT_RED.PNG' ) ).
  ls_frzg_alv-img_source_status = wd_comp_controller->get_path_to_mime( lv_icon ).
  li_frzg_alv_el->set_static_attributes( static_attributes = ls_frzg_alv ).



  wd_context->get_child_node( name = wd_this->wdctx_fzg_dispo_alv )->get_static_attributes_table( IMPORTING table = lt_frzg_alv ).
  LOOP AT lt_frzg_alv ASSIGNING FIELD-SYMBOL(<ls_frzg_alv>).
    lo_fahrzeug   = <ls_frzg_alv>-lo_fahrzeug.
    CHECK lo_fahrzeug->get_uic_nummer( ) <> <ls_frzg_alv>-uic_nummer.
    lv_uic_nummer = <ls_frzg_alv>-uic_nummer.
    lo_fahrzeug->set_status( COND #( WHEN lv_uic_nummer IS INITIAL THEN abap_false ELSE abap_true  ) ).
    lo_fahrzeug->set_uic_nummer( lv_uic_nummer ).
    lo_fahrzeug->save( ).
    lv_icon = COND #( WHEN <ls_frzg_alv>-uic_nummer IS NOT INITIAL THEN 'GREY.PNG'  ELSE 'LIGHT_RED.PNG' ).
    <ls_frzg_alv>-img_source_status = wd_comp_controller->get_path_to_mime( lv_icon ).
  ENDLOOP.
  wd_context->get_child_node( name = wd_this->wdctx_fzg_dispo_alv )->bind_table( EXPORTING new_items = lt_frzg_alv set_initial_elements = abap_true ).
  wd_this->gt_alv_frzg = lt_frzg_alv.


ENDMETHOD.

METHOD filter_frzg_alv_data .
  DATA(lt_alv_fzg)     = VALUE zia_2fz_dispo_alv_t( ).
  DATA(ls_date_nav)    = VALUE wd_this->element_date_navigator( ).
  DATA(ls_prior_sel)   = VALUE wd_this->element_prior_selection( ).
  DATA(lv_dropdown_as) = VALUE string( ).

  IF wd_this->gt_alv_frzg IS INITIAL.
    RETURN.
  ENDIF.

  wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_static_attributes( IMPORTING static_attributes = ls_date_nav ).
  wd_context->get_child_node( name = wd_this->wdctx_arbeitsstellen )->get_lead_selection(
                             )->get_attribute( EXPORTING name  = 'ZARBSTL'  IMPORTING value = lv_dropdown_as ).
  wd_context->get_child_node( name = wd_this->wdctx_prior_selection
                             )->get_static_attributes( IMPORTING static_attributes = ls_prior_sel   ).


  LOOP AT wd_this->gt_alv_frzg ASSIGNING FIELD-SYMBOL(<ls_data>).

    IF lv_dropdown_as <> 999.
      CHECK lv_dropdown_as = <ls_data>-zarbstl.
    ENDIF.
*
    IF ls_date_nav-perimeter = 'GBT'.                                     "<-- check valid only for GBT
      CHECK  <ls_data>-lo_arbeitsstelle IS BOUND.
      DATA(lv_eiz) = <ls_data>-lo_arbeitsstelle->get_data( )-zid_eiz.
      IF lv_eiz = '0010' AND ls_prior_sel-ers <> abap_true OR
         lv_eiz = '0020' AND ls_prior_sel-bia <> abap_true.
        CONTINUE.
      ENDIF.
    ENDIF.

    APPEND <ls_data> TO lt_alv_fzg.
  ENDLOOP.

  wd_this->gt_alv_frzg = lt_alv_fzg.
ENDMETHOD.

METHOD get_supply_type_as_text.
  CONSTANTS lc_separator TYPE string VALUE ';'.
  DATA(lt_string) = VALUE string_t( ).


  DATA(lv_supply_type) = io_arbstl->get_supply_type_as_text( ).
  SPLIT lv_supply_type AT lc_separator INTO TABLE lt_string.
  SORT lt_string.
  DELETE ADJACENT DUPLICATES FROM lt_string.

  "Versorgung(V) --> 'Versorgung'
  IF line_exists( lt_string[ table_line = zif_ia_2_constant=>mc_supply_type-versorgung  ] ).
    rv_data = cl_wd_utilities=>get_otr_text_by_alias('ZIA_2GBT_PG2/SUPPLY').
  ENDIF.

  "Entsorgung(E) --> 'Entsorgung'
  IF line_exists( lt_string[ table_line = zif_ia_2_constant=>mc_supply_type-entsorgung  ] ).
    IF rv_data IS INITIAL.
      rv_data = cl_wd_utilities=>get_otr_text_by_alias('ZIA_2GBT_PG2/DISPOSAL').
    ELSE.
      rv_data = |{ rv_data  };{ cl_wd_utilities=>get_otr_text_by_alias('ZIA_2GBT_PG2/DISPOSAL') }|.
    ENDIF.
  ENDIF.

  "Keine Logistikfahrt(K) --> 'Keine Logistikfahrt'
  IF line_exists( lt_string[ table_line = zif_ia_2_constant=>mc_supply_type-keine_fahrt  ] ).
    IF rv_data IS INITIAL.
      rv_data = cl_wd_utilities=>get_otr_text_by_alias('ZIA_2GBT_PG2/NO_RIDE').
    ELSE.
      rv_data = |{ rv_data  };{ cl_wd_utilities=>get_otr_text_by_alias('ZIA_2GBT_PG2/NO_RIDE') }|.
    ENDIF.
  ENDIF.
ENDMETHOD.

METHOD is_in_frzg_dispo.

  DATA(ls_ui_design) = VALUE wd_this->element_ui_design( ).
  wd_context->get_child_node( name = wd_this->wdctx_ui_design )->get_static_attributes( IMPORTING static_attributes = ls_ui_design ).

  rv_value = COND #( WHEN ls_ui_design-in_fz_dispo = abap_true THEN abap_true ELSE abap_false ).

ENDMETHOD.

METHOD lock_fahrzeuge.

  DATA lv_message_v1 TYPE symsgv.

  LOOP AT wd_this->gt_alv_frzg ASSIGNING FIELD-SYMBOL(<ls_frzg_alv>).
    CHECK <ls_frzg_alv>-lo_fahrzeug IS BOUND.
    TRY.
        CLEAR <ls_frzg_alv>-lock_text.
        <ls_frzg_alv>-lo_fahrzeug->lock( ).
        <ls_frzg_alv>-enabled = abap_true.
      CATCH zcx_ia_2failure INTO DATA(lx_exception).
        DATA(lv_error_flag) = abap_true.
        DATA(lt_bapiret) = lx_exception->gt_bapiret.
    ENDTRY.
  ENDLOOP.

  IF lv_error_flag = abap_true AND lt_bapiret IS NOT INITIAL.
    WRITE wd_this->go_schicht->get_data( )-start_datum DD/MM/YYYY TO lv_message_v1.
    DATA(lv_user_name) = lt_bapiret[ 1 ]-message_v1.
    MESSAGE e072(zia_2_real) INTO DATA(lv_message) WITH lv_message_v1 lv_user_name.
    CLEAR lt_bapiret.
    INSERT VALUE #( type = sy-msgty number = sy-msgno id = sy-msgid message = lv_message message_v1 = sy-msgv1 message_v2 = sy-msgv2 ) INTO lt_bapiret INDEX 1.
    wd_comp_controller->go_message_manager->reset( ).
    wd_comp_controller->go_message_manager->add_bapiret_t( lt_bapiret ).
    wd_comp_controller->go_message_manager->display_messages( ).
  ENDIF.

ENDMETHOD.

METHOD render_frzg_alv.
  DATA lo_alv_model               TYPE REF TO cl_salv_wd_config_table.
  DATA li_ref_interfacecontroller TYPE REF TO iwci_salv_wd_table.
  DATA li_ref_cmp_usage           TYPE REF TO if_wd_component_usage.

  li_ref_cmp_usage = wd_this->wd_cpuse_alv_fahrzeugdaten( ).

  IF li_ref_cmp_usage->has_active_component( ) IS INITIAL.
    li_ref_cmp_usage->create_component( ).
  ENDIF.

  li_ref_interfacecontroller = wd_this->wd_cpifc_alv_fahrzeugdaten( ).
  lo_alv_model = li_ref_interfacecontroller->get_model( ).
  wd_this->config_frzg_alv( io_alv_model = lo_alv_model ).

ENDMETHOD.

METHOD save_column_bemerkung.

  wd_context->get_child_node( name = wd_this->wdctx_fzg_dispo_alv )->get_static_attributes_table( IMPORTING table = wd_this->gt_alv_frzg ).

  TRY.
      ASSIGN wd_this->gt_alv_frzg[ is_mod_cell-index ] TO FIELD-SYMBOL(<ls_alv_frzg>).
    CATCH cx_sy_itab_line_not_found.
      RETURN.
  ENDTRY.

  ASSIGN is_mod_cell-r_value->* TO FIELD-SYMBOL(<lv_value>).
  IF <lv_value> IS ASSIGNED.
    <ls_alv_frzg>-bemerkung = CONV #( <lv_value> ).
    <ls_alv_frzg>-lo_fahrzeug->set_fzg_bemerkung( <ls_alv_frzg>-bemerkung ).
    <ls_alv_frzg>-lo_fahrzeug->save( ).
  ENDIF.

ENDMETHOD.

METHOD save_column_uicnummer.
  wd_context->get_child_node( name = wd_this->wdctx_fzg_dispo_alv )->get_static_attributes_table( IMPORTING table = wd_this->gt_alv_frzg ).

  ">001< + begin
  LOOP AT wd_this->gt_alv_frzg ASSIGNING FIELD-SYMBOL(<ls_alv_frzg>).
    CHECK <ls_alv_frzg>-lo_fahrzeug->get_uic_nummer( ) <> <ls_alv_frzg>-uic_nummer.
    <ls_alv_frzg>-lo_fahrzeug->set_uic_nummer( <ls_alv_frzg>-uic_nummer ).
    <ls_alv_frzg>-lo_fahrzeug->save( ).
    DATA(lv_icon) = CONV string( COND #( WHEN <ls_alv_frzg>-uic_nummer IS NOT INITIAL THEN 'GREEN.PNG' ELSE 'LIGHT_RED.PNG' ) ).
    <ls_alv_frzg>-img_source_status = wd_comp_controller->get_path_to_mime( lv_icon ).
  ENDLOOP.

  wd_context->get_child_node( name = wd_this->wdctx_fzg_dispo_alv )->bind_table( new_items = wd_this->gt_alv_frzg set_initial_elements = abap_true ).

ENDMETHOD.

METHOD unlock_fahrzeuge.

  IF wd_this->gt_alv_frzg IS INITIAL.
    RETURN.
  ENDIF.

  LOOP AT wd_this->gt_alv_frzg ASSIGNING FIELD-SYMBOL(<ls_alv_frzg>).
    <ls_alv_frzg>-lo_fahrzeug->unlock( ).
    <ls_alv_frzg>-lo_fahrzeug->unlock_subobjects( ).
    <ls_alv_frzg>-enabled = abap_false.
  ENDLOOP.

ENDMETHOD.

* +-------------------------------------------------------------------+
* |  event handlers                                                   |
* +-------------------------------------------------------------------+

METHOD on_alv_cell_action .
  wd_context->get_child_node( name = wd_this->wdctx_fzg_dispo_alv )->get_static_attributes_table( IMPORTING table = wd_this->gt_alv_frzg ). ">001< +

  CASE r_param->column.
    WHEN 'UIC_NUMMER'.
      wd_this->exc_on_cell_uicnummer( r_param ).
    WHEN 'BEMERKUNG'.
      wd_this->exc_on_cell_bemerkung( r_param ).
      wd_this->exc_on_cell_uicnummer( r_param ).
    WHEN OTHERS.
      RETURN.
  ENDCASE.

  wd_comp_controller->fire_refresh_markings_evt( iv_start_date = wd_this->go_schicht->get_data( )-start_datum
                                                 iv_end_date   = wd_this->go_schicht->get_data( )-start_datum  ).

ENDMETHOD.

METHOD on_alv_data_check .
  IF NOT wd_this->is_in_frzg_dispo( ).
    RETURN.
  ENDIF.

  CLEAR wd_this->gt_modified_cells.
  wd_this->gt_modified_cells = r_param->t_modified_cells.
ENDMETHOD.

METHOD on_btn_edit .
  wd_this->gv_edit_mode = iv_edit_mode.

  IF wd_this->gv_edit_mode = abap_true.
    IF wd_this->is_in_frzg_dispo( ).
      wd_this->lock_fahrzeuge( ).
    ELSE.
      wd_this->unlock_fahrzeuge( ).
    ENDIF.
  ENDIF.

  IF wd_this->gv_edit_mode = abap_false.
    wd_this->unlock_fahrzeuge( ).
  ENDIF.

  wd_context->get_child_node( name = wd_this->wdctx_fzg_dispo_alv )->bind_table( set_initial_elements = abap_true new_items = wd_this->gt_alv_frzg ).

  wd_this->config_frzg_alv_on_edit( ).
ENDMETHOD.

METHOD on_btn_save.

  IF NOT  wd_this->is_in_frzg_dispo( ).
    RETURN.
  ENDIF.

  LOOP AT wd_this->gt_modified_cells ASSIGNING FIELD-SYMBOL(<ls_mod_cells>).
    CASE <ls_mod_cells>-attribute.
      WHEN 'BEMERKUNG'.
        wd_this->save_column_bemerkung( <ls_mod_cells> ).
      WHEN 'UIC_NUMMER'.
        wd_this->save_column_uicnummer( <ls_mod_cells> ).
      WHEN OTHERS.
        CONTINUE.
    ENDCASE.
  ENDLOOP.

  wd_context->get_child_node( name = wd_this->wdctx_fzg_dispo_alv )->bind_table( new_items = wd_this->gt_alv_frzg set_initial_elements = abap_true ).

ENDMETHOD.

METHOD on_exit_cocpit .
  wd_this->gv_edit_mode = abap_false.
  wd_this->unlock_fahrzeuge( ).
ENDMETHOD.

METHOD on_filter_changed .
  IF NOT  wd_this->is_in_frzg_dispo( ).
    RETURN.
  ENDIF.

  wd_this->unlock_fahrzeuge( ).
  wd_context->get_child_node( name = wd_this->wdctx_fzg_dispo_alv )->invalidate( ).
  wd_context->get_child_node( name = wd_this->wdctx_fzg_dispo_alv )->get_static_attributes_table( IMPORTING table = wd_this->gt_alv_frzg ).
  wd_context->get_child_node( name = wd_this->wdctx_mat_dispo_table )->invalidate( ).

  IF wd_this->gv_edit_mode = abap_true.
    wd_this->lock_fahrzeuge( ).
  ENDIF.

  wd_context->get_child_node( name = wd_this->wdctx_fzg_dispo_alv )->bind_table( set_initial_elements = abap_true new_items = wd_this->gt_alv_frzg ).

ENDMETHOD.

METHOD on_new_schicht_selected .
  wd_this->go_schicht = io_schicht.

  IF  wd_this->is_in_frzg_dispo( ).
    wd_context->get_child_node( name = wd_this->wdctx_fzg_dispo_alv )->invalidate( ).
    wd_context->get_child_node( name = wd_this->wdctx_mat_dispo_table )->invalidate( ).

  ENDIF.

ENDMETHOD.

METHOD on_refresh_dispo.
  DATA(lv_dropdown_as) = VALUE string( ).

  IF NOT wd_this->is_in_frzg_dispo( ).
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

  wd_context->get_child_node( name = wd_this->wdctx_fzg_dispo_alv )->invalidate( ).
  wd_context->get_child_node( name = wd_this->wdctx_fzg_dispo_alv )->get_static_attributes_table( IMPORTING table = wd_this->gt_alv_frzg ).
  wd_context->get_child_node( name = wd_this->wdctx_mat_dispo_table )->invalidate( ).

ENDMETHOD.

METHOD on_to_frzg_dispo .
  wd_this->gv_edit_mode = iv_edit_mode.
  wd_context->get_child_node( name = wd_this->wdctx_fzg_dispo_alv )->invalidate( ).
  wd_context->get_child_node( name = wd_this->wdctx_mat_dispo_table )->invalidate( ).

ENDMETHOD.

* +-------------------------------------------------------------------+
* |  supply methods                                                   |
* +-------------------------------------------------------------------+

METHOD supply_frzg_dispo_alv .
  DATA(ls_alv_dispo)       = VALUE zia_2_fz_dispo_alv_s( ).
  DATA lo_arbeitsstellen_i TYPE REF TO cl_object_collection_iterator.
  DATA lo_fahrzeuge_i      TYPE REF TO cl_object_collection_iterator.


  CLEAR wd_this->gt_alv_frzg.

  IF wd_this->go_schicht IS NOT BOUND.
    node->bind_table( new_items = wd_this->gt_alv_frzg set_initial_elements = abap_true ).
    RETURN.
  ENDIF.

  ">001< + begin
  IF NOT wd_this->check_schicht_filter_gen( EXPORTING io_schicht = wd_this->go_schicht ).
    node->bind_table( new_items = wd_this->gt_alv_frzg set_initial_elements = abap_true ).
    RETURN.
  ENDIF.
  ">001< + end

  lo_arbeitsstellen_i ?= wd_this->go_schicht->get_arbeitsstellen( )->get_values_iterator( ).
  WHILE lo_arbeitsstellen_i->has_next( ) = abap_true.
    CLEAR ls_alv_dispo.
    DATA(lo_arbeitsstelle) = CAST zcl_ia_2wrkplace( lo_arbeitsstellen_i->get_next( ) ).
    lo_fahrzeuge_i   ?= lo_arbeitsstelle->get_fahrzeuge( )->get_values_iterator( ).

    WHILE lo_fahrzeuge_i->has_next( ) = abap_true.
      DATA(lo_fahrzeug) = CAST zcl_ia_2vehicle( lo_fahrzeuge_i->get_next( ) ).
      CHECK abap_false = lo_fahrzeug->is_basis_fz_pneu( ).

      ls_alv_dispo-start_datum     = wd_this->go_schicht->get_data( )-start_datum.
      ls_alv_dispo-zest_txt        = lo_arbeitsstelle->get_sperrabschnitte_as_text( ).
      ls_alv_dispo-supply_type_txt =  wd_this->get_supply_type_as_text( io_arbstl = lo_arbeitsstelle ).   ">002< +

      ls_alv_dispo-zeiz = COND #( WHEN lo_arbeitsstelle->get_data( )-zid_eiz = '0010' THEN 'ER'
                                  WHEN lo_arbeitsstelle->get_data( )-zid_eiz = '0020' THEN 'BIA'  ).

      ls_alv_dispo-zarbstl     = lo_arbeitsstelle->get_data( )-zarbstl.
      ls_alv_dispo-zarbstl_txt = lo_arbeitsstelle->get_text_id( lo_fahrzeug->get_zugangsart( ) ).
      ls_alv_dispo-zkmin       = lo_arbeitsstelle->get_data( )-zkmin.
      ls_alv_dispo-zkmax       = lo_arbeitsstelle->get_data( )-zkmax.
      ls_alv_dispo-zstat_bearb = lo_fahrzeug->get_status( ).

      DATA(lv_icon) = CONV string( COND #( WHEN lo_fahrzeug->get_uic_nummer( ) IS NOT INITIAL THEN 'GREEN.PNG' ELSE 'LIGHT_RED.PNG' ) ).
      ls_alv_dispo-img_source_status = wd_comp_controller->get_path_to_mime( iv_mime = lv_icon ).

      ls_alv_dispo-img_source_fz    = zcl_ia_2utilities2=>get_fahrzeug_img_path( io_fahrzeug        = lo_fahrzeug
                                                                                 iv_incl_spitzkehre = abap_true ).
      ls_alv_dispo-orientierung     = lo_fahrzeug->get_orientierung( iv_incl_spitzkehre = abap_true ).
      ls_alv_dispo-zschicht         = wd_this->go_schicht->get_id( ).
      ls_alv_dispo-fz_beschr        = lo_fahrzeug->get_kurztext( ).
      ls_alv_dispo-fzg_nr           = lo_fahrzeug->get_bezeichnung( ).
      ls_alv_dispo-bemerkung        = lo_fahrzeug->get_fzg_bemerkung( ).
      ls_alv_dispo-fz_modul_beschr  = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/MOCKUP_MODULE_DESCRIPTION' ).
      ls_alv_dispo-tplnr            = lo_fahrzeug->get_uic_nummer( ).
      ls_alv_dispo-uic_nummer       = |{ ls_alv_dispo-tplnr ALPHA = OUT  }|.
      ls_alv_dispo-lo_arbeitsstelle = lo_arbeitsstelle.
      ls_alv_dispo-lo_fahrzeug      = lo_fahrzeug.
      APPEND ls_alv_dispo TO wd_this->gt_alv_frzg.

    ENDWHILE.
  ENDWHILE.

  wd_this->filter_frzg_alv_data( ).
  SORT wd_this->gt_alv_frzg BY fzg_nr.
  node->bind_table( new_items = wd_this->gt_alv_frzg set_initial_elements = abap_true ).

ENDMETHOD.

##NEEDED
METHOD supply_mat_disp_tabl_content .

ENDMETHOD.

endclass.
 