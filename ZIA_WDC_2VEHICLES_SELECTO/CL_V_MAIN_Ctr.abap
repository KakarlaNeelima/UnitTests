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

method WDDOINIT . "#EC NEEDED
endmethod.

method WDDOMODIFYVIEW . "#EC NEEDED
endmethod.

method WDDOONCONTEXTMENU . "#EC NEEDED
endmethod.

METHOD get_fahrzeug_type_elem .
  TRY .
      DATA(li_fztype_node) = wd_context->get_child_node( name = wd_this->wdctx_fahrzeug_type ).
      ri_context_element = li_fztype_node->get_element( iv_index ).

    ##NO_HANDLER   CATCH cx_sy_ref_is_initial.
  ENDTRY.
ENDMETHOD.

METHOD spin_fahrzeug_counter .
  TRY .
      DATA(li_fztype_elem) = wd_this->get_fahrzeug_type_elem( iv_index ).

      DATA(lv_fz_count) = VALUE wd_this->element_fahrzeug_type-fz_count( ).

      li_fztype_elem->get_attribute( EXPORTING name = `FZ_COUNT` IMPORTING value = lv_fz_count ).

      CASE iv_sign.
        WHEN `-`.
          IF lv_fz_count > 0.
            lv_fz_count = lv_fz_count - 1.
          ENDIF.
        WHEN `+`.
          IF lv_fz_count < 9.
            lv_fz_count = lv_fz_count + 1.
          ENDIF.
      ENDCASE.

      li_fztype_elem->set_attribute( EXPORTING name = `FZ_COUNT` value = lv_fz_count ).

    ##NO_HANDLER   CATCH cx_sy_ref_is_initial.
  ENDTRY.
ENDMETHOD.

* +-------------------------------------------------------------------+
* |  event handlers                                                   |
* +-------------------------------------------------------------------+

METHOD onactiondecrement .
  DATA(lv_index) = wdevent->get_context_element( name = 'CONTEXT_ELEMENT' )->get_index( ).

  wd_this->spin_fahrzeug_counter( iv_index = lv_index iv_sign = `-` ).
ENDMETHOD.

METHOD onactionincrement .
  DATA(lv_index) = wdevent->get_context_element( name = 'CONTEXT_ELEMENT' )->get_index( ).

  wd_this->spin_fahrzeug_counter( iv_index = lv_index iv_sign = `+` ).
ENDMETHOD.

endclass.
 