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

METHOD close .
  wd_this->mo_window->close( ).

  CLEAR wd_this->mo_window.
  CLEAR wd_this->mt_text.
  CLEAR wd_this->mv_btn1_action.
  CLEAR wd_this->mv_btn1_text.
  CLEAR wd_this->mv_btn1_type.
  CLEAR wd_this->mv_btn2_action.
  CLEAR wd_this->mv_btn2_text.
  CLEAR wd_this->mv_btn2_type.
  CLEAR wd_this->mv_btn3_action.
  CLEAR wd_this->mv_btn3_text.
  CLEAR wd_this->mv_btn3_type.
  CLEAR wd_this->mv_button_kind.
  CLEAR wd_this->mv_close_button.
  CLEAR wd_this->mv_message_type.
  CLEAR wd_this->mv_window_title.
ENDMETHOD.

METHOD create_and_open_window .
  DATA(li_window_manager) = wd_this->wd_get_api( )->get_window_manager( ).

  wd_this->mo_window = li_window_manager->create_window( window_name       = `W_MAIN`
                                                         title             = wd_this->mv_window_title
                                                         close_button      = abap_false
                                                         button_kind       = wd_this->mv_button_kind
                                                         message_type      = wd_this->mv_message_type
                                                         close_in_any_case = abap_true
                                                         is_resizable      = abap_false ).

  wd_this->mo_window->open( ).

ENDMETHOD.

METHOD fire_button_abort .
  wd_this->close( ).

  wd_this->fire_button_abort_evt( iv_popup_id   = wd_this->mv_popup_id
                                  io_parameters = wd_this->mo_passed_parameters ).

ENDMETHOD.

METHOD fire_button_cancel .

  wd_this->close( ).

  wd_this->fire_button_cancel_evt( iv_popup_id   = wd_this->mv_popup_id
                                   io_parameters = wd_this->mo_passed_parameters ).
ENDMETHOD.

METHOD fire_button_close .
  wd_this->close( ).

  wd_this->fire_button_close_evt( iv_popup_id   = wd_this->mv_popup_id
                                  io_parameters = wd_this->mo_passed_parameters ).
ENDMETHOD.

METHOD fire_button_ignore .
  wd_this->close( ).

  wd_this->fire_button_ignore_evt( iv_popup_id   = wd_this->mv_popup_id
                                   io_parameters = wd_this->mo_passed_parameters ).

ENDMETHOD.

METHOD fire_button_no .

  wd_this->close( ).

  wd_this->fire_button_no_evt( iv_popup_id   = wd_this->mv_popup_id
                               io_parameters = wd_this->mo_passed_parameters ).
ENDMETHOD.

METHOD fire_button_ok .

  wd_this->close( ).

  wd_this->fire_button_ok_evt( iv_popup_id   = wd_this->mv_popup_id
                               io_parameters = wd_this->mo_passed_parameters ).
ENDMETHOD.

METHOD fire_button_retry .

  wd_this->close( ).

  wd_this->fire_button_retry_evt( iv_popup_id   = wd_this->mv_popup_id
                                  io_parameters = wd_this->mo_passed_parameters ).
ENDMETHOD.

METHOD fire_button_yes .
  wd_this->close( ).

  wd_this->fire_button_yes_evt( iv_popup_id   = wd_this->mv_popup_id
                                io_parameters = wd_this->mo_passed_parameters ).
ENDMETHOD.

METHOD get_message_text .
  LOOP AT wd_this->mt_text REFERENCE INTO DATA(ld_text).
    rv_value = COND #( WHEN rv_value IS INITIAL THEN ld_text->* ELSE |{ rv_value }{ cl_abap_char_utilities=>cr_lf }{ ld_text->* }| ).
  ENDLOOP.

ENDMETHOD.

METHOD invalidate_context .
  wd_context->get_child_node( name = wd_this->wdctx_popup_content )->invalidate( ).
ENDMETHOD.

METHOD open .
  wd_this->mv_popup_id          = iv_popup_id.
  wd_this->mo_passed_parameters = io_parameters.

  wd_this->mv_window_title = iv_window_title.
  wd_this->mt_text         = it_text.
  wd_this->mv_message_type = iv_message_type.
  wd_this->mv_close_button = iv_close_button.

  wd_this->setup_buttons_none( ).

  wd_this->mv_button_kind  = iv_button_kind.
  wd_this->mv_btn1_text    = iv_btn1_text.
  wd_this->mv_btn2_text    = iv_btn2_text.
  wd_this->mv_btn3_text    = iv_btn3_text.

  wd_this->setup_buttons( ).

  wd_this->invalidate_context( ).
  wd_this->create_and_open_window( ).

ENDMETHOD.

METHOD reset .
  CLEAR wd_this->mo_window.
  CLEAR wd_this->mo_passed_parameters.
ENDMETHOD.

