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

method WDDOINIT .
    wd_this->set_init_data( ).
endmethod.

method WDDOPOSTPROCESSING . "#EC NEEDED
endmethod.

METHOD check_auth_erhaltungsplaner .
  AUTHORITY-CHECK OBJECT 'ZIA_2PLAN' ID 'ZIA_2ACTVT' FIELD '02'.
  IF sy-subrc = 0.
    rv_authority = abap_true.
  ENDIF.
ENDMETHOD.

METHOD exc_on_btn_dispo_speichern .
  wd_this->fire_btn_dispo_speichern_evt( ).

  wd_this->set_rebuild_schicht_rbtn( abap_true ).
ENDMETHOD.

METHOD exc_on_btn_edit_mode .
  ##NEEDED DATA(ls_ui_design) = VALUE wd_this->element_ui_design( ).


  IF wd_this->go_schicht IS NOT BOUND.
    RETURN.
  ENDIF.

  wd_this->go_schicht->reload( ).

  IF wd_this->go_schicht->get_status( ) <> zif_ia_2_wrkshft_status=>mc_disposition_released.   "Check Schicht status = S20
    ##NEEDED   MESSAGE e132(zia_2_real) INTO DATA(lv_dummy).
    wd_this->go_message_manager->display_sys_message( ).
    RETURN.
  ENDIF.

  IF wd_this->gv_edit_mode = abap_false.
    TRY.
        zcl_ia_2utilities2=>check_authority_disponent( '02' ).        ">001< +                        "Check the authorization
        wd_this->gv_edit_mode = abap_true.
      CATCH zcx_ia_2failure.
        wd_this->go_message_manager->display_sys_message( ).
    ENDTRY.
  ELSE.
    wd_this->gv_edit_mode = abap_false.
  ENDIF.

  wd_context->get_child_node( name = wd_this->wdctx_ui_design )->get_static_attributes( IMPORTING static_attributes = ls_ui_design ).
  IF ls_ui_design-in_fz_dispo = abap_true.
    IF wd_this->gv_edit_mode = abap_true AND ( wd_this->go_schicht->get_parameter( )->get_data( )-supply_type =
      zif_ia_2_constant=>mc_supply_type-keine_fahrt OR wd_this->go_schicht->get_parameter( )->get_data( )-supply_type =
      zif_ia_2_constant=>mc_supply_type-entsorgung ) .
      wd_this->gv_edit_mode = abap_false.
      ##NEEDED  MESSAGE e105(zia_2_real) INTO DATA(lv_msg).
      wd_this->go_message_manager->display_sys_message( ).
    ENDIF.
  ENDIF.

  wd_this->set_ui_visibility( io_event = io_event ).
  wd_this->fire_refresh_dispo_evt( ).
  wd_this->fire_edit_button_evt( wd_this->gv_edit_mode ).
ENDMETHOD.

METHOD exc_on_btn_frzg .
  wd_this->gv_edit_mode = abap_false.
  wd_this->set_ui_visibility( io_event = io_event ).
  wd_this->fire_to_frzg_dispo_evt( wd_this->gv_edit_mode ).
  wd_this->fire_refresh_markings_evt( ).
ENDMETHOD.

METHOD exc_on_btn_pers .
  wd_this->gv_edit_mode = abap_false.
  wd_this->set_ui_visibility( io_event = io_event ).
  wd_this->fire_to_pers_dispo_evt( wd_this->gv_edit_mode ).    "CC_DISPO_PERS
  wd_this->fire_refresh_markings_evt( ).

ENDMETHOD.

METHOD exc_on_date_select .
  wd_this->gv_edit_mode = abap_false.
  wd_this->set_ui_visibility( io_event = io_event ).
  wd_this->fire_date_selected_evt( io_event ).

ENDMETHOD.

METHOD exc_on_filter .
  DATA(ls_date_nav)       = VALUE wd_this->element_date_navigator_gbt( ).
  DATA(lt_schichten_data) = VALUE wd_this->elements_schichten_data( ).


  wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_static_attributes( IMPORTING static_attributes = ls_date_nav ).
  wd_context->get_child_node( name = wd_this->wdctx_schichten )->get_child_node( name = wd_this->wdctx_schichten_data )->get_static_attributes_table( IMPORTING table = lt_schichten_data ).

  "Update prior selection
  wd_this->update_prior_selection( io_event ).

  "Filter Schichten
  wd_this->filter_schichten( CHANGING ct_data = lt_schichten_data ).

  wd_context->get_child_node( name = wd_this->wdctx_schichten )->get_child_node( name = wd_this->wdctx_schichten_data )->bind_table( EXPORTING new_items = lt_schichten_data ).
  wd_this->fire_filter_changed_evt( ).
  wd_this->fire_refresh_markings_evt( iv_start_date = ls_date_nav-firstselecteddate iv_end_date = ls_date_nav-firstselecteddate ).

ENDMETHOD.

