class CL_V_AUFTR_VIS_Ctr implementation.
 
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

method WDDOINIT . "#EC NEEDED
endmethod.

method WDDOMODIFYVIEW . "#EC NEEDED
endmethod.

method WDDOONCONTEXTMENU . "#EC NEEDED
endmethod.

* +-------------------------------------------------------------------+
* |  event handlers                                                   |
* +-------------------------------------------------------------------+

METHOD onactiongenerate_db.
  " Triggres the supply functions to refetch data.
  wd_comp_controller->invalidate( io_event = wdevent ).
ENDMETHOD.

method ONACTIONLOG_PO_DATEN .
  " Triggres the supply functions to refetch data.
  wd_comp_controller->invalidate( io_event = wdevent ).
endmethod.

method ONACTIONPO_DATEN_SENDEN .
  " Triggres the supply functions to refetch data.
  wd_comp_controller->invalidate( io_event = wdevent ).
endmethod.

method ONACTIONSET_EDIT_MODE .
    " Triggres the supply functions to refetch data.
  wd_comp_controller->invalidate( io_event = wdevent ).
endmethod.

method ONACTIONSTATUS_ANMA .
  " Triggres the supply functions to refetch data.
    wd_comp_controller->invalidate( io_event = wdevent ).
endmethod.

method ON_CELL_ACTION .
*   "Klick auf Button disponieren.
  IF r_param->column EQ 'DISPONIEREN'.
    wd_comp_controller->invalidate( io_event = wdevent ).
    wd_comp_controller->popup_disponieren( iv_index = r_param->index ).
  ENDIF.
*
  "Enter bei IR_Nummer.
  IF r_param->column EQ 'ZIR_NUMMER'.
    wd_comp_controller->set_ir_nummer( iv_index = r_param->index ).
  ENDIF.
*
*  "Klick auf AUFNR.
  IF r_param->column EQ 'AUFNR'.
    ASSIGN r_param->value->* TO FIELD-SYMBOL(<lv_value>).
    wd_comp_controller->display_order_obn( CONV aufnr( <lv_value> ) ).
  ENDIF.
endmethod.

endclass.
 