METHOD setup_buttons .
  CASE wd_this->mv_button_kind.

    WHEN if_wd_window=>co_buttons_none.
      wd_this->setup_buttons_none( ).

    WHEN if_wd_window=>co_buttons_ok.
      wd_this->setup_buttons_ok( ).

    WHEN if_wd_window=>co_buttons_close.
      wd_this->setup_buttons_close( ).

    WHEN if_wd_window=>co_buttons_okcancel.
      wd_this->setup_buttons_okcancel( ).

    WHEN if_wd_window=>co_buttons_yesno.
      wd_this->setup_buttons_yesno( ).

    WHEN if_wd_window=>co_buttons_yesnocancel.
      wd_this->setup_buttons_yesnocancel( ).

    WHEN if_wd_window=>co_buttons_abortretryignore.
      wd_this->setup_buttons_abortretryignore( ).

  ENDCASE.
ENDMETHOD.

METHOD setup_buttons_abortretryignore .
  DATA(lt_buttons) = cl_wdr_client_component=>if_wd_window_manager~get_buttons_abortretryignore( ).

  TRY .
      wd_this->mv_btn1_type   = if_wd_window=>co_button_abort.
      wd_this->mv_btn1_action = `BUTTON_ABORT`.
      wd_this->mv_btn1_text   = COND #( WHEN wd_this->mv_btn1_text IS NOT INITIAL THEN wd_this->mv_btn1_text
                                        ELSE lt_buttons[ button = if_wd_window=>co_button_abort ]-text ).

      wd_this->mv_btn2_type   = if_wd_window=>co_button_retry.
      wd_this->mv_btn2_action = `BUTTON_RETRY`.
      wd_this->mv_btn2_text   = COND #( WHEN wd_this->mv_btn2_text IS NOT INITIAL THEN wd_this->mv_btn2_text
                                        ELSE lt_buttons[ button = if_wd_window=>co_button_retry ]-text ).

      wd_this->mv_btn3_type   = if_wd_window=>co_button_ignore.
      wd_this->mv_btn3_action = `BUTTON_IGNORE`.
      wd_this->mv_btn3_text   = COND #( WHEN wd_this->mv_btn3_text IS NOT INITIAL THEN wd_this->mv_btn3_text
                                        ELSE lt_buttons[ button = if_wd_window=>co_button_ignore ]-text ).

 ##NO_HANDLER   CATCH cx_sy_itab_line_not_found.
  ENDTRY.

ENDMETHOD.

METHOD setup_buttons_close .
  DATA(lt_buttons) = cl_wdr_client_component=>if_wd_window_manager~get_buttons_close( ).

  TRY .
      wd_this->mv_btn1_type   = if_wd_window=>co_button_close.
      wd_this->mv_btn1_action = `BUTTON_CLOSE`.
      wd_this->mv_btn1_text   = COND #( WHEN wd_this->mv_btn1_text IS NOT INITIAL THEN wd_this->mv_btn1_text
                                        ELSE lt_buttons[ button = if_wd_window=>co_button_close ]-text ).

    ##NO_HANDLER   CATCH cx_sy_itab_line_not_found.
  ENDTRY.
ENDMETHOD.

METHOD setup_buttons_none .
  wd_this->mv_btn1_type = if_wd_window=>co_button_none.
  CLEAR wd_this->mv_btn1_action.
  CLEAR wd_this->mv_btn1_text.
  wd_this->mv_btn2_type = if_wd_window=>co_button_none.
  CLEAR wd_this->mv_btn2_action.
  CLEAR wd_this->mv_btn2_text.
  wd_this->mv_btn3_type = if_wd_window=>co_button_none.
  CLEAR wd_this->mv_btn3_action.
  CLEAR wd_this->mv_btn3_text.
ENDMETHOD.

METHOD setup_buttons_ok .

  DATA(lt_buttons) = cl_wdr_client_component=>if_wd_window_manager~get_buttons_ok( ).

  TRY .
      wd_this->mv_btn1_type   = if_wd_window=>co_button_ok.
      wd_this->mv_btn1_action = `BUTTON_OK`.
      wd_this->mv_btn1_text   = COND #( WHEN wd_this->mv_btn1_text IS NOT INITIAL THEN wd_this->mv_btn1_text
                                        ELSE lt_buttons[ button = if_wd_window=>co_button_ok ]-text ).

    ##NO_HANDLER   CATCH cx_sy_itab_line_not_found.
  ENDTRY.
ENDMETHOD.

