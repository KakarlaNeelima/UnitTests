class CL_V_MAIN_Ctr implementation.
 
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

METHOD wddoexit . "#EC NEEDED
ENDMETHOD.

METHOD wddoinit .

  wd_this->gi_cc_mains  = wd_this->get_cc_mains_ctr( ).
  wd_this->gi_cc_nachw  = wd_this->get_cc_nachw_ctr( ).

  wd_this->gi_cc_mains->render_mains_alv( ).
  wd_this->gi_cc_nachw->render_nachw_alv( ).
ENDMETHOD.

METHOD wddomodifyview . "#EC NEEDED
*  DATA lo_value TYPE REF TO cl_salv_wd_config_table.
*  DATA li_ref_interfacecontroller  TYPE REF TO iwci_salv_wd_table.
*  lo_value = li_ref_interfacecontroller->get_model(
*  ).
ENDMETHOD.

METHOD wddooncontextmenu . "#EC NEEDED
ENDMETHOD.

METHOD check_mandatory_fields .

  rv_valid = abap_true.

  IF wd_comp_controller->get_edit_mode( ) = abap_false.
    RETURN.
  ENDIF.

  DATA(lv_event_id) = io_event->get_string( EXPORTING name = 'ID' ).

  IF lv_event_id = 'BTN_MAIN_UPDATE'.
    cl_wd_dynamic_tool=>check_mandatory_attr_on_view(
      EXPORTING view_controller  = wd_this->wd_get_api( )
                display_messages = abap_true
      IMPORTING messages         = DATA(lt_msg)
    ).
  ENDIF.

  rv_valid = COND #( WHEN lt_msg IS INITIAL THEN abap_true ELSE abap_false ).
ENDMETHOD.

* +-------------------------------------------------------------------+
* |  event handlers                                                   |
* +-------------------------------------------------------------------+

METHOD onactionprocess_event .


  IF abap_true = wd_this->check_mandatory_fields( wdevent ).
    wd_comp_controller->zia_2pe_main( wdevent ).
  ENDIF.

ENDMETHOD.

endclass.
 