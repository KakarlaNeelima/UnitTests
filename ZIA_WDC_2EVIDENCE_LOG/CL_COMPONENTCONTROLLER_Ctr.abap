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

* +-------------------------------------------------------------------+
* |  supply methods                                                   |
* +-------------------------------------------------------------------+

METHOD supply_t_nachweis_log .
  DATA: lt_t_nachweis_log TYPE wd_this->elements_t_evidence_log,
        ls_log_entry      TYPE wd_this->element_s_log_entry.

  wd_context->get_child_node( name = wd_this->wdctx_s_log_entry )->get_lead_selection( )->get_static_attributes( IMPORTING static_attributes = ls_log_entry ).

  IF ls_log_entry-o_log IS NOT INITIAL.

    APPEND LINES OF ls_log_entry-o_log->get_log( ) TO lt_t_nachweis_log.

  ENDIF.

  node->bind_table( new_items            = lt_t_nachweis_log
                    set_initial_elements = abap_true ).
ENDMETHOD.

METHOD supply_visibility .

  DATA: ls_visibility   TYPE wd_this->element_visibility,
        lt_nachweis_log TYPE wd_this->elements_t_evidence_log.

*--> Begin Insert >001<
  DATA: ls_log_entry      TYPE wd_this->element_s_log_entry.

  wd_context->get_child_node( name = wd_this->wdctx_s_log_entry )->get_lead_selection( )->get_static_attributes( IMPORTING static_attributes = ls_log_entry ).

  IF ls_log_entry-o_log IS NOT INITIAL.

    DATA(lv_bikeboard) = ls_log_entry-o_log->get_bikeboard_flag( ).

    IF lv_bikeboard = abap_true.
      ls_visibility-nw8 = abap_true.
    ELSE.
      ls_visibility-nw8_c = abap_true.
    ENDIF.

  ENDIF.
*--> End Insert >001<

  wd_context->get_child_node( name = wd_this->wdctx_t_evidence_log )->get_static_attributes_table( IMPORTING table = lt_nachweis_log ).

  DELETE lt_nachweis_log WHERE message_v2 IS INITIAL.

*  DESCRIBE TABLE lt_nachweis_log LINES DATA(lv_lines).
  DATA(lv_lines)  = lines( lt_nachweis_log ).

  IF lv_lines = 0.
    wd_this->wd_get_api( )->get_message_manager( )->report_warning( EXPORTING message_text = 'Customizing Error' ).
  ENDIF.

  "Aufarbeit von hinten nach vorne.

  "ist jetzt das erste Element okay - so wird der Zugriff gewährt und wir müssen nichts machen.
