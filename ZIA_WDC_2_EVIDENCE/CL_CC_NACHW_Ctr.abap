class CL_CC_NACHW_Ctr implementation.
 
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

METHOD wddoinit .
  wd_this->gi_cc_mains  = wd_this->get_cc_mains_ctr( ).

ENDMETHOD.

METHOD config_nachw_alv.
  DATA(lt_columns) =      VALUE  salv_wd_t_column_ref( ).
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

    IF <lo_column>->get_id( ) = 'ID'      OR
       <lo_column>->get_id( ) = 'MANDT'   OR
       <lo_column>->get_id( ) = 'ID_MAIN' OR
       <lo_column>->get_id( ) = 'MANDT'.

      <lo_column>->set_visible( value = cl_wd_uielement=>e_visible-none ).
    ENDIF.

    IF <lo_column>->get_id( ) EQ 'ID_NW_TYP'.
      DATA(lo_drdn_by_key) = NEW cl_salv_wd_uie_dropdown_by_key( selected_key_fieldname = 'ID_NW_TYP' ).
      <lo_column>->set_cell_editor( lo_drdn_by_key ).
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

  ENDLOOP.

  io_alv_model->if_salv_wd_table_settings~set_width( value = '100%' ).
  io_alv_model->if_salv_wd_table_settings~set_visible_row_count( value = -1 ).
  io_alv_model->if_salv_wd_table_settings~set_selection_mode( value = cl_wd_table=>e_selection_mode-auto ).

ENDMETHOD.

METHOD render_nachw_alv .

  DATA lo_alv_model                TYPE REF TO cl_salv_wd_config_table.
  DATA li_ref_interfacecontroller  TYPE REF TO iwci_salv_wd_table.
  DATA li_ref_cmp_usage            TYPE REF TO if_wd_component_usage.
  DATA lv_refresh_in TYPE if_salv_wd_table=>s_type_param_refresh_in.



  li_ref_cmp_usage = wd_this->wd_cpuse_alv_nachweise( ).

  IF li_ref_cmp_usage->has_active_component( ) IS INITIAL.
    li_ref_cmp_usage->create_component( ).
  ENDIF.

  li_ref_interfacecontroller = wd_this->wd_cpifc_alv_nachweise( ).
  li_ref_interfacecontroller->refresh( in = lv_refresh_in ).
  lo_alv_model               = li_ref_interfacecontroller->get_model( ).
  wd_this->config_nachw_alv( io_alv_model = lo_alv_model ).
ENDMETHOD.

METHOD show_nw_popup .


  wd_comp_controller->wd_get_api( )->get_window_manager(
                                )->create_window( window_name          = 'W_POPUP_NACHWEIS'
                                                  title                = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/MAINTAIN_CERTIFICATES' )
                                                  message_display_mode = if_wd_window=>co_msg_display_mode_selected
                                                  close_button         = abap_true
                                                  close_in_any_case    = abap_false
                                                  button_kind          = if_wd_window=>co_buttons_yesno
                                                  message_type         = if_wd_window=>co_msg_type_none
                                                  default_button       = if_wd_window=>co_button_ok
                                )->open( ).
ENDMETHOD.

METHOD update_status_icon .

  DATA(ls_main) = VALUE wd_this->element_mc_main( ).


  IF wd_this->gi_ma IS NOT BOUND.
    RETURN.
  ENDIF.

  wd_context->get_child_node( name = wd_this->wdctx_mc_main )->get_static_attributes( IMPORTING static_attributes = ls_main ).
  DATA(li_mains_nd)   = wd_context->get_child_node( name = wd_this->wdctx_mc_mains ).
  DATA(li_mains_el)   = CAST if_wd_context_element( li_mains_nd->get_element( li_mains_nd->get_lead_selection_index( ) ) ).
  ls_main-status_icon = wd_this->gi_cc_mains->get_status_icon( wd_this->gi_ma ).

  li_mains_el->set_static_attributes( static_attributes = ls_main ).

ENDMETHOD.

* +-------------------------------------------------------------------+
* |  event handlers                                                   |
* +-------------------------------------------------------------------+