METHOD exc_on_filter_gen .
  DATA(lt_schichten_data) = VALUE wd_this->elements_schichten_data( ).
  DATA(ls_date_nav)       = VALUE wd_this->element_date_navigator_gbt( ).


  wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_static_attributes( IMPORTING static_attributes = ls_date_nav ).
  wd_context->get_child_node( name = wd_this->wdctx_schichten )->get_child_node( name = wd_this->wdctx_schichten_data )->get_static_attributes_table( IMPORTING table = lt_schichten_data ).
  wd_this->filter_schichten( CHANGING ct_data = lt_schichten_data ).
  wd_context->get_child_node( name = wd_this->wdctx_schichten )->get_child_node( name = wd_this->wdctx_schichten_data )->bind_table( new_items = lt_schichten_data set_initial_elements = abap_true ).
  wd_this->gi_personalization_ctr->save_new( ).
  wd_this->fire_filter_changed_evt( ).
  wd_this->fire_refresh_markings_evt( iv_start_date = ls_date_nav-firstselecteddate iv_end_date = ls_date_nav-firstselecteddate ).

ENDMETHOD.

METHOD exc_on_link_to_schichtsauftrag.
  DATA(ls_schichten)      = VALUE wd_this->element_schichten( ).

  wd_context->get_child_node( name = wd_this->wdctx_schichten )->get_static_attributes( IMPORTING static_attributes = ls_schichten ).

  DATA(lo_assist) = NEW zcl_ia_2lofpm_clh_wd_assist( ).

  lo_assist->webgui_simple_call_transaction( EXPORTING iv_tcode    = 'IW33'
                                                      iv_okcode   = '/0'
                                                      iv_parnam   = 'CAUFVD-AUFNR'
                                                      iv_parval   = CONV string( ls_schichten-schichtsauftrag )
                                                      ii_comp_api = wd_this->wd_get_api( ) ).

ENDMETHOD.

METHOD exc_on_lta_rbtn_schicht .
  DATA(ls_schichten)      = VALUE wd_this->element_schichten( ).
  DATA(lt_schichten_data) = VALUE wd_this->elements_schichten_data( ).

  wd_context->get_child_node( name = wd_this->wdctx_schichten
                             )->get_child_node( name = wd_this->wdctx_schichten_data
                             )->get_static_attributes_table( IMPORTING table = lt_schichten_data ).

  DATA(lv_schicht_id) = io_event->get_string( name = zif_ia_2_wd_constant=>mc_param_name-schicht_id ).

  IF wd_this->go_schicht IS BOUND.
    wd_this->go_schicht->unlock( ).
    TRY.
        wd_this->go_schicht->unlock_sub_objects( ).
      ##NO_HANDLER     CATCH zcx_ia_2failure.
    ENDTRY.
  ENDIF.

  TRY.
      FREE wd_this->go_schicht.
      ##WARN_OK
      wd_this->go_schicht          = lt_schichten_data[ schicht_id = lv_schicht_id ]-schicht_object.
      ls_schichten-rb_selected_key = wd_this->go_schicht->get_id( ).
    ##NO_HANDLER   CATCH cx_sy_itab_line_not_found.
  ENDTRY.

  ">001<  + begin
  IF wd_this->go_schicht IS BOUND.
    IF NOT wd_this->go_schicht->is_empty( ).
      wd_this->fire_lta_rbtn_schicht_evt( wd_this->go_schicht ).
    ENDIF.
  ENDIF.
  ">001<  + end
*  wd_this->gv_edit_mode = abap_false.
  IF wd_this->gv_edit_mode = abap_false.
    TRY.
        zcl_ia_2utilities2=>check_authority_disponent( '02' ).        ">001< +                        "Check the authorization
        wd_this->gv_edit_mode = abap_false.
      CATCH zcx_ia_2failure.
        wd_this->go_message_manager->display_sys_message( ).
    ENDTRY.
  ELSE.
    wd_this->gv_edit_mode = abap_false.
  ENDIF.

  wd_context->get_child_node( name = wd_this->wdctx_schichten )->set_static_attributes( static_attributes = ls_schichten ).
  wd_context->get_child_node( name = wd_this->wdctx_arbeitsstellen )->invalidate( ).
  wd_this->set_ui_visibility( io_event = io_event ).
  wd_this->fire_edit_button_evt( wd_this->gv_edit_mode ).
  wd_this->fire_refresh_dispo_evt( io_schicht = wd_this->go_schicht iv_all = abap_true ).
  wd_this->fire_new_schicht_selected_evt( wd_this->go_schicht ).

ENDMETHOD.

