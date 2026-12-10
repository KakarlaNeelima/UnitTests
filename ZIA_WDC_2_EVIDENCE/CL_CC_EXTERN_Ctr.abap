class CL_CC_EXTERN_Ctr implementation.
 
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

METHOD wddoexit . "#EC NEEDED
ENDMETHOD.

METHOD wddoinit . "#EC NEEDED
ENDMETHOD.

METHOD create_popup_for_duplicates .

  DATA li_api_component TYPE REF TO if_wd_component.
  DATA li_window_manager TYPE REF TO if_wd_window_manager.

* Get the window manager
  li_api_component = wd_comp_controller->wd_get_api( ).
  li_window_manager = li_api_component->get_window_manager( ).

* Create the popup window
  wd_comp_controller->gi_popup_window = li_window_manager->create_window(
      window_name          = 'W_POPUP_DUPLICATE'
      title                = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/MESSAGE' )
      close_in_any_case    = abap_true
      message_display_mode = if_wd_window=>co_msg_display_mode_selected
      close_button         = abap_true
      button_kind          = if_wd_window=>co_buttons_okcancel
      message_type         = if_wd_window=>co_msg_type_warning
      default_button       = if_wd_window=>co_button_ok
      is_resizable         = abap_false
  ).

  wd_comp_controller->gi_popup_window->open( ).
  wd_context->get_child_node( name = wd_this->wdctx_mc_new_extern )->invalidate( ).
ENDMETHOD.

METHOD is_duplicate_entry.

  CONSTANTS: lc_wildcard TYPE string VALUE '(.{0,2})'.

  CONSTANTS: lc_param_app   TYPE zse_2_application VALUE 'ZIA_2_REAL',
             lc_nw_dupl_rul TYPE zse_2_name        VALUE 'NW_DUPL_RULE01'.

  CONSTANTS: lc_op_or  TYPE char2 VALUE 'OR'.

  DATA li_nd_new_extern TYPE REF TO if_wd_context_node.
  DATA li_nd_duplicates TYPE REF TO if_wd_context_node.
  DATA li_nd_dup_popup_msg TYPE REF TO if_wd_context_node.

  DATA li_el_dup_popup_msg TYPE REF TO if_wd_context_element.
  DATA li_el_new_extern TYPE REF TO if_wd_context_element.

  DATA ls_new_extern    TYPE wd_this->element_mc_new_extern.
  DATA ls_dup_popup_msg TYPE wd_this->element_mc_dup_popup_msg.

*--> Begin Insert >001<
  DATA: lv_regex_vorname  TYPE string,
        lv_regex_nachname TYPE string.
*--> End Insert >001<
  DATA lt_messages TYPE string_table.

  "navigate from <CONTEXT> to <NEW_EXTERN> via lead selection
  li_nd_new_extern = wd_context->get_child_node( name = wd_this->wdctx_mc_new_extern ).

  "get element via lead selection
  li_el_new_extern = li_nd_new_extern->get_element( ).

  "get all declared attributes
  li_el_new_extern->get_static_attributes(
    IMPORTING
      static_attributes = ls_new_extern ).

  DATA(ls_main) = CORRESPONDING zia_2mains( ls_new_extern ).
  DATA(lt_mains) = wd_comp_controller->get_mains( ).

  DATA(lv_dupl_rul) = NEW zcl_se_2parameters( )->read(  EXPORTING iv_application = lc_param_app
                                                                  iv_name        = lc_nw_dupl_rul ).

  "Clean data
*--> Begin Insert >001<
  lv_regex_vorname = ls_main-vorname.
  lv_regex_nachname = ls_main-nachname.
*--> End Insert >001<

*--> Begin Change >001<
  "Replace special characters with wildcard
  REPLACE ALL OCCURRENCES OF REGEX '[^[:alpha:]\s]' IN lv_regex_vorname  WITH lc_wildcard.
  REPLACE ALL OCCURRENCES OF REGEX '[^[:alpha:]\s]' IN lv_regex_nachname WITH lc_wildcard.

  "Replace all vowels and accented characters with wildcard
  REPLACE ALL OCCURRENCES OF REGEX '[À-Ü|ßaeiou]' IN lv_regex_vorname  WITH lc_wildcard.
  REPLACE ALL OCCURRENCES OF REGEX '[À-Ü|ßaeiou]' IN lv_regex_nachname WITH lc_wildcard.

  lv_regex_vorname  = |{ lc_wildcard }{ lv_regex_vorname }{ lc_wildcard }|.
  lv_regex_nachname = |{ lc_wildcard }{ lv_regex_nachname }{ lc_wildcard }|.

  CONDENSE lv_regex_vorname  NO-GAPS.
  CONDENSE lv_regex_nachname NO-GAPS.