METHOD setup_buttons_okcancel .
  DATA(lt_buttons) = cl_wdr_client_component=>if_wd_window_manager~get_buttons_okcancel( ).

  TRY .
      wd_this->mv_btn1_type   = if_wd_window=>co_button_ok.
      wd_this->mv_btn1_action = `BUTTON_OK`.
      wd_this->mv_btn1_text   = COND #( WHEN wd_this->mv_btn1_text IS NOT INITIAL THEN wd_this->mv_btn1_text
                                        ELSE lt_buttons[ button = if_wd_window=>co_button_ok ]-text ).

      wd_this->mv_btn2_type   = if_wd_window=>co_button_cancel.
      wd_this->mv_btn2_action = `BUTTON_CANCEL`.
      wd_this->mv_btn2_text   = COND #( WHEN wd_this->mv_btn2_text IS NOT INITIAL THEN wd_this->mv_btn2_text
                                        ELSE lt_buttons[ button = if_wd_window=>co_button_cancel ]-text ).

    ##NO_HANDLER   CATCH cx_sy_itab_line_not_found.
  ENDTRY.

ENDMETHOD.

METHOD setup_buttons_yesno .
  DATA(lt_buttons) = cl_wdr_client_component=>if_wd_window_manager~get_buttons_yesno( ).

  TRY .
      wd_this->mv_btn1_type   = if_wd_window=>co_button_yes.
      wd_this->mv_btn1_action = `BUTTON_YES`.
      wd_this->mv_btn1_text   = COND #( WHEN wd_this->mv_btn1_text IS NOT INITIAL THEN wd_this->mv_btn1_text
                                        ELSE lt_buttons[ button = if_wd_window=>co_button_yes ]-text ).

      wd_this->mv_btn2_type   = if_wd_window=>co_button_no.
      wd_this->mv_btn2_action = `BUTTON_NO`.
      wd_this->mv_btn2_text   = COND #( WHEN wd_this->mv_btn2_text IS NOT INITIAL THEN wd_this->mv_btn2_text
                                        ELSE lt_buttons[ button = if_wd_window=>co_button_no ]-text ).

    ##NO_HANDLER   CATCH cx_sy_itab_line_not_found.
  ENDTRY.
ENDMETHOD.

METHOD setup_buttons_yesnocancel .
  DATA(lt_buttons) = cl_wdr_client_component=>if_wd_window_manager~get_buttons_yesnocancel( ).

  TRY .
      wd_this->mv_btn1_type   = if_wd_window=>co_button_yes.
      wd_this->mv_btn1_action = `BUTTON_YES`.
      wd_this->mv_btn1_text   = COND #( WHEN wd_this->mv_btn1_text IS NOT INITIAL THEN wd_this->mv_btn1_text
                                        ELSE lt_buttons[ button = if_wd_window=>co_button_yes ]-text ).

      wd_this->mv_btn2_type   = if_wd_window=>co_button_no.
      wd_this->mv_btn2_action = `BUTTON_NO`.
      wd_this->mv_btn2_text   = COND #( WHEN wd_this->mv_btn2_text IS NOT INITIAL THEN wd_this->mv_btn2_text
                                        ELSE lt_buttons[ button = if_wd_window=>co_button_no ]-text ).

      wd_this->mv_btn3_type   = if_wd_window=>co_button_cancel.
      wd_this->mv_btn3_action = `BUTTON_CANCEL`.
      wd_this->mv_btn3_text   = COND #( WHEN wd_this->mv_btn3_text IS NOT INITIAL THEN wd_this->mv_btn3_text
                                        ELSE lt_buttons[ button = if_wd_window=>co_button_cancel ]-text ).

    ##NO_HANDLER   CATCH cx_sy_itab_line_not_found.
  ENDTRY.
ENDMETHOD.

METHOD subscribe_to_button_events .
  IF wd_this->mv_btn1_type <> if_wd_window=>co_button_none.
    wd_this->mo_window->subscribe_to_button_event( button      = wd_this->mv_btn1_type
                                                   button_text = wd_this->mv_btn1_text
                                                   action_view = io_view_controller
                                                   action_name = wd_this->mv_btn1_action
                                                 ).
  ENDIF.

  IF wd_this->mv_btn2_type <> if_wd_window=>co_button_none.
    wd_this->mo_window->subscribe_to_button_event( button      = wd_this->mv_btn2_type
                                                   button_text = wd_this->mv_btn2_text
                                                   action_view = io_view_controller
                                                   action_name = wd_this->mv_btn2_action
                                                 ).
  ENDIF.

  IF wd_this->mv_btn3_type <> if_wd_window=>co_button_none.
    wd_this->mo_window->subscribe_to_button_event( button      = wd_this->mv_btn3_type
                                                   button_text = wd_this->mv_btn3_text
                                                   action_view = io_view_controller
                                                   action_name = wd_this->mv_btn3_action
                                                 ).
  ENDIF.
ENDMETHOD.

* +-------------------------------------------------------------------+
* |  supply methods                                                   |
* +-------------------------------------------------------------------+

METHOD supply_popup_content .
  DATA(ls_popup_content) = VALUE wd_this->element_popup_content( ).

  ls_popup_content-message_text = wd_this->get_message_text( ).

  node->bind_element( new_item = ls_popup_content ).
ENDMETHOD.

endclass.
 