METHOD exc_on_rbtn_schicht .
  DATA(ls_schichten)      = VALUE wd_this->element_schichten( ).
  DATA(lt_schichten_data) = VALUE wd_this->elements_schichten_data( ).


  wd_context->get_child_node( name = wd_this->wdctx_schichten )->get_static_attributes( IMPORTING static_attributes = ls_schichten ).
  wd_context->get_child_node( name = wd_this->wdctx_schichten )->get_child_node( name = wd_this->wdctx_schichten_data
                                                              )->get_static_attributes_table( IMPORTING table = lt_schichten_data ).


  IF wd_this->go_schicht IS BOUND.
    wd_this->go_schicht->unlock( ).
    TRY.
        wd_this->go_schicht->unlock_sub_objects( ).
      ##NO_HANDLER     CATCH zcx_ia_2failure.
    ENDTRY.
  ENDIF.

  TRY.
      FREE wd_this->go_schicht.
      ##WARN_OK
      wd_this->go_schicht          = lt_schichten_data[ schicht_id = ls_schichten-rb_selected_key ]-schicht_object.
      ls_schichten-rb_selected_key = wd_this->go_schicht->get_id( ).
    ##NO_HANDLER   CATCH cx_sy_itab_line_not_found.
  ENDTRY.
  IF wd_this->gv_edit_mode = abap_false.
    TRY.
        zcl_ia_2utilities2=>check_authority_disponent( '02' ).        ">001< +                        "Check the authorization
        wd_this->gv_edit_mode = abap_false.
      CATCH zcx_ia_2failure.
        wd_this->go_message_manager->display_sys_message( ).
    ENDTRY.
  ELSE.
    wd_this->gv_edit_mode = abap_false.
  ENDIF.

  wd_context->get_child_node( name = wd_this->wdctx_schichten )->set_static_attributes( static_attributes = ls_schichten ).
  wd_context->get_child_node( name = wd_this->wdctx_arbeitsstellen )->invalidate( ).
  wd_this->set_ui_visibility( io_event = io_event ).
  wd_this->fire_edit_button_evt( wd_this->gv_edit_mode ).
  wd_this->fire_refresh_dispo_evt( io_schicht = wd_this->go_schicht iv_all = abap_true ).
  wd_this->fire_new_schicht_selected_evt( wd_this->go_schicht ).

ENDMETHOD.

METHOD exc_on_start_date_changed.
  DATA(ls_date_nav)       = VALUE wd_this->element_date_navigator( ).


  DATA(li_date_nav_nd) = wd_context->get_child_node( name = wd_this->wdctx_date_navigator ).
  li_date_nav_nd->get_static_attributes( IMPORTING static_attributes = ls_date_nav ).
  ls_date_nav-last_klicked_calender = io_event->get_string( EXPORTING name = 'ID' ).
  ls_date_nav-perimeter             = ls_date_nav-last_klicked_calender+15(3).
  ls_date_nav-firstselecteddate     = io_event->get_string( EXPORTING name = 'START_DATE' ).
  ls_date_nav-lastselecteddate      = io_event->get_string( EXPORTING name = 'START_DATE' ).
  li_date_nav_nd->set_static_attributes( static_attributes = ls_date_nav ).

  wd_this->fire_refresh_markings_evt( ).
  wd_this->set_ui_visibility( io_event = io_event ).

ENDMETHOD.

METHOD exit_cockpit .
  IF wd_this->go_schicht IS BOUND.
    wd_this->go_schicht->unlock( ).
  ENDIF.
ENDMETHOD.

METHOD filter_schichten .
  DATA(ls_schicht_data) = VALUE zia_2_dispo_shift_data_s( ).


  "Set visibility of all Schichts as true
  ls_schicht_data-is_visible = abap_true.
  MODIFY ct_data FROM ls_schicht_data TRANSPORTING is_visible WHERE is_visible = abap_false.

  "Filter Eiz id
  wd_this->filter_schichten_eiz( CHANGING ct_data = ct_data ).

  "Filter Fachbereich
  wd_this->filter_schichten_fb( CHANGING ct_data = ct_data ).

  "Filter Intervallart
  wd_this->filter_schichten_intrvl( CHANGING ct_data = ct_data ).
ENDMETHOD.

METHOD filter_schichten_eiz .
  DATA(ls_filter) = VALUE wd_this->element_prior_selection( ).
  DATA lo_arbstl_i  TYPE REF TO cl_object_collection_iterator.


  wd_context->get_child_node( name = wd_this->wdctx_prior_selection )->get_static_attributes( IMPORTING static_attributes = ls_filter ).

  LOOP AT ct_data ASSIGNING FIELD-SYMBOL(<ls_data>) WHERE schicht_object IS BOUND AND is_visible = abap_true.
    CHECK <ls_data>-schicht_object->get_data( )-zzperi = zif_ia_2_constant=>mc_perim-gbt.   "Check only for GBT
    DATA(lv_is_visible) = VALUE abap_bool( ).
    lo_arbstl_i = CAST #( <ls_data>-schicht_object->get_arbeitsstellen( )->get_values_iterator( ) ).
    WHILE lo_arbstl_i->has_next( ) = abap_true.
      DATA(lo_arbstl) = CAST zcl_ia_2wrkplace( lo_arbstl_i->get_next( ) ).
      DATA(lv_eiz)    = lo_arbstl->get_data( )-zid_eiz.
      IF lv_eiz = zif_ia_2_constant=>mc_eizid_gbtn AND ls_filter-ers = abap_true OR
         lv_eiz = zif_ia_2_constant=>mc_eizid_gbts AND ls_filter-bia = abap_true.
        lv_is_visible = abap_true.
        EXIT.
      ENDIF.
    ENDWHILE.
    <ls_data>-is_visible = lv_is_visible.
  ENDLOOP.
ENDMETHOD.

