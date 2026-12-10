class CL_COMPONENTCONTROLLER_Ctr implementation.
 
*=======================
method 
Constructor. "#EC NEEDED
*=======================
" Do NOT modify the Constructor, any changes will not be saved !
 
  Me->Wd_This =    Wd_This.
  Me->Wd_Context = Wd_Context.
endmethod.
 
* +-------------------------------------------------------------------+
* |  general methods                                                  |
* +-------------------------------------------------------------------+

METHOD wddoapplicationstatechange . "#EC NEEDED
ENDMETHOD.

METHOD wddobeforenavigation . "#EC NEEDED
ENDMETHOD.

METHOD wddoexit . "#EC NEEDED
ENDMETHOD.

METHOD wddoinit .

  wd_this->gi_cc_mains  = wd_this->get_cc_mains_ctr( ).
  wd_this->gi_cc_nachw  = wd_this->get_cc_nachw_ctr( ).
  wd_this->gi_cc_extern = wd_this->get_cc_extern_ctr( ).
  wd_this->go_message_manager = zcl_ia_2message_manager=>get_instance( ).
*  wd_this->go_message_manager->set_wd_message_manager( ii_message_manager =  wd_this->wd_get_api( )->get_message_manager( ) ).
  wd_this->set_init_data( ).

ENDMETHOD.

METHOD wddopostprocessing . "#EC NEEDED
ENDMETHOD.

METHOD add_change_nachweis . "#EC NEEDED



ENDMETHOD.

METHOD exc_on_btn_add_extern .

  wd_this->fire_show_add_extern_evt( ).

ENDMETHOD.

METHOD exc_on_btn_main_edit .

  wd_this->gv_edit_mode = COND #( WHEN wd_this->gv_edit_mode = abap_true THEN abap_false ELSE abap_true ).
  wd_this->set_ui_visibility( wd_this->gv_edit_mode ).
  wd_this->fire_edit_main_evt( wd_this->gv_edit_mode ).

ENDMETHOD.

METHOD exc_on_btn_main_update .

  wd_this->fire_update_main_evt( ).

ENDMETHOD.

METHOD exc_on_btn_remove_nw .

  wd_this->fire_remove_nw_evt( ).
  wd_this->set_ui_visibility( wd_this->gv_edit_mode ).

ENDMETHOD.

METHOD exc_on_btn_save_extern .

  wd_this->fire_save_add_extern_evt( ).

ENDMETHOD.

METHOD exc_on_btn_save_nw_add .

  wd_this->fire_save_nw_add_evt( ).
  wd_this->set_ui_visibility( wd_this->gv_edit_mode ).

ENDMETHOD.

METHOD exc_on_btn_save_nw_upd .

  wd_this->fire_save_nw_upd_evt( ).
  wd_this->set_ui_visibility( wd_this->gv_edit_mode ).

ENDMETHOD.

METHOD exc_on_btn_show_nw_add .

  wd_this->set_current_event( io_event ).
  wd_this->fire_show_nw_add_evt( ).

ENDMETHOD.

METHOD exc_on_btn_show_nw_upd .

  wd_this->set_current_event( io_event ).
  wd_this->fire_show_nw_upd_evt( ).

ENDMETHOD.

METHOD exc_on_btn_update_from_bp .

  wd_this->fire_update_from_bp_evt( ).

ENDMETHOD.

METHOD get_edit_mode .


  rv_edit_mode = wd_this->gv_edit_mode.

ENDMETHOD.

METHOD get_mains .

  rt_mains = wd_this->gi_cc_mains->get_mains( ).

ENDMETHOD.

METHOD popup_nachweis .

  wd_this->wd_get_api( )->get_window_manager( )->create_window( window_name            = 'W_POPUP_NACHWEIS'
                                                                title                  = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/MAINTAIN_CERTIFICATES' )
                                                                message_display_mode   = if_wd_window=>co_msg_display_mode_selected
                                                                close_button           = abap_true
                                                                close_in_any_case      = abap_false
                                                                button_kind            = if_wd_window=>co_buttons_yesno
                                                                message_type           = if_wd_window=>co_msg_type_none
                                                                default_button         = if_wd_window=>co_button_ok )->open( ).

ENDMETHOD.

METHOD remove_nachweis . "#EC NEEDED
ENDMETHOD.

METHOD set_current_event .

  IF io_event IS BOUND.
*    WD_THIS->MO_CURR_EVENT =
    wd_this->go_curr_event = zcl_ia_2utils_wd_a=>copy_wd_event( io_event ).
  ELSE.
    CLEAR wd_this->go_curr_event.
  ENDIF.

ENDMETHOD.

METHOD set_init_data .

  wd_this->gv_edit_mode = abap_true.
  wd_this->set_ui_visibility( wd_this->gv_edit_mode ).

ENDMETHOD.

METHOD set_new_extern .

  CLEAR: wd_this->gs_new_extern.
  wd_this->gs_new_extern = is_new_extern.

ENDMETHOD.

