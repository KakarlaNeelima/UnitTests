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

METHOD wddoinit .
  wd_this->gi_cc_dispo_cldr = wd_this->get_cc_dispo_cldr_ctr( ).

  wd_this->create_custom_styles( ).
ENDMETHOD.

METHOD wddomodifyview .
  wd_this->set_titles( view ).                                                 "Set view titles
  wd_this->create_schicht_rbtn( io_view = view iv_first_time = first_time ).   "Create Schicht Radio Buttons
  wd_this->set_schichtsauftrag( ).
ENDMETHOD.

method WDDOONCONTEXTMENU . "#EC NEEDED
endmethod.

METHOD create_custom_styles.
  DATA(lt_style_prop) = VALUE if_wd_custom_style=>t_style_properties( ).


  DATA(li_custom_style_manager) = wd_comp_controller->wd_get_api( )->get_application( )->get_custom_style_manager( ).

**** start - Schicht Radiobutton Image
  lt_style_prop = VALUE #( ( name = 'backgroundColor' value = 'rgb(255, 128, 0)' ) ).
  li_custom_style_manager->add_custom_style( li_custom_style_manager->create_custom_style( style_class_name = zif_ia_2_wd_constant=>mc_style_class_name-markings_rbimg_plan_gest
                                                                                           library_name     = 'STANDARD'
                                                                                           element_type     = 'IMAGE'
                                                                                           style_properties = lt_style_prop ) ).

  CLEAR lt_style_prop.
  lt_style_prop = VALUE #( ( name = 'backgroundColor' value = 'rgb(0, 102, 204)' ) ).
  li_custom_style_manager->add_custom_style( li_custom_style_manager->create_custom_style( style_class_name = zif_ia_2_wd_constant=>mc_style_class_name-markings_rbimg_dispo_erf
                                                                                           library_name     = 'STANDARD'
                                                                                           element_type     = 'IMAGE'
                                                                                           style_properties = lt_style_prop )  ).

  CLEAR lt_style_prop.
  lt_style_prop = VALUE #( ( name = 'backgroundColor' value = 'rgb(147, 216, 141)' ) ).
  li_custom_style_manager->add_custom_style( li_custom_style_manager->create_custom_style( style_class_name = zif_ia_2_wd_constant=>mc_style_class_name-markings_rbimg_disponiert
                                                                                           library_name     = 'STANDARD'
                                                                                           element_type     = 'IMAGE'
                                                                                           style_properties = lt_style_prop )  ).

  CLEAR lt_style_prop.
  lt_style_prop = VALUE #( ( name = 'backgroundColor' value = 'rgb(0, 255, 0)' ) ).
  li_custom_style_manager->add_custom_style( li_custom_style_manager->create_custom_style( style_class_name = zif_ia_2_wd_constant=>mc_style_class_name-markings_rbimg_freigeben
                                                                                           library_name     = 'STANDARD'
                                                                                           element_type     = 'IMAGE'
                                                                                           style_properties = lt_style_prop )  ).
**** end - Schicht Radiobutton Image

ENDMETHOD.