METHOD filter_schichten_fb .
  DATA(ls_filter)         = VALUE wd_this->element_prior_selection( ).
  DATA(lt_fachbereiche)   = VALUE wd_this->elements_fachbereiche( ).
  DATA(lv_fb)             = VALUE string( ).
  DATA(lv_index)          = VALUE int1( ).
  DATA lo_arbeitsstelle_i TYPE REF TO cl_object_collection_iterator.
  DATA lo_sitzplaetze_i   TYPE REF TO cl_object_collection_iterator.


  wd_context->get_child_node( name = wd_this->wdctx_prior_selection )->get_static_attributes( IMPORTING static_attributes = ls_filter ).
  wd_context->get_child_node( name = wd_this->wdctx_fachbereiche )->get_static_attributes_table( IMPORTING table = lt_fachbereiche ).

  lv_index = ls_filter-fachbereich.
  lv_fb    = VALUE #(  lt_fachbereiche[ lv_index ]-ktext OPTIONAL ).

  LOOP AT ct_data ASSIGNING FIELD-SYMBOL(<ls_data>) WHERE schicht_object IS BOUND AND is_visible = abap_true.
    lo_arbeitsstelle_i = CAST #( <ls_data>-schicht_object->get_arbeitsstellen( )->get_values_iterator( ) ).
    WHILE lo_arbeitsstelle_i->has_next( ) = abap_true.
      DATA(lo_arbstl) = CAST zcl_ia_2wrkplace( lo_arbeitsstelle_i->get_next( ) ).

      IF lv_fb <> cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/ALL_SCHEDULING_AREAS' ).
        DATA(lv_is_visible) = VALUE abap_bool( ).
        lo_sitzplaetze_i = CAST #( lo_arbstl->get_sitzplaetze( )->get_values_iterator( ) ).
        WHILE lo_sitzplaetze_i->has_next( ) = abap_true.
          DATA(lo_sitzplaetz) = CAST zcl_ia_2seat( lo_sitzplaetze_i->get_next( ) ).
          CHECK lv_fb = lo_sitzplaetz->get_fachbereich( ).
          lv_is_visible = abap_true.
          EXIT.
        ENDWHILE.
        <ls_data>-is_visible = lv_is_visible.
      ENDIF.
      CHECK <ls_data>-is_visible = abap_true.
      EXIT.
    ENDWHILE.
  ENDLOOP.

ENDMETHOD.

METHOD filter_schichten_intrvl .
  DATA(ls_filter) = VALUE wd_this->element_prior_selection( ).

  wd_context->get_child_node( name = wd_this->wdctx_prior_selection )->get_static_attributes( IMPORTING static_attributes = ls_filter ).

  LOOP AT ct_data ASSIGNING FIELD-SYMBOL(<ls_data>) WHERE is_visible = abap_true.
    DATA(lt_sp_schicht)  = <ls_data>-schicht_object->get_sp_schicht( ).
    <ls_data>-is_visible = abap_false.

    IF ls_filter-ri = abap_true.
      IF line_exists( lt_sp_schicht[ zintervallart = zif_ia_2_constant=>mc_intervallart-ri ] ).
        <ls_data>-is_visible = abap_true.
        CONTINUE.
      ENDIF.
    ENDIF.

    IF ls_filter-ji = abap_true.
      IF line_exists( lt_sp_schicht[ zintervallart = zif_ia_2_constant=>mc_intervallart-ji ] ).
        <ls_data>-is_visible = abap_true.
        CONTINUE.
      ENDIF.
    ENDIF.

    IF ls_filter-li = abap_true.
      IF line_exists( lt_sp_schicht[ zintervallart = zif_ia_2_constant=>mc_intervallart-li ] ).
        <ls_data>-is_visible = abap_true.
        CONTINUE.
      ENDIF.
    ENDIF.

    IF ls_filter-ts = abap_true.
      IF line_exists( lt_sp_schicht[ zintervallart = zif_ia_2_constant=>mc_intervallart-ts ] ).
        <ls_data>-is_visible = abap_true.
        CONTINUE.
      ENDIF.
    ENDIF.
  ENDLOOP.

ENDMETHOD.

METHOD get_path_to_mime .
  IF iv_mime EQ 'LIGHT_RED.PNG'.
  rv_path = '/sap/bc/webdynpro/sap/zia_wda_2disposition/~ZIA_WDC_2DISPOSITION/LIGHT_RED.PNG'.
  ELSE.
    cl_wdr_utilities=>construct_mime_url(
      EXPORTING
*      i_component_name = 'ZIA_GBT_2DISPOSITION'    " Name der umgebenden Component
        i_component_name = 'ZIA_WDC_2SHIFT_PLANNING'    " Name der umgebenden Component
*      i_component_name = 'ZIA_WDC_2DISPOSITION'    " Name der umgebenden Component
        i_mime_source    = iv_mime                  " Source-Property
      IMPORTING
        e_absolute_path  =  rv_path                  " Absolute URL oder "server relative path"
    ).
  ENDIF.
ENDMETHOD.

METHOD get_rebuild_schicht_rbtn .

  rv_value = wd_this->gv_rebuild_schicht_rbtn.

ENDMETHOD.

