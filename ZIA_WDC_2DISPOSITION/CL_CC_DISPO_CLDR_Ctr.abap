class CL_CC_DISPO_CLDR_Ctr implementation.
 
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

method WDDOEXIT . "#EC NEEDED
endmethod.

METHOD wddoinit .
  wd_this->gi_markings_gbt = NEW zcl_ia_2markings_dispo_gbt( ).
  wd_this->gi_markings_cbt = NEW zcl_ia_2markings_dispo_cbt( ).
ENDMETHOD.

METHOD set_init_data.
  DATA(ls_date_nav_cbt) = VALUE wd_this->element_date_navigator_cbt( ).
  DATA(ls_date_nav_gbt) = VALUE wd_this->element_date_navigator_gbt( ).
  DATA(ls_date_nav)     = VALUE wd_this->element_date_navigator( ).

  DATA(li_date_nav_nd)     = wd_context->get_child_node( name = wd_this->wdctx_date_navigator ).
  DATA(li_date_nav_cbt_nd) = li_date_nav_nd->get_child_node( name = wd_this->wdctx_date_navigator_cbt ).
  DATA(li_date_nav_gbt_nd) = li_date_nav_nd->get_child_node( name = wd_this->wdctx_date_navigator_gbt ).

  zcl_ia_2utilities=>get_date_interval( IMPORTING ev_firstselecteddate = DATA(lv_first_day) ev_startswith = DATA(lv_starts_with) ).

  ls_date_nav-last_klicked_calender = 'DATE_NAVIGATOR_GBT'.         "Set init calendar
  ls_date_nav-perimeter             = 'GBT'.
  ls_date_nav-firstselecteddate     = lv_first_day.
  ls_date_nav-lastselecteddate      = lv_first_day.

  ls_date_nav_gbt-firstselecteddate = lv_first_day.                 "Set init date range for GBT calendar
  ls_date_nav_gbt-lastselecteddate  = lv_first_day.
  ls_date_nav_gbt-startswith        = lv_starts_with.

  ls_date_nav_cbt-firstselecteddate = lv_first_day.                 "Set init date range for CBT calendar
  ls_date_nav_cbt-lastselecteddate  = lv_first_day.
  ls_date_nav_cbt-startswith        = lv_starts_with.

  li_date_nav_nd->set_static_attributes( static_attributes = ls_date_nav ).
  li_date_nav_gbt_nd->set_static_attributes( static_attributes = ls_date_nav_gbt ).
  li_date_nav_cbt_nd->set_static_attributes( static_attributes = ls_date_nav_cbt ).

  wd_this->fire_new_date_selected_evt( ).

  li_date_nav_nd->get_child_node( name = wd_this->wdctx_date_navigator_gbt )->get_child_node( name = wd_this->wdctx_markings_gbt )->invalidate( ).
  li_date_nav_nd->get_child_node( name = wd_this->wdctx_date_navigator_cbt )->get_child_node( name = wd_this->wdctx_markings_cbt )->invalidate( ).

ENDMETHOD.

METHOD set_new_date_selection.
  DATA(ls_date_nav_prmtr) = VALUE wd_this->element_date_navigator_gbt( ).
  DATA(ls_date_nav)       = VALUE wd_this->element_date_navigator( ).


  CHECK io_event IS BOUND.
  DATA(li_date_nav_nd) = wd_context->get_child_node( name = wd_this->wdctx_date_navigator ).

  ls_date_nav-last_klicked_calender = io_event->get_string( EXPORTING name = 'ID' ).
  ls_date_nav-perimeter             =  ls_date_nav-last_klicked_calender+15(3).

  li_date_nav_nd->get_child_node( name = ls_date_nav-last_klicked_calender
                                 )->get_element( )->get_static_attributes( IMPORTING static_attributes = ls_date_nav_prmtr ).

  ls_date_nav-firstselecteddate = ls_date_nav_prmtr-firstselecteddate.   "set new selecteda date range
  ls_date_nav-lastselecteddate  = ls_date_nav_prmtr-lastselecteddate.

  li_date_nav_nd->set_static_attributes( ls_date_nav ).
  wd_this->fire_new_date_selected_evt( ).
ENDMETHOD.

* +-------------------------------------------------------------------+
* |  event handlers                                                   |
* +-------------------------------------------------------------------+

METHOD on_date_selected .
  wd_this->set_new_date_selection( io_event ).
  wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_child_node( name = wd_this->wdctx_legend )->invalidate( ).

ENDMETHOD.

