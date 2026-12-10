class CL_COMPONENTCONTROLLER_Ctr implementation.
 
*=======================
method 
Constructor. "#EC NEEDED
*=======================
" Do NOT modify the Constructor, any changes will not be saved !
 
  Me->Wd_This =    Wd_This.
  Me->Wd_Context = Wd_Context.
  Me->Wd_Assist =    Wd_Assist.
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

METHOD action_keep_alive .
  wd_this->set_percentage( ).
  wd_this->set_progress_msg( ).
  wd_this->set_status( ).

  wd_this->fire_keep_alive_evt( ).

ENDMETHOD.

METHOD get_model .
  ro_model = wd_assist.
ENDMETHOD.

METHOD init_prog_view .
  wd_assist->set_percent_comp( 0 ).

  wd_this->set_percentage( ).

  wd_this->set_progress_msg( ).

  wd_this->set_status( ).



ENDMETHOD.

METHOD raise_window_close .

  wd_assist->set_percent_comp( iv_percent = 0 ).
  wd_assist->set_progress_msg( iv_message = '' ).
  wd_assist->set_status_comp( iv_status = '' ).
  wd_this->set_percentage( ).
  wd_this->set_progress_msg( ).
  wd_this->set_status( ).
  wd_this->fire_window_close_evt( ).
ENDMETHOD.

METHOD set_percentage .
  DATA li_nd_progress TYPE REF TO if_wd_context_node.
  DATA li_el_progress TYPE REF TO if_wd_context_element.
  DATA ls_progress TYPE wd_this->element_progress.
  DATA lv_percent LIKE ls_progress-percent.

  li_nd_progress = wd_context->get_child_node( name = wd_this->wdctx_progress ).

  "get element via lead selection
  li_el_progress = li_nd_progress->get_element(  ).
  lv_percent = wd_assist->get_percent_comp( ).

  IF lv_percent >= 100.
    lv_percent = 100.
  ENDIF.

  "get single attribute

  li_el_progress->set_attribute(
  EXPORTING
  name =  `PERCENT`
  value = lv_percent ).


ENDMETHOD.

METHOD set_progress_msg .
  DATA li_nd_progress TYPE REF TO if_wd_context_node.
  DATA li_el_progress TYPE REF TO if_wd_context_element.
  DATA ls_progress TYPE wd_this->element_progress.
  DATA lv_message LIKE ls_progress-message.
  li_nd_progress = wd_context->get_child_node( name = wd_this->wdctx_progress ).

  li_el_progress = li_nd_progress->get_element(  ).
  lv_message = wd_assist->get_progress_msg( ).

  li_el_progress->set_attribute(
  EXPORTING
  name =  `MESSAGE`
  value = lv_message ).


ENDMETHOD.

METHOD set_status .
  DATA li_nd_progress TYPE REF TO if_wd_context_node.
  DATA li_el_progress TYPE REF TO if_wd_context_element.
  DATA ls_progress TYPE wd_this->element_progress.
  DATA lv_message LIKE ls_progress-message.
  li_nd_progress = wd_context->get_child_node( name = wd_this->wdctx_progress ).

  li_el_progress = li_nd_progress->get_element(  ).
  lv_message = wd_assist->get_status_comp( ).

  li_el_progress->set_attribute(
  EXPORTING
  name =  `STATUS`
  value = lv_message ).


ENDMETHOD.

endclass.
 