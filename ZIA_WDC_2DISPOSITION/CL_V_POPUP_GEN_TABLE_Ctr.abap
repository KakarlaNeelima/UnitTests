class CL_V_POPUP_GEN_TABLE_Ctr implementation.
 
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

method WDDOINIT . "#EC NEEDED
endmethod.

METHOD wddomodifyview .

  DATA: lo_root            TYPE REF TO cl_wd_uielement_container,
 ##NEEDED       li_node            TYPE REF TO if_wd_context_node,
        ls_popup_gen_table TYPE wd_this->element_popup_gen_table.

  lo_root ?= view->get_element( 'TC_TABLE' ).

  wd_context->get_child_node( name = wd_this->wdctx_popup_gen_table )->get_static_attributes( IMPORTING static_attributes = ls_popup_gen_table ).


  DATA: lo_table TYPE REF TO cl_wd_table.

  lo_table = cl_wd_dynamic_tool=>create_table_from_node( ui_parent = lo_root
                                                          table_id  = 'TBL_TABLE'
                                                          node      = ls_popup_gen_table-node_to_schow_as_table ).
  IF lo_table IS NOT INITIAL.
    lo_table->set_visible_row_count( value = -1 ).
  ENDIF.

  wd_this->wd_get_api( )->get_embedding_window( )->set_window_title( title = ls_popup_gen_table-title  ).

ENDMETHOD.

method WDDOONCONTEXTMENU . "#EC NEEDED
endmethod.

endclass.
 