METHOD on_dispo_filter_changed .
  DATA(ls_date_nav)  = VALUE wd_this->element_date_navigator( ).

  DATA(lv_evnt_name) = wdevent->get_name( ).
  wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_static_attributes( IMPORTING static_attributes = ls_date_nav ).

  IF ls_date_nav-perimeter = zif_ia_2_constant=>mc_perim-cbt.
    CHECK lv_evnt_name <>  'CHECK_ERS'.                    "CHECK_ERS and CHECK_BIA are valid only for GBT
    CHECK lv_evnt_name <>  'CHECK_BIA'.
    DATA(lv_invctx_cbt) = abap_true.
  ELSEIF ls_date_nav-perimeter = zif_ia_2_constant=>mc_perim-gbt.
    DATA(lv_invctx_gbt) = abap_true.
  ENDIF.

  IF lv_invctx_cbt = abap_true.
    wd_context->get_child_node( name = wd_this->wdctx_date_navigator
                               )->get_child_node( name = wd_this->wdctx_date_navigator_cbt
                               )->get_child_node( name = wd_this->wdctx_markings_cbt )->invalidate( ).
  ELSEIF lv_invctx_gbt = abap_true.
    wd_context->get_child_node( name = wd_this->wdctx_date_navigator
                               )->get_child_node( name = wd_this->wdctx_date_navigator_gbt
                               )->get_child_node( name = wd_this->wdctx_markings_gbt )->invalidate( ).
  ENDIF.
ENDMETHOD.

METHOD on_refresh_markings .
  DATA(ls_date_nav_perim) = VALUE wd_this->element_date_navigator_gbt( ).
  DATA(ls_date_nav)       = VALUE wd_this->element_date_navigator( ).


  DATA(li_date_nav_nd) = wd_context->get_child_node( name = wd_this->wdctx_date_navigator ).
  li_date_nav_nd->get_static_attributes( IMPORTING static_attributes = ls_date_nav ).
  li_date_nav_nd->get_child_node( name = ls_date_nav-last_klicked_calender )->get_static_attributes( IMPORTING static_attributes = ls_date_nav_perim ).

  IF iv_start_date IS INITIAL OR iv_end_date IS INITIAL.
    zcl_ia_2utilities=>get_date_interval(
      EXPORTING iv_startdatum        =  ls_date_nav_perim-startswith
      IMPORTING ev_firstselecteddate = DATA(lv_start_date)
                ev_lastselecteddate  = DATA(lv_end_date) ).
  ELSE.
    lv_start_date = iv_start_date.
    lv_end_date   = iv_end_date.
  ENDIF.

  IF ls_date_nav-perimeter = 'GBT'.
    wd_this->gi_markings_gbt->refresh( iv_start_date = lv_start_date iv_end_date = lv_end_date ).
    li_date_nav_nd->get_child_node( name = wd_this->wdctx_date_navigator_gbt
                                   )->get_child_node( name = wd_this->wdctx_markings_gbt )->invalidate( ).
  ENDIF.
  IF ls_date_nav-perimeter = 'CBT'.
    wd_this->gi_markings_cbt->refresh( iv_start_date = lv_start_date iv_end_date = lv_end_date ).
    li_date_nav_nd->get_child_node( name = wd_this->wdctx_date_navigator_cbt
                                   )->get_child_node( name = wd_this->wdctx_markings_cbt )->invalidate( ).
  ENDIF.

  ">001< begin +
  li_date_nav_nd->get_child_node( name = wd_this->wdctx_legend )->invalidate( ).
  ">001< end +

ENDMETHOD.

* +-------------------------------------------------------------------+
* |  supply methods                                                   |
* +-------------------------------------------------------------------+

METHOD supply_legend .
  DATA(lt_legend_gbt) = wd_this->gi_markings_gbt->get_legend( ).
  DATA(lt_legend_cbt) = wd_this->gi_markings_cbt->get_legend( ).
  APPEND LINES OF lt_legend_cbt TO lt_legend_gbt.
  SORT lt_legend_gbt BY position.
  DELETE ADJACENT DUPLICATES FROM lt_legend_gbt.

  node->bind_table( new_items = lt_legend_gbt  set_initial_elements = abap_true ).
ENDMETHOD.

