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

  wd_this->mi_window = li_window_manager->create_window( window_name       = `W_MAIN`
                                                         title             = cl_wd_utilities=>get_otr_text_by_alias( alias = `ZIA_2GBT_PG2/QUALIFICATION_ADD` )
                                                         close_button      = abap_false
                                                         button_kind       = if_wd_window=>co_buttons_okcancel
                                                         close_in_any_case = abap_true
                                                         is_resizable      = abap_false ).

  wd_this->mi_window->open( ).

ENDMETHOD.

METHOD get_qualification .
  DATA lo_assist TYPE REF TO zcl_ia_2lofpm_clh_wd_assist.
  wd_context->get_child_node( name = wd_this->wdctx_qualification
             )->get_static_attributes( IMPORTING static_attributes = rs_qualification ).

  TRY .
      DATA(lv_schicht) = wd_this->mi_schicht->get_id( ).
      lo_assist = NEW #( ).
      rs_qualification = lo_assist->get_sf_quali( iv_shift = lv_schicht iv_arbpl = rs_qualification-arbpl ).
*      SELECT SINGLE objty AS zobjty, objid AS zobjid
*        INTO CORRESPONDING FIELDS OF @rs_qualification
*        FROM zia_2sf_quali
*        WHERE zschicht = @lv_schicht
*          AND arbpl    = @rs_qualification-arbpl.

      CHECK rs_qualification-zobjid IS INITIAL.

*      SELECT SINGLE objty AS zobjty, objid AS zobjid
*        INTO CORRESPONDING FIELDS OF @rs_qualification
*        FROM zia_cds_c_2_stdqpara
*        WHERE zzperi = @rs_qualification-zzperi
*          AND arbpl  = @rs_qualification-arbpl.
      rs_qualification = lo_assist->get_std_para( is_qualification = rs_qualification ).



    ##NO_HANDLER   CATCH cx_no_check.
  ENDTRY.

ENDMETHOD.

METHOD invalidate_context .
  wd_context->get_child_node( name = wd_this->wdctx_qualification )->invalidate( ).
ENDMETHOD.

METHOD open .

  wd_this->mi_parameters = ii_parameters.
  wd_this->mi_schicht = io_schicht.

  wd_this->invalidate_context( ).

  wd_this->set_perimeter( iv_perimeter ).

  wd_this->create_and_open_window( ).
ENDMETHOD.

METHOD raise_qualification_selected .

  DATA(ls_qualification) = wd_this->get_qualification( ).

  wd_this->fire_qualif_selected_evt( is_qualification = ls_qualification
                                     ii_parameters    = wd_this->mi_parameters ).
ENDMETHOD.

METHOD set_perimeter .

  wd_context->get_child_node( wd_this->wdctx_qualification
           )->set_attribute( name  = 'ZZPERI'
                             value = iv_perimeter ).

  SET PARAMETER ID 'ZIA_2PERIMETER' FIELD iv_perimeter.
ENDMETHOD.

METHOD subscribe_to_button_events .
  wd_this->mi_window->subscribe_to_button_event( button      = if_wd_window=>co_button_ok
                                                  button_text = cl_wd_utilities=>get_otr_text_by_alias( alias = `ZIA_2GBT_PG2/ADDED` )
                                                  action_view = ii_view_controller
                                                  action_name = iv_action
                                                ).

ENDMETHOD.

endclass.
 