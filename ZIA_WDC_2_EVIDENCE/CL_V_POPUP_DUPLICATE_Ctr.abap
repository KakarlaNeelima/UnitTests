class CL_V_POPUP_DUPLICATE_Ctr implementation.
 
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
  wd_context->get_child_node( name = wd_this->wdctx_mc_new_extern )->invalidate( ).
ENDMETHOD.

METHOD wddoinit .

  DATA li_api_v_popup TYPE REF TO if_wd_view_controller.
* GET THE VIEW CONTROLLER
  li_api_v_popup = wd_this->wd_get_api( ).

  wd_context->get_child_node( name = wd_this->wdctx_mc_new_extern )->get_element( )->set_static_attributes( EXPORTING static_attributes = wd_comp_controller->gs_new_extern ). "+>001<

* SUBSCRIBE TO BUTTON EVENTS IN THE POPUP WINDOW
  TRY.
*     OK BUTTON
      wd_comp_controller->gi_popup_window->subscribe_to_button_event(
          button      = if_wd_window=>co_button_ok
          action_name = 'SAVE_DUPLICATE'
          action_view = li_api_v_popup
      ).

*    CATCH cx_wdr_rt_exception.
  ENDTRY.
ENDMETHOD.

METHOD wddomodifyview . "#EC NEEDED
ENDMETHOD.

METHOD wddooncontextmenu . "#EC NEEDED
ENDMETHOD.

* +-------------------------------------------------------------------+
* |  event handlers                                                   |
* +-------------------------------------------------------------------+

METHOD onactionsave_duplicate .


  CONSTANTS: lc_param_name_button TYPE string VALUE 'BUTTON'.

  FIELD-SYMBOLS <ls_param> TYPE wdr_event_parameter.
  FIELD-SYMBOLS <lv_button> TYPE wdr_value.

* Determine which button in the popup the user clicked
  READ TABLE wdevent->parameters ASSIGNING <ls_param> WITH KEY name = lc_param_name_button.
  CHECK sy-subrc IS INITIAL.

* Dereference the parameter value to identify the button
  ASSIGN <ls_param>-value->* TO <lv_button>.
* Handle the button click as needed
  CASE <lv_button>.
    WHEN if_wd_window=>co_button_ok.

      IF wd_comp_controller->go_curr_event IS BOUND.
        wd_comp_controller->zia_2pe_main( wd_comp_controller->go_curr_event ).
      ENDIF.

  ENDCASE.
ENDMETHOD.

endclass.
 