METHOD create_schicht_rbtn .
  DATA(lt_schichten)  = VALUE wd_this->elements_schichten_data( ).
  DATA(ls_schichten)  = VALUE wd_this->element_schichten( ).
  ##NEEDED DATA(ls_date_nav)   = VALUE wd_this->element_date_navigator( ).     ">002< +

  ">002< + begin (introduced because of performance)
  IF wd_comp_controller->get_rebuild_schicht_rbtn( ) IS INITIAL AND  "Change >003<
     iv_first_time IS INITIAL.
    RETURN.
  ENDIF.                                              ">002< + end

  wd_comp_controller->set_rebuild_schicht_rbtn( abap_false ). "Change >003<

  wd_context->get_child_node( name = wd_this->wdctx_schichten
                             )->get_child_node( name = wd_this->wdctx_schichten_data
                             )->get_static_attributes_table( IMPORTING table = lt_schichten ).
  wd_context->get_child_node( name = wd_this->wdctx_schichten )->get_static_attributes( IMPORTING static_attributes = ls_schichten ).

  wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_static_attributes( IMPORTING static_attributes = ls_date_nav ). ">002< +

  DATA(lo_container) = CAST cl_wd_uielement_container( io_view->get_element( 'TC_FILTER_SCHICHT_RB' ) ).
  lo_container->remove_all_children( ).

  LOOP AT lt_schichten ASSIGNING FIELD-SYMBOL(<ls_schichten>)   WHERE is_visible = abap_true.  " >001< + (mod)
    DATA(ls_schicht) = <ls_schichten>-schicht_object->get_data( ).
    DATA(lv_tabix)   = sy-tabix.

    "1.  Add Radio Button
    CALL METHOD cl_wd_radiobutton=>new_radiobutton
      EXPORTING
        id                = |RBTN_SCHICHT_| & |{ ls_schicht-zschicht }|
        bind_selected_key = 'SCHICHTEN.RB_SELECTED_KEY'
        key_to_select     = CONV #( ls_schicht-zschicht )
        on_select         = 'PROCESS_EVENT'
      RECEIVING
        control           = DATA(lo_radiobutton).
    ##NEEDED   DATA(lo_flow_data) = cl_wd_flow_data=>new_flow_data( element = lo_radiobutton cell_design = 00 v_gutter = 01 ).
    ls_schichten-rb_selected_key = COND #( WHEN lv_tabix = 1 THEN ls_schicht-zschicht ELSE ls_schichten-rb_selected_key ).  ">002< +
    lo_container->add_child( lo_radiobutton ).