METHOD open_popup_message .

  DATA(li_api) = wd_this->wd_get_api( ).
  DATA(li_window_manager) = li_api->get_window_manager( ).

  DATA(li_popup_window) = li_window_manager->create_popup_to_confirm( button_kind  = iv_button_kind
                                                                      message_type = iv_message_type
                                                                      window_title = iv_window_title
                                                                      text         = it_text
                                                                      close_button = iv_close_button
                                                                    ).

  DATA(li_view_controller) = zcl_ia_2utils_wd_a=>get_view_controller( io_view_object ).

  IF iv_btn1_type IS NOT INITIAL AND iv_btn1_action IS NOT INITIAL AND iv_btn1_text IS NOT INITIAL.
    li_popup_window->subscribe_to_button_event( button      = iv_btn1_type
                                                button_text = iv_btn1_text
                                                action_name = iv_btn1_action
                                                action_view = li_view_controller
                                              ).
  ENDIF.

  IF iv_btn2_type IS NOT INITIAL AND iv_btn2_action IS NOT INITIAL AND iv_btn2_text IS NOT INITIAL.
    li_popup_window->subscribe_to_button_event( button      = iv_btn2_type
                                                button_text = iv_btn2_text
                                                action_name = iv_btn2_action
                                                action_view = li_view_controller
                                              ).
  ENDIF.

  IF iv_btn3_type IS NOT INITIAL AND iv_btn3_action IS NOT INITIAL AND iv_btn3_text IS NOT INITIAL.
    li_popup_window->subscribe_to_button_event( button      = iv_btn3_type
                                                button_text = iv_btn3_text
                                                action_name = iv_btn3_action
                                                action_view = li_view_controller
                                              ).
  ENDIF.

  IF iv_width  IS NOT INITIAL AND
     iv_height IS NOT INITIAL.
    li_popup_window->set_window_size(
      EXPORTING
        width       = iv_width
        height      = iv_height
        size_is_fix = iv_size_is_fix ).
  ENDIF.

  li_popup_window->open( ).
ENDMETHOD.

METHOD set_init_data .
  IF wd_this->gi_personalization_ctr IS NOT BOUND.
    DATA(li_api_personal) = CAST if_wd_component( wd_this->wd_get_api( ) ).
    wd_this->gi_personalization_ctr = li_api_personal->get_personalization_manager( ).
  ENDIF.

  IF wd_this->go_message_manager IS NOT BOUND.
    wd_this->go_message_manager = zcl_ia_2message_manager=>get_instance( ).
    wd_this->go_message_manager->set_wd_message_manager( ii_message_manager =  wd_this->wd_get_api( )->get_message_manager( ) ). ">001< Ins
    wd_this->go_message_manager->set_wd_context( ii_context = wd_context ).                                                      ">001< Ins
    wd_this->go_message_manager->set_wd_comp_controller( ii_comp_controller = wd_this->wd_get_api( ) ).                          ">001< Ins
  ENDIF.

  wd_this->set_ui_visibility( iv_ui_element = 'BTN_PERS' ).               "Set UI-design for init button
  wd_this->set_ui_visibility( iv_ui_element = 'DATE_NAVIGATOR_GBT' ).     "Set UI-design for init calendar

ENDMETHOD.

METHOD set_new_selected_schicht .
  DATA(ls_schichten)      = VALUE wd_this->element_schichten( ).
  DATA(lt_schichten_data) = VALUE wd_this->elements_schichten_data( ).

  wd_context->get_child_node( name = wd_this->wdctx_schichten )->get_child_node( name = wd_this->wdctx_schichten_data )->get_static_attributes_table( IMPORTING table = lt_schichten_data ).
  wd_context->get_child_node( name = wd_this->wdctx_schichten )->get_static_attributes( IMPORTING static_attributes = ls_schichten ).

  "Check if Schicht is already selected
  IF iv_schicht_id = ls_schichten-rb_selected_key.
    RETURN.
  ENDIF.

  IF wd_this->go_schicht IS BOUND.
    wd_this->go_schicht->unlock( ).
    TRY.
        wd_this->go_schicht->unlock_sub_objects( ).
        FREE wd_this->go_schicht.
      ##NO_HANDLER     CATCH zcx_ia_2failure.
    ENDTRY.
  ENDIF.

  wd_this->go_schicht = VALUE #( lt_schichten_data[ schicht_id = iv_schicht_id ]-schicht_object OPTIONAL ).
  IF wd_this->go_schicht IS BOUND.
    ls_schichten-rb_selected_key = wd_this->go_schicht->get_id( ).
  ENDIF.

  wd_context->get_child_node( name = wd_this->wdctx_schichten )->set_static_attributes( static_attributes = ls_schichten ).
  wd_context->get_child_node( name = wd_this->wdctx_arbeitsstellen )->invalidate( ).
  wd_this->fire_refresh_dispo_evt( io_schicht = wd_this->go_schicht iv_all = abap_true ).
  wd_this->fire_new_schicht_selected_evt( wd_this->go_schicht ).
ENDMETHOD.

METHOD set_rebuild_schicht_rbtn .
  wd_this->gv_rebuild_schicht_rbtn = iv_value.
ENDMETHOD.

METHOD set_ui_visibility .
  DATA(ls_ui_design) = VALUE wd_this->element_ui_design( ).

  IF io_event IS INITIAL OR iv_ui_element IS INITIAL.