METHOD on_lead_select_alv.
  DATA(ls_nachweis)  = VALUE wd_this->element_mc_nachweis( ).
  DATA(ls_nachweise) = VALUE wd_this->element_mc_nachweise( ).


  IF wd_context->get_child_node( name = wd_this->wdctx_mc_nachweise )->get_lead_selection( ) IS BOUND.
    wd_context->get_child_node( name = wd_this->wdctx_mc_nachweise )->get_lead_selection( )->get_static_attributes( IMPORTING static_attributes = ls_nachweise ).
    ls_nachweis = CORRESPONDING #( ls_nachweise ).
  ENDIF.

  wd_context->get_child_node( name = wd_this->wdctx_mc_nachweis )->set_static_attributes( static_attributes = ls_nachweis ).

ENDMETHOD.

METHOD on_main_selected .


  wd_this->gi_ma = CAST #( ii_ma ).
  wd_context->get_child_node( name = wd_this->wdctx_mc_nachweise )->invalidate( ).
ENDMETHOD.

METHOD on_remove_nw.
  DATA(ls_nachweise) = VALUE wd_this->element_mc_nachweis( ).
  DATA(lt_nachweise) = VALUE wd_this->elements_mc_nachweise( ).
  DATA(ls_nw_del)    = VALUE zif_ia_2_evidence_ma=>ts_nw_data( ).


  wd_context->get_child_node( name = wd_this->wdctx_mc_nachweise )->get_static_attributes_table( IMPORTING table = lt_nachweise ).
  IF wd_context->get_child_node( name = wd_this->wdctx_mc_nachweise )->get_lead_selection( ) IS BOUND.
    wd_context->get_child_node( name = wd_this->wdctx_mc_nachweise )->get_lead_selection( )->get_static_attributes( IMPORTING static_attributes = ls_nachweise ).
  ENDIF.

  ls_nw_del = CORRESPONDING #( ls_nachweise ).
  IF wd_this->gi_ma IS BOUND.
*    TRY.
    wd_this->gi_ma->save_nw( is_del = ls_nw_del ).
    wd_this->update_status_icon( ).
    DELETE lt_nachweise WHERE id = ls_nachweise-id.
*      CATCH zcx_ia_2_fehler.
*        RETURN.
*    ENDTRY.
  ENDIF.

  wd_context->get_child_node( name = wd_this->wdctx_mc_nachweise )->bind_table( new_items = lt_nachweise set_initial_elements = abap_true ).

ENDMETHOD.

METHOD on_save_nw_add.
  DATA(ls_nachweis)  = VALUE wd_this->element_mc_nachweis( ).
  ##NEEDED DATA(lt_nachweise) = VALUE wd_this->elements_mc_nachweise( ).
  DATA(ls_nw_ins)    = VALUE zif_ia_2_evidence_ma=>ts_nw_data( ).


  wd_context->get_child_node( name = wd_this->wdctx_mc_nachweis )->get_element( )->get_static_attributes( IMPORTING static_attributes = ls_nachweis ).
  wd_context->get_child_node( name = wd_this->wdctx_mc_nachweise )->get_static_attributes_table( IMPORTING table = lt_nachweise ).

  ls_nw_ins = CORRESPONDING #( ls_nachweis ).

  IF wd_this->gi_ma IS BOUND.
*    TRY.
    wd_this->gi_ma->save_nw( is_ins = ls_nw_ins ).
    wd_this->update_status_icon( ).
*      CATCH zcx_ia_2_fehler.
*        RETURN.
*    ENDTRY.
  ENDIF.

  wd_context->get_child_node( name = wd_this->wdctx_mc_nachweise )->invalidate( ).
  wd_context->get_child_node( name = wd_this->wdctx_mc_nachweis )->invalidate( ).

ENDMETHOD.

METHOD on_save_nw_upd.
  DATA(ls_nachweis)  = VALUE wd_this->element_mc_nachweis( ).
  DATA(lt_nachweise) = VALUE wd_this->elements_mc_nachweise( ).
  DATA(ls_nw_upd)    = VALUE zif_ia_2_evidence_ma=>ts_nw_data( ).


  wd_context->get_child_node( name = wd_this->wdctx_mc_nachweis )->get_element( )->get_static_attributes( IMPORTING static_attributes = ls_nachweis ).
  wd_context->get_child_node( name = wd_this->wdctx_mc_nachweise )->get_static_attributes_table( IMPORTING table = lt_nachweise ).

  ls_nw_upd = CORRESPONDING #( ls_nachweis ).
  IF wd_this->gi_ma IS BOUND.
*    TRY.
    wd_this->gi_ma->save_nw( is_upd = ls_nw_upd ).
    wd_this->update_status_icon( ).
    DATA(lv_index) = line_index( lt_nachweise[ id = ls_nachweis-id ] ).
    MODIFY lt_nachweise FROM ls_nachweis INDEX lv_index.