*    2. Add Marking colour square
    CALL METHOD cl_wd_image=>new_image
      EXPORTING
        id      = |IMG_SCHICHT_| & |{ ls_schicht-zschicht }|
        height  = '15'
        width   = '15'
        source  = wd_this->get_markings_rbtn_img( <ls_schichten>-schicht_object )             ">002<  +
      RECEIVING
        control = DATA(lo_image).

    lo_flow_data = cl_wd_flow_data=>new_flow_data( element = lo_image cell_design = 00 ).
    lo_container->add_child( lo_image ).

    "3. Link to action - Schicht Beschreibung
    CALL METHOD cl_wd_link_to_action=>new_link_to_action
      EXPORTING
        id        = |LTA_RBTN_SCHICHT_| & |{ ls_schicht-zschicht }|
        bind_text = |SCHICHTEN.SCHICHTEN_DATA.| & |{ lv_tabix }| & |.BESCHREIBUNG|
        on_action = 'PROCESS_EVENT'
        text      = <ls_schichten>-beschreibung
        view      = io_view
      RECEIVING
        control   = DATA(lo_link_to_action).

    DATA(lt_params) = VALUE wdr_name_value_list( ( name = zif_ia_2_wd_constant=>mc_param_name-schicht_id value = ls_schicht-zschicht ) )  .
    lo_link_to_action->map_on_action( EXPORTING parameters = lt_params ).
    lo_flow_data = cl_wd_flow_data=>new_flow_data( element = lo_link_to_action  ).
    lo_container->add_child( lo_link_to_action ).

    "4.Text - Schicht Bezeichnung
    DATA(lv_bezeichnung) = <ls_schichten>-schicht_object->get_bezeichnung_schicht( ).
    CONDENSE lv_bezeichnung.
    SHIFT lv_bezeichnung BY 1 PLACES LEFT.
    CALL METHOD cl_wd_text_view=>new_text_view
      EXPORTING
        text    = lv_bezeichnung
      RECEIVING
        control = DATA(lo_text_view).

    lo_flow_data = cl_wd_flow_data=>new_flow_data( element = lo_text_view cell_design = 00  ).
    lo_container->add_child( lo_text_view ).

  ENDLOOP.

  wd_comp_controller->set_new_selected_schicht( iv_schicht_id = CONV #( ls_schichten-rb_selected_key ) ).  ">002<  +

ENDMETHOD.

METHOD get_markings_rbtn_img .
  CONSTANTS lc_img_disponiert              TYPE string VALUE  'Disponiert_rbtn.png'.
  CONSTANTS lc_img_disposition_erfordelich TYPE string VALUE  'Disposition_erfordelich_rbtn.png'.
  CONSTANTS lc_img_planung_gestartet       TYPE string VALUE  'Planung_gestartet_rbtn.png'.
  CONSTANTS lc_img_schicht_freigegeben     TYPE string VALUE  'Schicht_Freigegeben_rbtn.png'.


  CASE io_schicht->get_data( )-zzperi.
    WHEN zif_ia_2_constant=>mc_perim-gbt.
      DATA(lv_marking) = wd_this->gi_cc_dispo_cldr->gi_markings_gbt->get_schicht_marking( io_schicht ).
    WHEN zif_ia_2_constant=>mc_perim-cbt.
      lv_marking = wd_this->gi_cc_dispo_cldr->gi_markings_cbt->get_schicht_marking( io_schicht ).
    WHEN OTHERS.
      RETURN.
  ENDCASE.

  rv_data = COND #(
    WHEN lv_marking = cl_wd_date_nav_marking=>e_day_semantics-criticalvalue_medium    "Planung gestartet - Peach
    THEN lc_img_planung_gestartet
    WHEN lv_marking = cl_wd_date_nav_marking=>e_day_semantics-calendar_aqua       "Disposition erforderlich - Blue
    THEN lc_img_disposition_erfordelich
    WHEN lv_marking = cl_wd_date_nav_marking=>e_day_semantics-goodvalue_dark    "Disponiert - Dark Green
    THEN lc_img_disponiert
    WHEN lv_marking = cl_wd_date_nav_marking=>e_day_semantics-goodvalue_light   "Schicht freigegeben- Light Green
    THEN lc_img_schicht_freigegeben ).
ENDMETHOD.

METHOD get_marking_style_class.

  CASE io_schicht->get_data( )-zzperi.
    WHEN 'GBT'.
      DATA(lv_marking) = wd_this->gi_cc_dispo_cldr->gi_markings_gbt->get_schicht_marking( io_schicht ).
    WHEN 'CBT'.
      lv_marking = wd_this->gi_cc_dispo_cldr->gi_markings_cbt->get_schicht_marking( io_schicht ).
    WHEN OTHERS.
      RETURN.
  ENDCASE.

  rv_style_class = COND #(
    WHEN lv_marking = cl_wd_date_nav_marking=>e_day_semantics-criticalvalue_medium    "Planung gestartet - Peach
      THEN zif_ia_2_wd_constant=>mc_style_class_name-markings_rbimg_plan_gest
    WHEN lv_marking = cl_wd_date_nav_marking=>e_day_semantics-calendar_aqua       "Disposition erforderlich - Blue
      THEN zif_ia_2_wd_constant=>mc_style_class_name-markings_rbimg_dispo_erf
    WHEN lv_marking = cl_wd_date_nav_marking=>e_day_semantics-goodvalue_dark    "Disponiert - Green
      THEN zif_ia_2_wd_constant=>mc_style_class_name-markings_rbimg_disponiert
    WHEN lv_marking = cl_wd_date_nav_marking=>e_day_semantics-calendar_rose            "Schicht freigegeben- Yellow
      THEN zif_ia_2_wd_constant=>mc_style_class_name-markings_rbimg_freigeben
  ).
ENDMETHOD.

