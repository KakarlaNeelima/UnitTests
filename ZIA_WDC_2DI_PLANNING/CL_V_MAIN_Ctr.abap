class CL_V_MAIN_Ctr implementation.
 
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
endmethod.

method WDDOEXIT . "#EC NEEDED
endmethod.

method WDDOINIT . "#EC NEEDED
endmethod.

METHOD wddomodifyview .

  "----------------------------------------------------------------------
  " Check if the Disposition View has set a pending WS-warning
  " (This flag is set in V_DISPO_VIS->ONACTIONOK after saving.)
  " If TRUE → show a warning message HERE in the MAIN view.
  "
  " Reason:
  "   - Disposition view is closed immediately after saving.
  "   - Messages raised in the dispo view do not survive window closing.
  "   - Therefore the warning must be displayed in the MAIN view after return.
  "----------------------------------------------------------------------

  IF wd_comp_controller->gv_ws_warn_pending = abap_true.

    "---------------------------------------------
    " Get Web Dynpro Message Manager for UI output
    "---------------------------------------------
    DATA(lo_msg_mgr) = wd_this->wd_get_api( )->get_message_manager( ).

    "------------------------------------------------------
    " Display warning from message class ZIA_2_REAL, number 480
    " This is the “No work supervisor (AL) defined…” message
    "------------------------------------------------------
    lo_msg_mgr->report_t100_message(
      EXPORTING
        msgid = 'ZIA_2_REAL'
        msgno = '480'
        msgty = 'W' ).   " W = warning

    "---------------------------------------------
    " Reset flag so message is not shown repeatedly
    "---------------------------------------------
    wd_comp_controller->clear_ws_warn( ).

  ENDIF.

ENDMETHOD.

method WDDOONCONTEXTMENU . "#EC NEEDED
endmethod.

* +-------------------------------------------------------------------+
* |  event handlers                                                   |
* +-------------------------------------------------------------------+

method ONACTIONDAYSELECT .
 " Triggres the supply functions to refetch data.
 wd_comp_controller->invalidate( wdevent ).
endmethod.

method ONACTIONSEARCH .
  " Triggres the supply functions to refetch data.
  wd_comp_controller->invalidate( io_event = wdevent ).
endmethod.

METHOD onactionstartdatechanged .
  " Triggres the supply functions to refetch data.
  wd_comp_controller->invalidate( wdevent ).
ENDMETHOD.

endclass.
 