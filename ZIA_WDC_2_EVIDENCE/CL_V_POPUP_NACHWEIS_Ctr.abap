class CL_V_POPUP_NACHWEIS_Ctr implementation.
 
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

METHOD wddoafteraction . "#EC NEEDED

ENDMETHOD.

METHOD wddobeforeaction . "#EC NEEDED
*  data lo_api_controller type ref to if_wd_view_controller.
*  data lo_action         type ref to if_wd_action.

*  lo_api_controller = wd_this->wd_get_api( ).
*  lo_action = lo_api_controller->get_current_action( ).

*  if lo_action is bound.
*    case lo_action->name.
*      when '...'.

*    endcase.
*  endif.
ENDMETHOD.

METHOD wddoexit .
  wd_context->get_child_node( name = wd_this->wdctx_mc_nachweis )->invalidate( ).
ENDMETHOD.

METHOD wddoinit .
  wd_this->wd_get_api( )->get_embedding_window( )->subscribe_to_button_event(
    EXPORTING
      button            = if_wd_window=>co_button_yes
      button_text       = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/SAVE' )
      action_name       = wd_this->get_save_act( )->name
      action_view       = wd_this->wd_get_api( )
      is_default_button = abap_true
  ).

  wd_this->wd_get_api( )->get_embedding_window( )->subscribe_to_button_event(
    EXPORTING
      button            = if_wd_window=>co_button_no
      button_text       = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/CANCEL' )
      action_name       = wd_this->get_cancel_act( )->name
      action_view       = wd_this->wd_get_api( )
  ).
ENDMETHOD.

METHOD wddomodifyview . "#EC NEEDED

ENDMETHOD.

METHOD wddooncontextmenu . "#EC NEEDED
ENDMETHOD.

METHOD check_mandatory_fields .


  cl_wd_dynamic_tool=>check_mandatory_attr_on_view(
  EXPORTING view_controller  = wd_this->wd_get_api( )
            display_messages = abap_true
  IMPORTING messages         = DATA(lt_msg) ).

  rv_valid = COND #( WHEN lt_msg IS INITIAL THEN abap_true ELSE abap_false ).
ENDMETHOD.

* +-------------------------------------------------------------------+
* |  event handlers                                                   |
* +-------------------------------------------------------------------+

METHOD onactioncancel .

  wd_this->wd_get_api( )->get_embedding_window( )->close( ).
ENDMETHOD.

METHOD onactionprocess_event .
  wd_comp_controller->zia_2pe_main( wdevent ).
ENDMETHOD.

METHOD onactionsave .

  CONSTANTS lc_parameter_name  TYPE sstring VALUE 'ZCUST_ACTION'.
  DATA(lt_parameters)   = VALUE wdr_event_parameter_list( ).
  DATA(ls_nachweis)     = VALUE wd_this->element_mc_nachweis( ).


  IF abap_false = wd_this->check_mandatory_fields( ).
    RETURN.
  ENDIF.

  IF wd_comp_controller->go_curr_event IS NOT BOUND.
    RETURN.
  ENDIF.

  wd_context->get_child_node( name = wd_this->wdctx_mc_nachweis )->get_static_attributes( IMPORTING static_attributes = ls_nachweis ).
  IF ls_nachweis-begda > ls_nachweis-endda.
    wd_this->wd_get_api( )->get_message_manager(
                         )->report_message( message_text = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/ERROR_DATE' ) ).
    RETURN.
  ENDIF.

  CASE wd_comp_controller->go_curr_event->get_string( EXPORTING name = 'ID' ).
    WHEN 'BTN_SHOW_NW_ADD'.
      DATA(lv_action_name) = wd_this->get_save_nw_add_act( )->name.
    WHEN 'BTN_SHOW_NW_UPD'.
      lv_action_name = wd_this->get_save_nw_upd_act( )->name.
    WHEN OTHERS.
      RETURN.
  ENDCASE.

  INSERT VALUE #( name = lc_parameter_name ) INTO TABLE lt_parameters REFERENCE INTO DATA(ld_parameter).
  ld_parameter->value = NEW sstring( lv_action_name ).
  DATA(lo_new_event) = zcl_ia_2utils_wd_a=>copy_wd_event( EXPORTING io_wdevent = wdevent it_parameters = lt_parameters ).

  wd_comp_controller->zia_2pe_main( lo_new_event ).
  wd_this->wd_get_api( )->get_embedding_window( )->close( ).

ENDMETHOD.

METHOD onactionsave_nw_add .
  RETURN.
ENDMETHOD.

METHOD onactionsave_nw_upd .
  RETURN.
ENDMETHOD.

endclass.
 