METHOD set_schichtsauftrag.
  DATA(ls_schichten) = VALUE wd_this->element_schichten( ).
  DATA(lt_schichten) = VALUE wd_this->elements_schichten_data( ).

  IF wd_comp_controller->go_schicht IS NOT BOUND.
    RETURN.
  ENDIF.

  wd_context->get_child_node( name = wd_this->wdctx_schichten
    )->get_child_node( name = wd_this->wdctx_schichten_data
    )->get_static_attributes_table( IMPORTING table = lt_schichten ).

  wd_context->get_child_node( name = wd_this->wdctx_schichten )->get_static_attributes( IMPORTING static_attributes = ls_schichten ).

  ##WARN_OK
  ls_schichten-schichtsauftrag = VALUE #( lt_schichten[ schicht_id = ls_schichten-rb_selected_key ]-schichtsauftrag ).
  wd_context->get_child_node( name = wd_this->wdctx_schichten )->set_static_attributes( static_attributes = ls_schichten ).

ENDMETHOD.

METHOD set_titles.
  DATA(ls_ui_design) = VALUE wd_this->element_ui_design( ).
  DATA(ls_date_nav)  = VALUE wd_this->element_date_navigator( ).


  wd_context->get_child_node( name = wd_this->wdctx_ui_design )->get_static_attributes( IMPORTING static_attributes = ls_ui_design ).
  wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_static_attributes( IMPORTING static_attributes = ls_date_nav ).

  DATA(lv_text) = COND string( WHEN ls_ui_design-in_pers_dispo = abap_true THEN cl_wd_utilities=>get_otr_text_by_alias( 'ZIA_2GBT_PG2/DISPOSITION' )
                               WHEN ls_ui_design-in_fz_dispo   = abap_true THEN cl_wd_utilities=>get_otr_text_by_alias( 'ZIA_2GBT_PG2/VEHICLE_DISPATCH' ) ).

*  DATA(lo_page_header_filter) = CAST cl_wd_page_header( io_view->get_element( id = 'PAGEHEADER_FILTERS' ) ).
*  lo_page_header_filter->set_title( value = |{ lv_text } - { ls_date_nav-perimeter } / { zcl_ia_2utilities=>get_dats_as_formated_string( ls_date_nav-firstselecteddate ) }| ).

  DATA(lo_text_view) = CAST cl_wd_text_view( io_view->get_element( id = 'TH_DISPOSEC_TEXT' ) ).
  lo_text_view->set_text( value = |{ lv_text } - { ls_date_nav-perimeter } / { zcl_ia_2utilities=>get_dats_as_formated_string( ls_date_nav-firstselecteddate ) }| ).

  DATA(lo_page_header_date) = CAST cl_wd_page_header( io_view->get_element( id = 'PAGEHEADER_DATE_NAV' ) ).
  lo_page_header_date->set_hide_title( EXPORTING value = abap_true ).

ENDMETHOD.

* +-------------------------------------------------------------------+
* |  event handlers                                                   |
* +-------------------------------------------------------------------+

METHOD evt_to_frzg_dispo .
  wd_this->fire_to_frzg_dispo_plg( ).
ENDMETHOD.

METHOD evt_to_pers_dispo .
  wd_this->fire_to_pers_dispo_plg( ).
ENDMETHOD.

method ONACTIONLTA_SCHICHTSAUFTRAG . "#EC NEEDED
endmethod.

method ONACTIONPROCESS_EVENT .
   wd_comp_controller->z_pe_main( io_event = wdevent ).
endmethod.

METHOD on_filter_changed .
  wd_comp_controller->set_rebuild_schicht_rbtn( abap_true ).
ENDMETHOD.

METHOD on_new_date_selected .
  wd_comp_controller->set_rebuild_schicht_rbtn( abap_true ).
ENDMETHOD.

* +-------------------------------------------------------------------+
* |  supply methods                                                   |
* +-------------------------------------------------------------------+

method SUPPLY_SCHICHTEN_DATA . "#EC NEEDED
endmethod.

endclass.
 