*      CATCH zcx_ia_2_fehler.
*        RETURN.
*    ENDTRY.
  ENDIF.

  wd_context->get_child_node( name = wd_this->wdctx_mc_nachweise )->bind_table( new_items = lt_nachweise set_initial_elements = abap_true ).

  wd_context->get_child_node( name = wd_this->wdctx_mc_nachweise )->invalidate( ).
  wd_context->get_child_node( name = wd_this->wdctx_mc_nachweis )->invalidate( ).
ENDMETHOD.

METHOD on_show_nw_add .

  DATA(ls_nw) = VALUE wd_this->element_mc_nachweis( ).


  wd_context->get_child_node( name = wd_this->wdctx_mc_nachweis )->set_static_attributes( static_attributes = ls_nw ).
  wd_this->show_nw_popup( ).
ENDMETHOD.

METHOD on_show_nw_upd .


  wd_this->show_nw_popup( ).
ENDMETHOD.

METHOD save_nw_nachweise .
  wd_this->gi_ma = CAST #( ii_ma ).
  wd_context->get_child_node( name = wd_this->wdctx_mc_nachweise )->invalidate( ).
ENDMETHOD.

* +-------------------------------------------------------------------+
* |  supply methods                                                   |
* +-------------------------------------------------------------------+

METHOD supply_mains . "#EC NEEDED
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
*  DATA lt_mains TYPE wd_this->Elements_mains.
*  DATA ls_mains LIKE LINE OF lt_mains.
** @TODO compute values
** e.g. call a data providing FuBa
*
** bind all the elements
*  node->bind_table(
*    new_items            =  lt_mains
*    set_initial_elements = abap_true ).
*
ENDMETHOD.

METHOD supply_nachweis .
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
*  DATA ls_nachweis TYPE wd_this->Element_nachweis.
** @TODO compute values
** e.g. call a data providing FuBa

" bind a single element
*  node->bind_structure(
*    new_item             =  ls_nachweis
*    set_initial_elements = abap_true ).
*
  DATA(ls_nachweis)  = VALUE wd_this->element_mc_nachweis( ).
  DATA(ls_nachweise) = VALUE wd_this->element_mc_nachweise( ).




  IF wd_context->get_child_node( name = wd_this->wdctx_mc_nachweise )->get_lead_selection( ) IS BOUND.
    wd_context->get_child_node( name = wd_this->wdctx_mc_nachweise )->get_lead_selection( )->get_static_attributes( IMPORTING static_attributes = ls_nachweise ).
    ls_nachweis = CORRESPONDING #( ls_nachweise ).
  ENDIF.

  node->bind_structure( new_item = ls_nachweis set_initial_elements = abap_true ).



ENDMETHOD.

METHOD supply_nachweise .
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
*  DATA lt_nachweise TYPE wd_this->Elements_nachweise.
*  DATA ls_nachweise LIKE LINE OF lt_nachweise.
** @TODO compute values
** e.g. call a data providing FuBa
*
** bind all the elements
*  node->bind_table(
*    new_items            =  lt_nachweise
*    set_initial_elements = abap_true ).
*
  DATA(lt_nachweise) = VALUE wd_this->elements_mc_nachweise( ).
  DATA(ls_main)      = VALUE wd_this->element_mc_main( ).


  IF wd_this->gi_ma IS NOT BOUND.
    wd_context->get_child_node( name = wd_this->wdctx_mc_main )->get_static_attributes( IMPORTING static_attributes = ls_main ).
    wd_this->gi_ma = zcl_ia_2evidence_ma_fact=>get_mitarbeiter( EXPORTING iv_key = CONV #( ls_main-uname ) ).
  ENDIF.

  IF wd_this->gi_ma IS BOUND.
    DATA(lt_nw) = wd_this->gi_ma->get_nw( abap_true ).
    LOOP AT lt_nw ASSIGNING FIELD-SYMBOL(<ls_nw>).
      APPEND INITIAL LINE TO lt_nachweise ASSIGNING FIELD-SYMBOL(<ls_nachweise>).
      <ls_nachweise>       = CORRESPONDING #( <ls_nw> ).
      <ls_nachweise>-uname = wd_this->gi_ma->get_key( ).
    ENDLOOP.

  ENDIF.

  SORT lt_nachweise BY id_nw_typ ASCENDING endda DESCENDING.
  node->bind_table( new_items = lt_nachweise set_initial_elements = abap_true ).
ENDMETHOD.

endclass.
 