METHOD supply_markings_cbt .
  DATA(ls_date_nav_cbt) = VALUE wd_this->element_date_navigator_cbt( ).
  DATA(ls_ui_design)    = VALUE wd_this->element_ui_design( ).
  DATA(lt_markings)     = VALUE wd_this->elements_markings_cbt( ).
  DATA(lv_dropdown_fb)  = VALUE string( ).
  DATA(ls_input)        = VALUE zif_ia_2_markings=>ts_input( ).
  DATA(ls_filters)      = VALUE wd_this->element_prior_selection( ).          ">001< +
  DATA(lt_fachbereiche) = VALUE wd_this->elements_fachbereiche( ).            ">002< +
  DATA(lv_index)        = VALUE int1( ).                                      ">002< +


  wd_context->get_child_node( name = wd_this->wdctx_ui_design )->get_static_attributes( IMPORTING static_attributes = ls_ui_design ).
  wd_context->get_child_node( name = wd_this->wdctx_fachbereiche )->get_lead_selection( )->get_attribute(  EXPORTING name  = 'KTEXT' IMPORTING value = lv_dropdown_fb ).
  wd_context->get_child_node( name = wd_this->wdctx_date_navigator  )->get_child_node( name = wd_this->wdctx_date_navigator_cbt
                             )->get_static_attributes( IMPORTING static_attributes = ls_date_nav_cbt ).
  wd_context->get_child_node( name = wd_this->wdctx_prior_selection )->get_static_attributes( IMPORTING static_attributes = ls_filters ). ">001< +
  wd_context->get_child_node( name = wd_this->wdctx_fachbereiche )->get_static_attributes_table( IMPORTING table = lt_fachbereiche ).     ">002< +

  zcl_ia_2utilities=>get_date_interval(
    EXPORTING iv_startdatum       = ls_date_nav_cbt-startswith
    IMPORTING ev_lastselecteddate = DATA(lv_end_date) ).

  ls_input-start_date = ls_date_nav_cbt-startswith.
  ls_input-end_date   = lv_end_date.
  ls_input-filter_fb  = lv_dropdown_fb.                                         ">002< - ">003< UPD
  IF ls_input-filter_fb IS INITIAL.                                             ">003< +
    lv_index = 1.                                                                 ">003< +
    ls_input-filter_fb  = VALUE #( lt_fachbereiche[ lv_index ]-ktext OPTIONAL ).   ">002< +
  ENDIF.                                                                        ">003< +
  ls_input-modus      = COND #( WHEN ls_ui_design-in_pers_dispo = abap_true THEN zif_ia_2_markings=>mc_modus-pers
                                WHEN ls_ui_design-in_fz_dispo   = abap_true THEN zif_ia_2_markings=>mc_modus-fahrzg ).
  ">001< + begin
  ls_input-filter_ri  = ls_filters-ri.
  ls_input-filter_ji  = ls_filters-ji.
  ls_input-filter_li  = ls_filters-li.
  ls_input-filter_ts  = ls_filters-ts.
  ">001< + end


  lt_markings = wd_this->gi_markings_cbt->get_markings( is_input = ls_input ).
  node->bind_table( new_items = lt_markings  set_initial_elements = abap_true ).

ENDMETHOD.

METHOD supply_markings_gbt .
  DATA(ls_date_nav_gbt) = VALUE wd_this->element_date_navigator_gbt( ).
  DATA(ls_ui_design)    = VALUE wd_this->element_ui_design( ).
  DATA(lt_markings)     = VALUE wd_this->elements_markings_gbt( ).
  DATA(ls_prior_sel)    = VALUE wd_this->element_prior_selection( ).
  DATA(ls_input)        = VALUE zif_ia_2_markings=>ts_input( ).
  DATA(ls_filters)      = VALUE wd_this->element_prior_selection( ).          ">001< +
  DATA(lt_fachbereiche) = VALUE wd_this->elements_fachbereiche( ).            ">002< +
  DATA(lv_index)        = VALUE int1( ).                                      ">002< +

  wd_context->get_child_node( name = wd_this->wdctx_prior_selection )->get_static_attributes(  IMPORTING static_attributes = ls_prior_sel ).
  wd_context->get_child_node( name = wd_this->wdctx_ui_design )->get_static_attributes( IMPORTING static_attributes = ls_ui_design ).
  wd_context->get_child_node( name = wd_this->wdctx_date_navigator  )->get_child_node( name = wd_this->wdctx_date_navigator_gbt
                            )->get_static_attributes( IMPORTING static_attributes = ls_date_nav_gbt ).
  wd_context->get_child_node( name = wd_this->wdctx_prior_selection )->get_static_attributes( IMPORTING static_attributes = ls_filters ). ">001< +
  wd_context->get_child_node( name = wd_this->wdctx_fachbereiche )->get_static_attributes_table( IMPORTING table = lt_fachbereiche ).     ">002< +

  zcl_ia_2utilities=>get_date_interval(
    EXPORTING iv_startdatum       = ls_date_nav_gbt-startswith
    IMPORTING ev_lastselecteddate = DATA(lv_end_date) ).

  ls_input-start_date = ls_date_nav_gbt-startswith.
  ls_input-end_date   = lv_end_date.
  ls_input-modus      = COND #( WHEN ls_ui_design-in_pers_dispo = abap_true THEN zif_ia_2_markings=>mc_modus-pers
                                WHEN ls_ui_design-in_fz_dispo   = abap_true THEN zif_ia_2_markings=>mc_modus-fahrzg ).
  ls_input-filter_bia = ls_prior_sel-bia.
  ls_input-filter_ers = ls_prior_sel-ers.
  lv_index            = ls_prior_sel-fachbereich.
  lv_index            = COND  #( WHEN lv_index = 0 THEN 1 ELSE lv_index ).       ">003< +
  ls_input-filter_fb  = VALUE #(  lt_fachbereiche[ lv_index ]-ktext OPTIONAL ).  ">002< +
  ls_input-filter_ri  = ls_filters-ri.
  ls_input-filter_ji  = ls_filters-ji.
  ls_input-filter_li  = ls_filters-li.
  ls_input-filter_ts  = ls_filters-ts.
  ">001< + end

  lt_markings = wd_this->gi_markings_gbt->get_markings( is_input = ls_input ).
  node->bind_table( new_items = lt_markings set_initial_elements = abap_true ).

ENDMETHOD.

endclass.
 