*--> End Change >001<

  DATA: lv_tabix TYPE i.
  CLEAR: lv_tabix.

  LOOP AT lt_mains ASSIGNING FIELD-SYMBOL(<ls_main>).

    lv_tabix = lv_tabix + 1.

    FIND REGEX lv_regex_vorname IN <ls_main>-vorname IGNORING CASE.
    IF sy-subrc EQ 0.
      DATA(lv_match_vorname) = abap_true.
    ENDIF.

    FIND REGEX lv_regex_nachname IN <ls_main>-nachname IGNORING CASE.
    IF sy-subrc EQ 0.
      DATA(lv_match_nachname) = abap_true.
    ENDIF.

    IF lv_dupl_rul EQ lc_op_or.
      "OR rule - not a duplicate if both don't match
      IF lv_match_vorname EQ abap_false AND lv_match_nachname EQ abap_false.
        DATA(lv_del) = abap_true.
      ENDIF.
    ELSEIF lv_match_vorname EQ abap_false OR lv_match_nachname EQ abap_false.
      "AND rule - not a duplicate at least one no match
      lv_del = abap_true.
    ENDIF.

    IF lv_del EQ abap_true.
      DELETE lt_mains WHERE id = <ls_main>-id.
    ENDIF.

    CLEAR: lv_match_vorname,
           lv_match_nachname,
           lv_del.

  ENDLOOP.

  IF lt_mains[] IS NOT INITIAL.
    rv_value = abap_true.

    MESSAGE w060(zia_2_real) INTO DATA(lv_msg).
*    wd_comp_controller->go_message_manager->add_sys_message( ).
    APPEND lv_msg TO lt_messages.

    MESSAGE w061(zia_2_real) INTO lv_msg.
*    wd_comp_controller->go_message_manager->add_sys_message( ).
    APPEND lv_msg TO lt_messages.

    CONCATENATE LINES OF lt_messages INTO ls_dup_popup_msg-popup_message_text SEPARATED BY space.

    li_nd_dup_popup_msg = wd_context->get_child_node( name = wd_this->wdctx_mc_dup_popup_msg ).
    li_el_dup_popup_msg = li_nd_dup_popup_msg->get_element( ).

    "Set value of of popup message text
    li_el_dup_popup_msg->set_static_attributes( static_attributes = ls_dup_popup_msg ).

    "Transfer duplicates in table to context node Duplicates
    li_nd_duplicates = wd_context->get_child_node( name = wd_this->wdctx_mc_duplicates ).
    li_nd_duplicates->bind_table( EXPORTING new_items = lt_mains set_initial_elements = abap_true  ).

  ENDIF.

ENDMETHOD.

* +-------------------------------------------------------------------+
* |  event handlers                                                   |
* +-------------------------------------------------------------------+

METHOD on_save_add_extern .

  DATA(ls_new_extern) = VALUE wd_this->element_mc_new_extern( ).
  DATA(ls_ma)         = VALUE zia_2_evidence_ma_s( ).
*
*  IF wd_this->gi_ma IS BOUND.     "unclock the previous one
*    wd_this->gi_ma->unclock( ).
*  ENDIF.


  wd_context->get_child_node( name = wd_this->wdctx_mc_new_extern )->get_static_attributes( IMPORTING static_attributes = ls_new_extern ).

  ls_ma = CORRESPONDING #( ls_new_extern ).

  DATA(li_ma) = CAST zif_ia_2_evidence_ma( NEW zcl_ia_2evidence_ma_ext( is_data = ls_ma ) ).
  li_ma->save( ).
  ls_new_extern-bname = li_ma->get_key( ).

  ##NEEDED MESSAGE i019(zia_2_real) WITH ls_ma-vorname ls_ma-nachname li_ma->get_key( ) INTO DATA(lv_msg).
*  wd_comp_controller->go_message_manager->display_sys_message( ).

  zcl_ia_2evidence_ma_fact=>put( ii_ma = li_ma ).
  wd_this->fire_new_extern_created_evt( li_ma ).

  wd_context->get_child_node( name = wd_this->wdctx_mc_new_extern )->invalidate( ).
ENDMETHOD.

METHOD on_show_add_extern.

  wd_comp_controller->wd_get_api( )->get_window_manager(
                                 )->create_window( window_name          = 'W_ADD_EXTERN'
                                                   title                = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/ADD_EXTERNAL' )
                                                   message_display_mode = if_wd_window=>co_msg_display_mode_selected
                                                   close_button         = abap_true
                                                   close_in_any_case    = abap_false
                                                   button_kind          = if_wd_window=>co_buttons_yesno
                                                   message_type         = if_wd_window=>co_msg_type_none
                                                   default_button       = if_wd_window=>co_button_ok
                                 )->open( ).

ENDMETHOD.

* +-------------------------------------------------------------------+
* |  supply methods                                                   |
* +-------------------------------------------------------------------+

METHOD supply_new_expern .
  DATA(ls_new_extern) = VALUE wd_this->element_mc_new_extern( ).

  node->bind_structure( new_item = ls_new_extern set_initial_elements = abap_true ).

ENDMETHOD.

endclass.
 