*  IF io_event IS SUPPLIED OR iv_ui_element IS SUPPLIED.
    wd_this->toggle_ui_elements( io_event = io_event iv_ui_element = iv_ui_element ).
  ENDIF.

  wd_context->get_child_node( name = wd_this->wdctx_ui_design )->get_static_attributes( IMPORTING static_attributes = ls_ui_design ).

  ls_ui_design-read_only        = COND #( WHEN wd_this->gv_edit_mode = abap_true THEN abap_false ELSE abap_true ).
  ls_ui_design-icon_edit_button = COND #( WHEN wd_this->gv_edit_mode = abap_true THEN '~Icon/Display' ELSE '~Icon/Edit' ).
  ls_ui_design-dispo_speichern  = COND #( WHEN wd_this->gv_edit_mode = abap_true THEN abap_true ELSE abap_false ).

  wd_context->get_child_node( name = wd_this->wdctx_ui_design )->set_static_attributes( static_attributes = ls_ui_design ).

ENDMETHOD.

METHOD toggle_ui_elements .
  DATA(ls_ui_design) = VALUE wd_this->element_ui_design( ).


  DATA(lv_evnt_id) = COND string( WHEN io_event IS BOUND THEN io_event->get_string( 'ID' ) ELSE iv_ui_element ).
  wd_context->get_child_node( name = wd_this->wdctx_ui_design )->get_static_attributes( IMPORTING static_attributes = ls_ui_design ).

  IF lv_evnt_id = 'DATE_NAVIGATOR_GBT' OR  lv_evnt_id = 'DATE_NAVIGATOR_CBT'.
    ls_ui_design-check_bia_enabled = SWITCH #( lv_evnt_id WHEN 'DATE_NAVIGATOR_GBT' THEN abap_true ELSE abap_false ).
    ls_ui_design-check_ers_enabled = SWITCH #( lv_evnt_id WHEN 'DATE_NAVIGATOR_GBT' THEN abap_true ELSE abap_false ).
  ENDIF.

  IF lv_evnt_id = 'BTN_PERS' OR lv_evnt_id = 'BTN_FZG'.
    ls_ui_design-in_pers_dispo = COND #( WHEN lv_evnt_id = 'BTN_PERS' THEN abap_true ELSE abap_false ).
    ls_ui_design-in_fz_dispo   = COND #( WHEN lv_evnt_id = 'BTN_FZG'  THEN abap_true ELSE abap_false ).
  ENDIF.

  ls_ui_design-btn_personal             = SWITCH #( ls_ui_design-in_pers_dispo WHEN abap_true THEN 01 ELSE 00 ).
  ls_ui_design-btn_fahrzeug             = SWITCH #( ls_ui_design-in_fz_dispo   WHEN abap_true THEN 01 ELSE 00 ).

  ls_ui_design-check_disponiert_visible = SWITCH #( ls_ui_design-in_fz_dispo  WHEN abap_false THEN abap_true ).
  ls_ui_design-check_offen_visible      = SWITCH #( ls_ui_design-in_fz_dispo  WHEN abap_false THEN abap_true ).
  ls_ui_design-check_disponiert_enabled = SWITCH #( ls_ui_design-in_fz_dispo  WHEN abap_false THEN abap_true ).
  ls_ui_design-check_offen_enabled      = SWITCH #( ls_ui_design-in_fz_dispo  WHEN abap_false THEN abap_true ).


  wd_context->get_child_node( name = wd_this->wdctx_ui_design )->set_static_attributes( static_attributes = ls_ui_design ).

ENDMETHOD.

METHOD update_prior_selection .
  IF io_event IS BOUND.
    DATA(lv_evnt_id) = io_event->get_string( EXPORTING name = 'ID' ).
  ENDIF.

  IF lv_evnt_id = 'DROPDOWN_FB'.
    DATA(lv_index)     = wd_context->get_child_node( name = wd_this->wdctx_fachbereiche )->get_lead_selection_index( ).
    DATA(li_prior_sel) = CAST if_wd_context_node( wd_context->get_child_node( name = wd_this->wdctx_prior_selection ) ).
    wd_this->gi_personalization_ctr->get_context_change_assistant( )->set_attribute( attribute_name = 'FACHBEREICH' node = li_prior_sel value = lv_index ).
  ENDIF.

  wd_this->gi_personalization_ctr->save_new( ).
ENDMETHOD.

