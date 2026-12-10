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

method WDDOAPPLICATIONSTATECHANGE . "#EC NEEDED
endmethod.

method WDDOBEFORENAVIGATION . "#EC NEEDED
endmethod.

method WDDOEXIT . "#EC NEEDED
endmethod.

method WDDOINIT . "#EC NEEDED
endmethod.

method WDDOPOSTPROCESSING . "#EC NEEDED
endmethod.

METHOD create_and_open_window .
  DATA(li_window_manager) = wd_this->wd_get_api( )->get_window_manager( ).

  wd_this->gi_window = li_window_manager->create_window( window_name       = 'W_MAIN'
                                                         title             = cl_wd_utilities=>get_otr_text_by_alias( alias = `ZIO_3/FAHRPLAN` )
                                                         close_button      = abap_false
                                                         button_kind       = if_wd_window=>co_buttons_close
                                                         close_in_any_case = abap_true
                                                         is_resizable      = abap_true ).

  wd_this->gi_window->open( ).
ENDMETHOD.

method INVALIDATE_CONTEXT .

  wd_context->get_child_node( name = if_componentcontroller=>wdctx_fahrplan )->invalidate( ).
endmethod.

METHOD open .

  wd_this->set_schicht( io_schicht ).

  wd_this->invalidate_context( ).

  wd_this->create_and_open_window( ).
ENDMETHOD.

METHOD set_schicht .
  wd_this->go_schicht = io_schicht.

  wd_this->go_tremola = zcl_ia_2tremola=>get_instance( io_schicht = wd_this->go_schicht ).
ENDMETHOD.

METHOD subscribe_to_button_event .

  DATA(lv_button) = VALUE wdr_popup_button( ).
  ##NEEDED DATA(lv_button_text) = ``.

  CASE iv_action.
    WHEN `BTN_CLOSE`.
      lv_button      = if_wd_window=>co_button_close.
      lv_button_text = cl_wd_utilities=>get_otr_text_by_alias( alias = `ZIO_5/SCHLIESSEN` ).
  ENDCASE.

  wd_this->gi_window->subscribe_to_button_event( button      = lv_button
                                                 "button_text = lv_button_text
                                                 action_view = ii_view_controller
                                                 action_name = iv_action
                                               ).

ENDMETHOD.

* +-------------------------------------------------------------------+
* |  supply methods                                                   |
* +-------------------------------------------------------------------+

METHOD supply_fahrplan .
  DATA lt_response_headers TYPE STANDARD TABLE OF text1024 WITH EMPTY KEY.

  DATA(ls_fahrplan) = VALUE wd_this->element_fahrplan( ).

  wd_this->go_tremola->invoke_webservice( iv_update_db = abap_false ).
  ls_fahrplan-image_fahrplan = wd_this->go_tremola->get_fahrplan_image( IMPORTING ev_image = ls_fahrplan-image_string ).

  node->bind_structure( new_item = ls_fahrplan ).

  DATA(lv_url) = CONV sdok_url( ls_fahrplan-image_string ).
  DATA(lv_count) = 0.
  DATA(lv_subrc) = 1.
  WHILE lv_subrc <> 0.
    lv_count = lv_count + 1.
    WAIT UP TO 1 SECONDS.

    CALL FUNCTION 'HTTP_GET'
      EXPORTING
        absolute_uri     = lv_url
      TABLES
        response_headers = lt_response_headers
      EXCEPTIONS
        OTHERS           = 99.
    lv_subrc = sy-subrc.
    IF lv_subrc = 0.
      TRY .
          lv_subrc = COND #( WHEN lt_response_headers[ 2 ] CS 'IMAGE' THEN 0 ELSE 1 ).
        CATCH cx_sy_itab_line_not_found.
          lv_subrc = 1.
      ENDTRY.
    ENDIF.
    lv_subrc = COND #( WHEN lv_count > 9 THEN 0 ELSE lv_subrc ). " 10 Versuche
  ENDWHILE.

ENDMETHOD.

endclass.
 