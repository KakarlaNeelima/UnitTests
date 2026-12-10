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

METHOD get_msg_img .
  IF iv_msgty = ''.
    rv_msg_img = '/SAP/BC/WebDynpro/SAP/ZIO_WDC_TLT_IF_MONITORING/questionmark.png'.
  ELSEIF iv_msgty = 'S'.
    rv_msg_img = '/SAP/BC/WebDynpro/SAP/ZIO_WDC_TLT_IF_MONITORING/success_symbol.png'.
  ELSEIF iv_msgty = 'I'.
    rv_msg_img = '/SAP/BC/WebDynpro/SAP/ZIO_WDC_TLT_IF_MONITORING/skip2.png'.
  ELSEIF iv_msgty = 'E'.
    rv_msg_img = '/SAP/BC/WebDynpro/SAP/ZIO_WDC_TLT_IF_MONITORING/error_symbol.png'.
  ENDIF.

ENDMETHOD.

METHOD set_schicht .

  wd_context->get_child_node( name = wd_this->wdctx_parameter )->set_attribute( value = iv_schicht    name = 'SCHICHT' ).

ENDMETHOD.

* +-------------------------------------------------------------------+
* |  supply methods                                                   |
* +-------------------------------------------------------------------+

METHOD supply_planungslog .


  DATA: lt_planungslog TYPE wd_this->elements_planungslog.
  DATA: lv_max_treffer TYPE integer,
        lt_ra_msgty    TYPE TABLE OF Zia_2_LOFPM_RA_STRING_s.
*        ls_range       TYPE Zia_2_LOFPM_RA_STRING_s.

  FIELD-SYMBOLS: <ls_planungslog> LIKE LINE OF lt_planungslog.


  wd_context->get_child_node( name = wd_this->wdctx_parameter )->get_attribute( EXPORTING name = 'MAX_TREFFER'   IMPORTING value = lv_max_treffer ).
*  SELECT * FROM zia_2planungslog
*    INTO CORRESPONDING FIELDS OF TABLE lt_planungslog
*    UP TO lv_max_treffer ROWS
*     WHERE msgty IN lt_ra_msgty.
  lt_planungslog = wd_assist->get_planning_log( iv_max_treffer = lv_max_treffer it_ra_msgty = lt_ra_msgty ).

  " Befülle die erweiterten Felder
  LOOP AT lt_planungslog ASSIGNING <ls_planungslog>.

    " Hole das Nachrichten-Typ Icon
    <ls_planungslog>-msgty_img = wd_this->get_msg_img( iv_msgty = <ls_planungslog>-msgty ).

    " Nachrichtentext aus SE91
    MESSAGE ID <ls_planungslog>-msgid TYPE <ls_planungslog>-msgty NUMBER <ls_planungslog>-msgno WITH <ls_planungslog>-msgv1 <ls_planungslog>-msgv2 <ls_planungslog>-msgv3 <ls_planungslog>-msgv4 INTO <ls_planungslog>-msgtxt.
  ENDLOOP.


* bind all the elements
  node->bind_table( new_items = lt_planungslog      set_initial_elements = abap_true ).

ENDMETHOD.

endclass.
 