METHOD z_pe_main .
  DATA(lv_event_name) = io_event->get_name( ).
  CASE lv_event_name.
    WHEN 'ON_DAY_SELECT' OR 'ON_MONTH_SELECT' OR 'ON_WEEK_SELECT'.
      wd_this->exc_on_date_select( io_event ).
    WHEN 'ON_START_DATE_CHANGED'.
      wd_this->exc_on_start_date_changed( io_event ).


    WHEN 'ON_ACTION'.
      CASE io_event->get_string( EXPORTING name = 'ID' ).
        WHEN 'BTN_PERS'.
          wd_this->exc_on_btn_pers( io_event ).
        WHEN 'BTN_FZG'.
          wd_this->exc_on_btn_frzg( io_event ).
        WHEN 'BTN_EDIT_MODE'.
          wd_this->exc_on_btn_edit_mode( io_event ).
        WHEN 'BTN_DISPO_SPEICHERN'.
          wd_this->exc_on_btn_dispo_speichern( io_event ).
        WHEN 'LINK_TO_SCHICHTSAUFTRAG'.
          wd_this->exc_on_link_to_schichtsauftrag( io_event ).
        WHEN OTHERS.
          IF io_event->get_string( EXPORTING name = 'ID' ) CS 'LTA_RBTN_SCHICHT'.
            wd_this->exc_on_lta_rbtn_schicht( io_event ).
          ENDIF.
      ENDCASE.


    WHEN 'ON_SELECT'.
      CASE io_event->get_string( EXPORTING name = 'ID' ).
        WHEN 'DROPDOWN_FB'.
          wd_this->exc_on_filter( io_event ).
        WHEN 'DROPDOWN_AS'.
          wd_this->exc_on_filter( io_event ).
        WHEN OTHERS.
          IF io_event->get_string( EXPORTING name = 'ID' ) CS 'RBTN_SCHICHT'.
            wd_this->exc_on_rbtn_schicht( io_event ).
          ENDIF.
      ENDCASE.


    WHEN 'ON_TOGGLE'.
      CASE io_event->get_string( EXPORTING name = 'ID' ).
        WHEN 'CHECK_ERS' OR 'CHECK_BIA' OR 'CHECK_OFFEN' OR 'CHECK_DISPONIERT'.
          wd_this->exc_on_filter( io_event ).
          ">001< + begin
        WHEN 'CKB_RI' OR 'CKB_JI' OR 'CKB_LI' OR  'CKB_TS'.
          wd_this->exc_on_filter( io_event ).
          ">001< + end
        WHEN OTHERS.
          RETURN.
      ENDCASE.

  ENDCASE.

ENDMETHOD.

* +-------------------------------------------------------------------+
* |  event handlers                                                   |
* +-------------------------------------------------------------------+

METHOD on_new_date_selected .
  DATA(ls_schichten)      = VALUE wd_this->element_schichten( ).
  DATA(lt_schichten_data) = VALUE wd_this->elements_schichten_data( ).


  wd_context->get_child_node( name = wd_this->wdctx_schichten )->get_child_node( name = wd_this->wdctx_schichten_data )->invalidate( ).
  wd_context->get_child_node( name = wd_this->wdctx_schichten )->get_child_node( name = wd_this->wdctx_schichten_data
                                                              )->get_static_attributes_table( IMPORTING table = lt_schichten_data ).

  IF wd_this->go_schicht IS BOUND.
    wd_this->go_schicht->unlock( ).
    TRY.
        wd_this->go_schicht->unlock_sub_objects( ).
        FREE wd_this->go_schicht.
      ##NO_HANDLER     CATCH zcx_ia_2failure.
    ENDTRY.
  ENDIF.

  ">001< + begin - redesign
  LOOP AT lt_schichten_data ASSIGNING FIELD-SYMBOL(<ls_schichten_data>) WHERE is_visible = abap_true.
    wd_this->go_schicht = <ls_schichten_data>-schicht_object.
    ls_schichten-rb_selected_key = wd_this->go_schicht->get_id( ).
    EXIT.
  ENDLOOP.
  ">001< + end

  wd_context->get_child_node( name = wd_this->wdctx_schichten )->set_static_attributes( EXPORTING static_attributes = ls_schichten ).
  wd_context->get_child_node( name = wd_this->wdctx_arbeitsstellen )->invalidate( ).
  wd_this->fire_refresh_dispo_evt( io_schicht = wd_this->go_schicht iv_all = abap_true ).
  wd_this->fire_new_schicht_selected_evt( wd_this->go_schicht ).
ENDMETHOD.

* +-------------------------------------------------------------------+
* |  supply methods                                                   |
* +-------------------------------------------------------------------+

METHOD supply_arbeitsstellen .

  DATA lt_arbeitsstellen  TYPE wd_this->elements_arbeitsstellen.
  DATA ls_arbeitsstellen  LIKE LINE OF lt_arbeitsstellen.
  DATA lo_arbeitsstelle_i TYPE REF TO cl_object_collection_iterator.
  DATA lo_arbeitsstelle   TYPE REF TO zcl_ia_2wrkplace.


  "Alle Arbeitsstellen
  ls_arbeitsstellen-zarbstl = 999.
  ls_arbeitsstellen-ktext = cl_wd_utilities=>get_otr_text_by_alias('ZIA_2GBT_PG2/ALL_JOBS').
  APPEND ls_arbeitsstellen TO lt_arbeitsstellen.

  IF wd_this->go_schicht IS BOUND.

    lo_arbeitsstelle_i ?= wd_this->go_schicht->get_arbeitsstellen( )->get_values_iterator( ).
    WHILE lo_arbeitsstelle_i->has_next( ) = abap_true.

      lo_arbeitsstelle ?= lo_arbeitsstelle_i->get_next( ).
      ls_arbeitsstellen-zarbstl = lo_arbeitsstelle->get_data( )-zarbstl.
      ls_arbeitsstellen-ktext = lo_arbeitsstelle->get_kurztext( ).
      APPEND ls_arbeitsstellen TO lt_arbeitsstellen.

    ENDWHILE.

  ENDIF.

  "Bind all the elements
  node->bind_table( new_items = lt_arbeitsstellen  set_initial_elements = abap_true ).