*  IF lv_lines = 0 OR lt_nachweis_log[ lv_lines ]-type EQ 'S'.
  IF lv_lines = 0 .

    ls_visibility-nw1_sp = abap_false.    ls_visibility-nw1_sp_c = abap_false.
    ls_visibility-nw2_sp = abap_false.    ls_visibility-nw2_sp_c = abap_false.
    ls_visibility-nw3_sp = abap_false.    ls_visibility-nw3_sp_c = abap_false.
    ls_visibility-nw4_sp = abap_false.    ls_visibility-nw4_sp_c = abap_false.
    ls_visibility-nw6_sp = abap_false.    ls_visibility-nw6_sp_c = abap_false.
    ls_visibility-nw7_sp = abap_false.    ls_visibility-nw7_sp_c = abap_false. "+>001<
    ls_visibility-nw1_nsp = abap_false.   ls_visibility-nw1_nsp_c = abap_false.
    ls_visibility-nw2_nsp = abap_false.   ls_visibility-nw2_nsp_c = abap_false.
    ls_visibility-nw3_nsp = abap_false.   ls_visibility-nw3_nsp_c = abap_false.
    ls_visibility-nw4_nsp = abap_false.   ls_visibility-nw4_nsp_c = abap_false.
    ls_visibility-nw5_nsp = abap_false.   ls_visibility-nw5_nsp_c = abap_false.
    ls_visibility-nw6_nsp = abap_false.   ls_visibility-nw6_nsp_c = abap_false.
    ls_visibility-nw7_nsp = abap_false.   ls_visibility-nw7_nsp_c = abap_false. "+>001<
  ELSE.


    DATA(lv_index) = lv_lines.
    ##BOOL_OK
    WHILE 1 = 1.
      lv_index = lv_index - 1.
      IF lv_index LT 1. EXIT.  ENDIF.

      "Exit falls anderer Regulärer Test gefunden wurde.
      IF lt_nachweis_log[ lv_index ]-message_v2 NE lt_nachweis_log[ lv_lines ]-message_v2. EXIT. ENDIF.

      CASE lt_nachweis_log[ lv_index ]-message_v1.
        WHEN 'NW1'.
          IF lt_nachweis_log[ lv_index ]-message_v3 IS INITIAL.
            ls_visibility-nw1_nsp = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_false ELSE abap_true ).
            ls_visibility-nw1_nsp_c = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_true ELSE abap_false ).
          ELSE.
            ls_visibility-nw1_sp = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_false ELSE abap_true ).
            ls_visibility-nw1_sp_c = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_true ELSE abap_false ).
          ENDIF.
        WHEN 'NW2'.
          IF lt_nachweis_log[ lv_index ]-message_v3 IS INITIAL.
            ls_visibility-nw2_nsp = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_false ELSE abap_true ).
            ls_visibility-nw2_nsp_c = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_true ELSE abap_false ).
          ELSE.
            ls_visibility-nw2_sp = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_false ELSE abap_true ).
            ls_visibility-nw2_sp_c = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_true ELSE abap_false ).
          ENDIF.
        WHEN 'NW3'.
          IF lt_nachweis_log[ lv_index ]-message_v3 IS INITIAL.
            ls_visibility-nw3_nsp = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_false ELSE abap_true ).
            ls_visibility-nw3_nsp_c = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_true ELSE abap_false ).
          ELSE.
            ls_visibility-nw3_sp = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_false ELSE abap_true ).
            ls_visibility-nw3_sp_c = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_true ELSE abap_false ).
          ENDIF.
        WHEN 'NW2 or NW3'.
          IF lt_nachweis_log[ lv_index ]-message_v3 IS INITIAL.
            ls_visibility-nw2_nsp = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_false ELSE abap_true ).
            ls_visibility-nw3_nsp = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_false ELSE abap_true ).
            ls_visibility-nw2_nsp_c = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_true ELSE abap_false ).
            ls_visibility-nw3_nsp_c = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_true ELSE abap_false ).
          ELSE.
            ls_visibility-nw2_sp = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_false ELSE abap_true ).
            ls_visibility-nw3_sp = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_false ELSE abap_true ).
            ls_visibility-nw2_sp_c = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_true ELSE abap_false ).
            ls_visibility-nw3_sp_c = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_true ELSE abap_false ).
          ENDIF.

        WHEN 'NW4'.
          IF lt_nachweis_log[ lv_index ]-message_v3 IS INITIAL.
            ls_visibility-nw4_nsp = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_false ELSE abap_true ).
            ls_visibility-nw4_nsp_c = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_true ELSE abap_false ).
          ELSE.
            ls_visibility-nw4_sp = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_false ELSE abap_true ).
            ls_visibility-nw4_sp_c = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_true ELSE abap_false ).
          ENDIF.
        WHEN 'NW5'.
          IF lt_nachweis_log[ lv_index ]-message_v3 IS INITIAL.
            ls_visibility-nw5_nsp = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_false ELSE abap_true ).
            ls_visibility-nw5_nsp_c = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_true ELSE abap_false ).
          ELSE.
            ls_visibility-nw5_sp = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_false ELSE abap_true ).
            ls_visibility-nw5_sp_c = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_true ELSE abap_false ).
          ENDIF.
        WHEN 'NW6'.
          IF lt_nachweis_log[ lv_index ]-message_v3 IS INITIAL.
            ls_visibility-nw6_nsp = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_false ELSE abap_true ).
            ls_visibility-nw6_nsp_c = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_true ELSE abap_false ).
          ELSE.
            ls_visibility-nw6_sp = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_false ELSE abap_true ).
            ls_visibility-nw6_sp_c = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_true ELSE abap_false ).
          ENDIF.
*--> Begin Insert >001<
        WHEN 'NW7'.
          IF lt_nachweis_log[ lv_index ]-message_v3 IS INITIAL.
            ls_visibility-nw7_nsp = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_false ELSE abap_true ).
            ls_visibility-nw7_nsp_c = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_true ELSE abap_false ).
          ELSE.
            ls_visibility-nw7_sp = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_false ELSE abap_true ).
            ls_visibility-nw7_sp_c = COND #( WHEN lt_nachweis_log[ lv_index ]-type EQ 'W' THEN abap_true ELSE abap_false ).
          ENDIF.
*--> End Insert >001<
        WHEN OTHERS.
      ENDCASE.

      "Exit falls am Ende
      IF sy-index = lv_lines - 1. EXIT. ENDIF.

    ENDWHILE.

  ENDIF.

  node->bind_structure( new_item             = ls_visibility
                        set_initial_elements = abap_true ).
*
ENDMETHOD.

endclass.
 