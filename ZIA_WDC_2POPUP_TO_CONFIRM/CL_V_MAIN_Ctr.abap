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

METHOD wddoinit .
  wd_comp_controller->subscribe_to_button_events( io_view_controller = wd_this->wd_get_api( ) ).
ENDMETHOD.

method WDDOMODIFYVIEW . "#EC NEEDED
endmethod.

method WDDOONCONTEXTMENU . "#EC NEEDED
endmethod.

* +-------------------------------------------------------------------+
* |  event handlers                                                   |
* +-------------------------------------------------------------------+

METHOD onactionbutton_abort .
  wd_comp_controller->fire_button_abort( ).
ENDMETHOD.

METHOD onactionbutton_cancel .
  wd_comp_controller->fire_button_cancel( ).
ENDMETHOD.

METHOD onactionbutton_close .
  wd_comp_controller->fire_button_close( ).
ENDMETHOD.

METHOD onactionbutton_ignore .
  wd_comp_controller->fire_button_ignore( ).
ENDMETHOD.

METHOD onactionbutton_no .
  wd_comp_controller->fire_button_no( ).
ENDMETHOD.

METHOD onactionbutton_ok .
  wd_comp_controller->fire_button_ok( ).
ENDMETHOD.

METHOD onactionbutton_retry .
  wd_comp_controller->fire_button_retry( ).
ENDMETHOD.

METHOD onactionbutton_yes .
  wd_comp_controller->fire_button_yes( ).
ENDMETHOD.

endclass.
 