ENDMETHOD.

METHOD supply_fachbereiche .
  DATA lt_fachbereiche TYPE wd_this->elements_fachbereiche.
  DATA ls_fachbereiche LIKE LINE OF lt_fachbereiche.
  ##NEEDED DATA lt_merkmale     TYPE STANDARD TABLE OF cawn.
  ##NEEDED DATA lv_atinn        TYPE atinn.
  DATA lv_index        TYPE i.

  DATA(lo_assist) = NEW zcl_ia_2lofpm_clh_wd_assist( ).
  DATA(lt_data) = lo_assist->get_org_unit(  ).
*  SELECT zorg_einheit
*    FROM zia_2std_par_qua
*    INTO TABLE @DATA(lt_data).

  SORT lt_data BY zorg_einheit.
  DELETE ADJACENT DUPLICATES FROM lt_data COMPARING zorg_einheit.

  IF sy-subrc <> 0.
    ls_fachbereiche-ktext = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/FEATURE_NOT_FOUND' ).
    APPEND ls_fachbereiche TO lt_fachbereiche.
  ENDIF.

  LOOP AT lt_data ASSIGNING FIELD-SYMBOL(<ls_merkmale>).
    IF sy-tabix = 1.
      ls_fachbereiche-ktext = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/ALL_SCHEDULING_AREAS' ).
      APPEND ls_fachbereiche TO lt_fachbereiche.
      ls_fachbereiche-ktext = <ls_merkmale>-zorg_einheit.
      APPEND ls_fachbereiche TO lt_fachbereiche.
      CONTINUE.
    ELSE.
      ls_fachbereiche-ktext = <ls_merkmale>-zorg_einheit.
      APPEND ls_fachbereiche TO lt_fachbereiche.
    ENDIF.
  ENDLOOP.

* bind all the elements
  node->bind_table( new_items =  lt_fachbereiche set_initial_elements = abap_true ).

  wd_context->get_child_node( name = wd_this->wdctx_prior_selection )->get_attribute(
    EXPORTING name  = 'FACHBEREICH'
    IMPORTING value = lv_index ).

  "Initialsierung auf den ersten Wert der DropDown beim ersten mal ohne Personalisierung
  IF lv_index EQ 0.
    lv_index = 1.
  ENDIF.

  wd_context->get_child_node( name = wd_this->wdctx_fachbereiche )->set_lead_selection_index( index = lv_index ).

ENDMETHOD.

METHOD supply_schichten_data .
  DATA(lt_schichten_data) = VALUE wd_this->elements_schichten_data( ).
  DATA(ls_date_nav)       = VALUE wd_this->element_date_navigator( ).
  DATA(ls_date_nav_perim) = VALUE wd_this->element_date_navigator_gbt( ).

  wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_static_attributes( IMPORTING static_attributes = ls_date_nav ).
  wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_child_node( name = ls_date_nav-last_klicked_calender
                             )->get_static_attributes( IMPORTING static_attributes = ls_date_nav_perim ).

  TRY.
      zcl_ia_2application=>get_instance( )->get_schichten(
         EXPORTING
           iv_permtr     = CONV #( ls_date_nav-perimeter )
           iv_start_date = ls_date_nav_perim-firstselecteddate
           iv_end_date   = ls_date_nav_perim-lastselecteddate
           iv_sort       = abap_true
        IMPORTING
          eo_objects     = DATA(lo_schichten) ).
    CATCH zcx_ia_2failure.
      lo_schichten = NEW cl_object_map( ).
  ENDTRY.

  DATA(lo_schichten_i) = CAST cl_object_collection_iterator( lo_schichten->get_values_iterator( ) ).
  WHILE lo_schichten_i->has_next( ) = abap_true.
    DATA(lo_schicht) = CAST zcl_ia_2workshift( lo_schichten_i->get_next( ) ).

    CHECK lo_schicht->get_status( ) <> zif_ia_2_wrkshft_status=>mc_interval_provided.
    DATA(ls_schicht) = lo_schicht->get_data( ).
    lt_schichten_data = VALUE #(  BASE lt_schichten_data (
      schicht_object  = lo_schicht
      schicht_id      = ls_schicht-zschicht
      beschreibung    = |{ ls_schicht-start_datum+6(2) }| & |.| & |{ ls_schicht-start_datum+4(2) }| & |.| & |{ ls_schicht-start_datum(4) }| & | / | &
                        |{ ls_schicht-start_zeit(2)    }| & |:| & |{ ls_schicht-start_zeit+2(2)  }| & | - | &
                        |{ ls_schicht-end_zeit(2)      }| & |:| & |{ ls_schicht-end_zeit+2(2)    }|
      schichtsauftrag = lo_schicht->get_schichtsauftrag( )                 ) ).

  ENDWHILE.

  wd_this->filter_schichten( CHANGING ct_data = lt_schichten_data ). ">001<  +
  node->bind_table( new_items = lt_schichten_data set_initial_elements = abap_true ).
ENDMETHOD.

endclass.
 