METHOD set_ui_visibility .

  DATA(ls_ui_visibility) = VALUE wd_this->element_ui_visibility( ).


  IF wd_this->gi_ma IS BOUND.
    CASE wd_this->gi_ma->get_origin( ).
      WHEN zif_ia_2_evidence_ma=>mc_origin_ext.
        wd_this->set_ui_visibility_ext( iv_edit_mode ).
      WHEN zif_ia_2_evidence_ma=>mc_origin_int.
        wd_this->set_ui_visibility_int( ).
      WHEN OTHERS.
        RETURN.
    ENDCASE.
  ENDIF.

  wd_context->get_child_node( name = wd_this->wdctx_ui_visibility )->get_static_attributes( IMPORTING static_attributes = ls_ui_visibility ).
  ls_ui_visibility-icon_main_btn_edit = COND #( WHEN iv_edit_mode = abap_true THEN '~Icon/Edit' ELSE '~Icon/Display' ).
  ls_ui_visibility-as_btn_label = COND #( WHEN ls_ui_visibility-icon_main_btn_edit = '~Icon/Display'
                                          THEN cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/DISPLAY' )
                                          ELSE cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/EDIT' ) ).
  IF wd_this->gi_ma IS BOUND.
    DATA(lt_nw) = wd_this->gi_ma->get_nw( abap_true ).
    ls_ui_visibility-enabl_btn_upd_nw = COND #( WHEN lt_nw IS INITIAL THEN abap_false ELSE abap_true ).
  ENDIF.

  wd_context->get_child_node( name = wd_this->wdctx_ui_visibility )->set_static_attributes( static_attributes = ls_ui_visibility ).

ENDMETHOD.

METHOD set_ui_visibility_ext .

  DATA(ls_ui_visibility) = VALUE wd_this->element_ui_visibility( ).


  wd_context->get_child_node( name = wd_this->wdctx_ui_visibility )->get_static_attributes( IMPORTING static_attributes = ls_ui_visibility ).
*
*  ls_ui_visibility-read_only_main           = COND #( WHEN iv_edit_mode = abap_true THEN abap_false ELSE abap_true ).
*  ls_ui_visibility-enabled_main             = COND #( WHEN iv_edit_mode = abap_true THEN abap_true  ELSE abap_false ).
*  ls_ui_visibility-vis_main_btn_akt         = 02 .
*  ls_ui_visibility-vis_main_email           = 02 .
*  ls_ui_visibility-vis_main_loevm           = 02.
*  ls_ui_visibility-enabl_main_btn_edit      = abap_true.

  ls_ui_visibility-read_only_main           = COND #( WHEN iv_edit_mode = abap_true THEN abap_true ELSE abap_false ).
  ls_ui_visibility-enabled_main             = COND #( WHEN iv_edit_mode = abap_true THEN abap_false  ELSE abap_true ).
  ls_ui_visibility-vis_main_btn_akt         = 02 .
  ls_ui_visibility-vis_main_email           = 02 .
  ls_ui_visibility-vis_main_loevm           = 02.
  ls_ui_visibility-enabl_main_btn_edit      = abap_true.

  wd_context->get_child_node( name = wd_this->wdctx_ui_visibility )->set_static_attributes( static_attributes = ls_ui_visibility ).


ENDMETHOD.

METHOD set_ui_visibility_int .

  DATA(ls_ui_visibility) = VALUE wd_this->element_ui_visibility( ).


  wd_context->get_child_node( name = wd_this->wdctx_ui_visibility )->get_static_attributes( IMPORTING static_attributes = ls_ui_visibility ).

  ls_ui_visibility-read_only_main           = abap_true.
  ls_ui_visibility-enabl_main_btn_edit      = abap_false.
  ls_ui_visibility-enabled_main             = abap_false.

  ls_ui_visibility-vis_main_btn_akt         = 01.
  ls_ui_visibility-vis_main_email           = 01.
  ls_ui_visibility-vis_main_loevm           = 01.

  wd_context->get_child_node( name = wd_this->wdctx_ui_visibility )->set_static_attributes( static_attributes = ls_ui_visibility ).


ENDMETHOD.

METHOD zia_2pe_main .


  DATA(lv_event_name) = io_event->get_name( ).
  CASE lv_event_name.
    WHEN 'ON_ACTION'.
      CASE io_event->get_string( EXPORTING name = 'ID' ).
        WHEN 'BTN_SHOW_ADD_EXTERN'.
          wd_this->exc_on_btn_add_extern( io_event ).
        WHEN 'BTN_MAIN_EDIT'.
          wd_this->exc_on_btn_main_edit( io_event ).
        WHEN 'BTN_MAIN_UPDATE'.
          wd_this->exc_on_btn_main_update( io_event ).
        WHEN 'BTN_SHOW_NW_ADD'.
          wd_this->exc_on_btn_show_nw_add( io_event ).
        WHEN 'BTN_SHOW_NW_UPD'.
          wd_this->exc_on_btn_show_nw_upd( io_event ).
        WHEN 'BTN_REMOVE_NW'.
          wd_this->exc_on_btn_remove_nw( io_event ).
        WHEN OTHERS.
          RETURN.
      ENDCASE.
    WHEN OTHERS.
      CASE io_event->get_string( EXPORTING name = 'ZCUST_ACTION' ).
        WHEN 'SAVE_ADD_EXTERN'.
          wd_this->exc_on_btn_save_extern( io_event ).
        WHEN 'SAVE_NW_ADD'.
          wd_this->exc_on_btn_save_nw_add( ).
        WHEN 'SAVE_NW_UPD'.
          wd_this->exc_on_btn_save_nw_upd( ).
        WHEN OTHERS.
          RETURN.
      ENDCASE.
  ENDCASE.

ENDMETHOD.

* +-------------------------------------------------------------------+
* |  event handlers                                                   |
* +-------------------------------------------------------------------+

METHOD on_main_locked .

  wd_this->set_ui_visibility( iv_locked ).

ENDMETHOD.

METHOD on_main_selected .

  wd_this->gi_ma = CAST #( ii_ma ) .
  wd_this->set_ui_visibility( wd_this->gv_edit_mode ).
  wd_this->fire_edit_main_evt( wd_this->gv_edit_mode ).

ENDMETHOD.

endclass.
 