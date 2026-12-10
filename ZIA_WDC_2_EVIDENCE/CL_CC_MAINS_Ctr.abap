class CL_CC_MAINS_Ctr implementation.
 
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

METHOD wddoexit . "#EC NEEDED
ENDMETHOD.

METHOD wddoinit . "#EC NEEDED
ENDMETHOD.

METHOD config_mains_alv.
  DATA(lt_columns)     =  VALUE salv_wd_t_column_ref( ).
  DATA li_column_settings TYPE REF TO if_salv_wd_column_settings.


  li_column_settings ?= io_alv_model.
  lt_columns = li_column_settings->get_columns( ).

  io_alv_model->if_salv_wd_table_settings~set_selection_mode( value = cl_wd_table=>e_selection_mode-auto ).
  io_alv_model->if_salv_wd_std_functions~set_edit_append_row_allowed( value = abap_false ).
  io_alv_model->if_salv_wd_std_functions~set_edit_check_available( value = abap_false ).

  io_alv_model->if_salv_wd_std_functions~set_view_list_allowed( value = abap_false ).
  io_alv_model->if_salv_wd_std_functions~set_export_allowed( value = abap_false ).
  io_alv_model->if_salv_wd_std_functions~set_pdf_allowed( value = abap_false ).
  io_alv_model->if_salv_wd_std_functions~set_dialog_settings_allowed( value = abap_false ).


  LOOP AT lt_columns ASSIGNING  FIELD-SYMBOL(<ls_column>).
    ASSIGN <ls_column>-r_column TO FIELD-SYMBOL(<lo_column>).

    IF <lo_column>->get_id( ) = 'ID_EXTERN' OR
       <lo_column>->get_id( ) = 'GBDAT'     OR
       <lo_column>->get_id( ) = 'MANDT'     OR
       <lo_column>->get_id( ) = 'EMAIL'     OR
       <lo_column>->get_id( ) = 'STATUS_TOOLTIP'.

      <lo_column>->set_visible( value = cl_wd_uielement=>e_visible-none ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'FIRMA'.
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/COMPANY' ) ).
      <lo_column>->r_header->set_tooltip( value = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/COMPANY' ) ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'VORNAME'.
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/FIRST_NAME' ) ).
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'NACHNAME'.
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/LAST_NAME' ) ).
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'TELEFONNUMMER'.
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/MOBILE_NUMBER' ) ).
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'SPRAS'.
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/LANGUAGE' ) ).
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
      <lo_column>->r_header->set_tooltip( value = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/LANGUAGE' ) ).
    ENDIF.

*--> Begin Insert >001<
    IF <lo_column>->get_id( ) EQ 'ANZL_4WOCHEN'.
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/NUMBER_4WEEKS' ) ).
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
      <lo_column>->r_header->set_tooltip( value = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/NUMBER_4WEEKS' ) ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'ANZL_JAHR'.
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/NUMBER_YEAR' ) ).
      <lo_column>->r_header->set_prop_ddic_binding_field( EXPORTING value = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
      <lo_column>->r_header->set_tooltip( value = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/NUMBER_YEAR' ) ).
    ENDIF.
*--> End Insert >001<

    IF  <lo_column>->get_id( ) EQ 'LOEVM'.
      DATA(lo_cb_loevm) = NEW cl_salv_wd_uie_checkbox( checked_fieldname = <lo_column>->get_id( ) ).
      lo_cb_loevm->set_enabled( abap_false ).
      <lo_column>->set_cell_editor( value = lo_cb_loevm ).
      <lo_column>->set_h_align( value = cl_wd_table_column=>e_h_align-center ).
      <lo_column>->r_header->set_ddic_binding_field( if_salv_wd_c_column_settings=>ddic_bind_none ).
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/LOEVM' ) ). "Change >001<
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'STATUS_ICON'.
      <lo_column>->r_header->set_ddic_binding_field( if_salv_wd_c_column_settings=>ddic_bind_none ).
      <lo_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/NW_STATUS' ) ).
      <lo_column>->r_header->set_tooltip( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/NW_STATUS_TT' ) ).

      DATA(lo_lta_status) = NEW cl_salv_wd_uie_link_to_action( ).
      lo_lta_status->set_image_source_fieldname( 'STATUS_ICON' ).
      lo_lta_status->set_tooltip_fieldname( 'STATUS_TOOLTIP' ).
      <lo_column>->set_cell_editor( lo_lta_status ).
    ENDIF.

  ENDLOOP.

  io_alv_model->if_salv_wd_table_settings~set_width( value = '100%' ).
  io_alv_model->if_salv_wd_table_settings~set_visible_row_count( value = 37 ).
  io_alv_model->if_salv_wd_table_settings~set_selection_mode( value = cl_wd_table=>e_selection_mode-auto ).

ENDMETHOD.

METHOD get_mains .

  DATA(lt_mains) = VALUE wd_this->elements_mc_mains( ).

  wd_context->get_child_node( name = wd_this->wdctx_mc_mains )->get_static_attributes_table( IMPORTING table = lt_mains ).

  rt_mains = CORRESPONDING #( lt_mains MAPPING id = id_extern ).
ENDMETHOD.

METHOD get_status_icon .

  IF ii_ma IS NOT BOUND.
    RETURN.
  ENDIF.

  DATA(lv_status) = ii_ma->get_nw_status( ).
  rv_icon = COND #( WHEN lv_status = zif_ia_2_evidence_ma=>mc_nw_status-ok      THEN 'ICON_GREEN_LIGHT'
                    WHEN lv_status = zif_ia_2_evidence_ma=>mc_nw_status-warning THEN 'ICON_YELLOW_LIGHT'
                    WHEN lv_status = zif_ia_2_evidence_ma=>mc_nw_status-error   THEN 'ICON_RED_LIGHT' ).

ENDMETHOD.

METHOD render_mains_alv.
  DATA lo_alv_model                TYPE REF TO cl_salv_wd_config_table.
  DATA li_ref_interfacecontroller  TYPE REF TO iwci_salv_wd_table.
  DATA li_ref_cmp_usage            TYPE REF TO if_wd_component_usage.


  li_ref_cmp_usage = wd_this->wd_cpuse_alv_mains( ).

  IF li_ref_cmp_usage->has_active_component( ) IS INITIAL.
    li_ref_cmp_usage->create_component( ).
  ENDIF.

  li_ref_interfacecontroller = wd_this->wd_cpifc_alv_mains( ).
  lo_alv_model               = li_ref_interfacecontroller->get_model( ).
  wd_this->config_mains_alv( io_alv_model = lo_alv_model ).

ENDMETHOD.

* +-------------------------------------------------------------------+
* |  event handlers                                                   |
* +-------------------------------------------------------------------+

METHOD on_edit_main.

  IF wd_this->gi_ma IS NOT BOUND.
    RETURN.
  ENDIF.

  IF iv_edit_mode = abap_true.
    TRY.
        wd_this->gi_ma->lock( ).
      CATCH zcx_ia_2failure.
        wd_comp_controller->go_message_manager->display_sys_message( ).
        wd_this->fire_main_locked_evt( abap_false ).
    ENDTRY.
  ELSE.
    wd_this->gi_ma->unclock( ).
  ENDIF.

ENDMETHOD.

METHOD on_lead_select_alv.
  DATA(ls_mains) = VALUE wd_this->element_mc_mains( ).
  DATA(ls_main)  = VALUE wd_this->element_mc_main( ).

  IF wd_this->gi_ma IS BOUND.     "unclock the previous one
    wd_this->gi_ma->unclock( ).
  ENDIF.

  IF wd_context->get_child_node( name = wd_this->wdctx_mc_mains )->get_lead_selection( ) IS BOUND.
    wd_context->get_child_node( name = wd_this->wdctx_mc_mains )->get_lead_selection( )->get_static_attributes( IMPORTING static_attributes = ls_mains ).
    ls_main = CORRESPONDING #( ls_mains ).
  ENDIF.
   wd_context->get_child_node( name = wd_this->wdctx_mc_main )->set_static_attributes( static_attributes = ls_main ).
  wd_this->gi_ma = zcl_ia_2evidence_ma_fact=>get_mitarbeiter( EXPORTING iv_key = CONV #( ls_mains-uname ) ).
  wd_this->fire_main_selected_evt( wd_this->gi_ma ).

ENDMETHOD.

METHOD on_new_extern_created.
  DATA(lt_mains) = VALUE wd_this->elements_mc_mains( ).
  DATA(ls_mains) = VALUE wd_this->element_mc_mains( ).
  ##NEEDED DATA(ls_main)  = VALUE wd_this->element_mc_main( ).
*
*
*  IF wd_this->gi_ma IS BOUND.     "UNCLOCK THE PREVIOUS ONE
*    wd_this->gi_ma->unclock( ).
*  ENDIF.

  wd_this->gi_ma = CAST #( ii_ma ) .

  wd_context->get_child_node( name = wd_this->wdctx_mc_mains )->get_static_attributes_table( IMPORTING table = lt_mains ).

  ls_mains-uname         = ii_ma->get_key( ).
  ls_mains-vorname       = ii_ma->get_data( )-vorname.
  ls_mains-nachname      = ii_ma->get_data( )-nachname.
  ls_mains-firma         = ii_ma->get_data( )-firma.
  ls_mains-telefonnummer = ii_ma->get_data( )-telefonnummer.
  ls_mains-spras         = ii_ma->get_data( )-spras.
  ls_mains-gbdat         = ii_ma->get_data( )-gbdat.
  ls_mains-email         = ii_ma->get_data( )-email.
  ls_mains-loevm         = ii_ma->get_data( )-loevm.
  ls_mains-status_icon   = wd_this->get_status_icon( ii_ma ).
  INSERT ls_mains INTO lt_mains INDEX 1.

  wd_context->get_child_node( name = wd_this->wdctx_mc_main  )->set_static_attributes( static_attributes = ls_mains ).
  wd_context->get_child_node( name = wd_this->wdctx_mc_mains )->bind_table( new_items = lt_mains set_initial_elements = abap_true ).
  wd_context->get_child_node( name = wd_this->wdctx_mc_mains )->set_lead_selection_index( index = 1 ).

ENDMETHOD.

METHOD on_update_main.
  DATA(ls_main) = VALUE wd_this->element_mc_main( ).
  DATA(ls_ma)   = VALUE ZIA_2_EVIDENCE_MA_S( ).


  wd_context->get_child_node( name = wd_this->wdctx_mc_main )->get_static_attributes( IMPORTING static_attributes = ls_main ).
  DATA(li_mains_nd) = wd_context->get_child_node( name = wd_this->wdctx_mc_mains ).
  DATA(li_mains_el) = CAST if_wd_context_element( li_mains_nd->get_element( li_mains_nd->get_lead_selection_index( ) ) ).

  ls_ma = CORRESPONDING #( ls_main ).

  wd_this->gi_ma->set_data( is_data = ls_ma ).
  wd_this->gi_ma->save( ).
  li_mains_el->set_static_attributes( static_attributes = ls_main ).

ENDMETHOD.

* +-------------------------------------------------------------------+
* |  supply methods                                                   |
* +-------------------------------------------------------------------+

METHOD supply_main .
  DATA(ls_main)  = VALUE wd_this->element_mc_main( ).
  DATA(ls_mains) = VALUE wd_this->element_mc_mains( ).


  IF wd_context->get_child_node( name = wd_this->wdctx_mc_mains )->get_lead_selection( ) IS BOUND.
    wd_context->get_child_node( name = wd_this->wdctx_mc_mains )->get_lead_selection( )->get_static_attributes( IMPORTING static_attributes = ls_mains ).
    ls_main = CORRESPONDING #( ls_mains ).
    wd_this->gi_ma = zcl_ia_2evidence_ma_fact=>get_mitarbeiter( EXPORTING iv_key = CONV #( ls_mains-uname ) ).
    wd_this->fire_main_selected_evt( ii_ma = wd_this->gi_ma ).
  ELSE.
    ls_main-uname = ''.
  ENDIF.

  node->bind_structure( new_item = ls_main set_initial_elements = abap_true ).

ENDMETHOD.

METHOD supply_mains .
  DATA lo_mitarbeiters   TYPE REF TO cl_object_map.
  DATA lo_mitarbeiters_i TYPE REF TO cl_object_collection_iterator.
  DATA lt_mains          TYPE wd_this->elements_mc_mains.

  lo_mitarbeiters   = zcl_ia_2evidence_ma_fact=>get_mitarbeiters( iv_new = abap_true ) .
  lo_mitarbeiters_i = CAST #( lo_mitarbeiters->get_values_iterator( ) ).

  WHILE lo_mitarbeiters_i->has_next( ) = abap_true.
    DATA(li_ma) = CAST zif_ia_2_evidence_ma( lo_mitarbeiters_i->get_next( ) ).
    APPEND INITIAL LINE TO lt_mains ASSIGNING FIELD-SYMBOL(<ls_mains>).
    <ls_mains>-uname         = li_ma->get_key( ).
    <ls_mains>-id_extern     = li_ma->get_data( )-id. "+>001<
    <ls_mains>-vorname       = li_ma->get_data( )-vorname.
    <ls_mains>-nachname      = li_ma->get_data( )-nachname.
    <ls_mains>-firma         = li_ma->get_data( )-firma.
    <ls_mains>-telefonnummer = li_ma->get_data( )-telefonnummer.
    <ls_mains>-spras         = li_ma->get_data( )-spras.
    <ls_mains>-gbdat         = li_ma->get_data( )-gbdat.
    <ls_mains>-loevm         = li_ma->get_data( )-loevm.
    <ls_mains>-email         = li_ma->get_data( )-email.
    <ls_mains>-status_icon   = wd_this->get_status_icon( li_ma ).
*--> Begin Insert >001<
    <ls_mains>-anzl_4wochen =  li_ma->get_data( )-anzl_4wochen.
    <ls_mains>-anzl_jahr     = li_ma->get_data( )-anzl_jahr.
*--> End Insert >001<

  ENDWHILE.


  IF lt_mains IS INITIAL.
    lt_mains = VALUE #( ( uname = '' ) ).
  ENDIF.

  node->bind_table( EXPORTING new_items = lt_mains  set_initial_elements = abap_true ).

ENDMETHOD.

endclass.
 