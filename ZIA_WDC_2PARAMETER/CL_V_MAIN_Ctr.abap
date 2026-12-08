class CL_V_MAIN_Ctr implementation.
 
*=======================
method 
Constructor. "#EC NEEDED
*=======================
" Do NOT modify the Constructor, any changes will not be saved !
 
  Me->Wd_This =    Wd_This.
  Me->Wd_Context = Wd_Context.
  Me->Wd_Comp_Controller = Wd_This->get_ComponentController_Ctr( ).
  Me->Wd_Assist =    Wd_Assist.
endmethod.
 
* +-------------------------------------------------------------------+
* |  general methods                                                  |
* +-------------------------------------------------------------------+

method WDDOAFTERACTION . "#EC NEEDED
endmethod.

METHOD wddobeforeaction .



  cl_wd_dynamic_tool=>check_mandatory_attr_on_view(
    EXPORTING
      view_controller  =  CAST if_wd_view_controller( wd_this->wd_get_api( ) )
  ).


ENDMETHOD.

method WDDOEXIT . "#EC NEEDED
endmethod.

METHOD wddoinit .
  wd_context->get_child_node( name = wd_this->wdctx_params_gbt )->invalidate( ).
  wd_context->get_child_node( name = wd_this->wdctx_params_cbt )->invalidate( ).
  wd_context->get_child_node( name = wd_this->wdctx_perimeter )->invalidate( ).

  DATA: ls_interface_to_param TYPE wd_this->element_interface_to_param.
  wd_context->get_child_node( name = wd_this->wdctx_interface_to_param )->get_element( )->get_static_attributes( IMPORTING static_attributes = ls_interface_to_param ).

  CASE ls_interface_to_param-zzperi.
      WHEN 'GBT':.
      wd_this->fire_to_gbt_plg( ).
      WHEN 'CBT':.
      wd_this->fire_to_cbt_plg( ).
  ENDCASE.

ENDMETHOD.

method WDDOMODIFYVIEW . "#EC NEEDED
endmethod.

method WDDOONCONTEXTMENU . "#EC NEEDED
endmethod.

METHOD set_sptt .
  DATA lo_utilities       TYPE REF TO zcl_ia_2utilities2.
  DATA lv_vorname         TYPE pad_name.
  DATA lv_nachname        TYPE pad_nachn.
*----------------------------------------------------------------------------------------
* Name ermitteln / prüfen
*----------------------------------------------------------------------------------------
  lo_utilities = NEW #( ).
  TRY .

      lo_utilities->get_user_details(
          EXPORTING
            iv_uname      = cs_parameter-sptt
          IMPORTING
            ev_vorname    = lv_vorname
            ev_nachname   = lv_nachname
        ).


      IF lv_vorname IS INITIAL AND lv_nachname IS INITIAL.
        CLEAR cs_parameter-sptt_name.
      ELSE.
        CONCATENATE lv_vorname lv_nachname INTO cs_parameter-sptt_name SEPARATED BY space.
      ENDIF.
    CATCH zcx_ia_2failure.    "
      CLEAR cs_parameter-sptt_name.



      wd_comp_controller->mo_message_manager->reset( ).
      wd_comp_controller->mo_message_manager->add_message( EXPORTING iv_msgid = 'ZIA_2_MMT' iv_msgno = '142'    iv_msgty = 'E' ).
      wd_comp_controller->mo_message_manager->display_messages( ).

  ENDTRY.






  DATA: ls_test        TYPE symsg,
        ls_para_cbt TYPE wd_this->element_params_cbt.


  wd_context->get_child_node( name = wd_this->wdctx_params_cbt )->get_element( )->get_static_attributes(
    IMPORTING
      static_attributes = ls_para_cbt
  ).

  IF ls_para_cbt-sptt IS INITIAL OR ls_para_cbt-sptt_name IS INITIAL.

    ls_test-msgid = 'ZIA_2_MMT'.
    ls_test-msgno = '142'.
    ls_test-msgty = 'E'.

    wd_this->wd_get_api( )->get_message_manager( )->report_attribute_t100_message(
      EXPORTING
        msg                       =    ls_test                       " T100 Meldung
        element                   =     wd_context->get_child_node( name = wd_this->wdctx_params_cbt )->get_element( )
        attribute_name            =     'asdf'                      " Attribut-Name

   ).
  ENDIF.


ENDMETHOD.

* +-------------------------------------------------------------------+
* |  event handlers                                                   |
* +-------------------------------------------------------------------+

METHOD onactionabort .
  DATA: ls_interface_to_param  TYPE wd_this->element_interface_to_param.
  DATA: ls_perimeter  TYPE wd_this->element_perimeter.
  DATA: lv_perimeter TYPE zia_2_perimeters.
  wd_context->get_child_node( name = wd_this->wdctx_interface_to_param )->get_static_attributes( IMPORTING static_attributes = ls_interface_to_param ).
  wd_context->get_child_node( name = wd_this->wdctx_perimeter )->get_static_attributes( IMPORTING static_attributes = ls_perimeter ).


  IF ls_interface_to_param-object IS INITIAL. "Standardparameter
    lv_perimeter = ls_perimeter-perimeter.
    DATA(lo_schichtparameter) = NEW zcl_ia_2parameter( iv_perimeter = lv_perimeter  ).
    lo_schichtparameter->unlock_std( iv_perimeter = lv_perimeter ).
  ELSE.
    ls_interface_to_param-object->get_parameter( )->unlock( ).
  ENDIF.

  wd_this->wd_get_api( )->get_embedding_window( )->close( ).
ENDMETHOD.

METHOD onactionaccept_reset .

  DATA: ls_interface_to_param  TYPE wd_this->element_interface_to_param.
  DATA: ls_perimeter  TYPE wd_this->element_perimeter.
  wd_context->get_child_node( name = wd_this->wdctx_interface_to_param )->get_static_attributes( IMPORTING static_attributes = ls_interface_to_param ).
  wd_context->get_child_node( name = wd_this->wdctx_perimeter )->get_static_attributes( IMPORTING static_attributes = ls_perimeter ).

  ls_interface_to_param-object->get_parameter( )->reset( EXPORTING iv_perimeter = ls_perimeter-perimeter ).
  wd_context->get_child_node( name = wd_this->wdctx_params_cbt )->invalidate( ).
  wd_context->get_child_node( name = wd_this->wdctx_params_gbt )->invalidate( ).

  ls_interface_to_param-object->get_parameter( )->unlock( ).
ENDMETHOD.

METHOD onactioncancel_reset .
  DATA: ls_interface_to_param  TYPE wd_this->element_interface_to_param.

  "  Schichtparameter unlocken bei Abbruch Standardparameter übernehmen
  wd_context->get_child_node( name = wd_this->wdctx_interface_to_param )->get_static_attributes( IMPORTING static_attributes = ls_interface_to_param ).

  ls_interface_to_param-object->get_parameter( )->unlock( ).

ENDMETHOD.

METHOD onactionsave .
  DATA: ls_interface_to_param  TYPE wd_this->element_interface_to_param,
        ls_parameter           TYPE zia_2sf_params,
*        ls_std_params          TYPE zia_2std_par,
        ls_params_gbt          TYPE wd_this->element_params_gbt,
        lt_fztyp_params_gbt    TYPE wd_this->elements_tab_fahrzeuge_gbt,
        lt_qualifikationen_gbt TYPE wd_this->elements_tab_quali_gbt,
        lt_comments_gbt        TYPE wd_this->elements_comments_gbt,
        ls_params_cbt          TYPE wd_this->element_params_cbt,
        lt_fztyp_params_cbt    TYPE wd_this->elements_tab_fahrzeuge_cbt,
        lt_qualifikationen_cbt TYPE wd_this->elements_tab_quali_cbt,
        lt_comments_cbt        TYPE wd_this->elements_comments_cbt,
        ls_perimeter           TYPE wd_this->element_perimeter,
        lt_fztyp_params        TYPE zia_2fztyp_params_wd_t,
        lt_qualifikationen     TYPE zia_2quali_params_wd_t,
        lt_comments            TYPE TABLE OF zia_2_db_comments_wd_s,
        lv_perimeter           TYPE zia_2_perimeters.


  " Ermittlung Standardparameter oder Schichtparameter
  wd_context->get_child_node( name = wd_this->wdctx_interface_to_param )->get_static_attributes( IMPORTING static_attributes = ls_interface_to_param ).

  wd_context->get_child_node( name = wd_this->wdctx_perimeter )->get_element( )->get_static_attributes( IMPORTING static_attributes = ls_perimeter ).


  "Standardparameter kein Schichtobjekt vorhanden
  "Ermittlung ob Node GBT oder CBT befüllt
  CASE ls_perimeter-perimeter.
    WHEN 'GBT'.
      wd_context->get_child_node( name = wd_this->wdctx_params_gbt )->get_static_attributes( IMPORTING static_attributes = ls_params_gbt ).
      wd_context->get_child_node( name = wd_this->wdctx_params_gbt )->get_child_node( name = wd_this->wdctx_tab_fahrzeuge_gbt )->get_static_attributes_table( IMPORTING table = lt_fztyp_params_gbt ).
      wd_context->get_child_node( name = wd_this->wdctx_params_gbt )->get_child_node( name = wd_this->wdctx_tab_quali_gbt )->get_static_attributes_table( IMPORTING table = lt_qualifikationen_gbt ).
      wd_context->get_child_node( name = wd_this->wdctx_params_gbt )->get_child_node( name = wd_this->wdctx_tab_drehbuch_gbt )->get_child_node( name = wd_this->wdctx_comments_gbt )->get_static_attributes_table( IMPORTING table = lt_comments_gbt ).
      ls_parameter = ls_params_gbt.
      lt_fztyp_params = lt_fztyp_params_gbt.
      lt_qualifikationen = lt_qualifikationen_gbt.
      lt_comments = lt_comments_gbt.
    WHEN 'CBT'.
      wd_context->get_child_node( name = wd_this->wdctx_params_cbt )->get_static_attributes( IMPORTING static_attributes = ls_params_cbt ).
      wd_context->get_child_node( name = wd_this->wdctx_params_cbt )->get_child_node( name = wd_this->wdctx_tab_fahrzeuge_cbt )->get_static_attributes_table( IMPORTING table = lt_fztyp_params_cbt ).
      wd_context->get_child_node( name = wd_this->wdctx_params_cbt )->get_child_node( name = wd_this->wdctx_tab_quali_cbt )->get_static_attributes_table( IMPORTING table = lt_qualifikationen_cbt ).
      wd_context->get_child_node( name = wd_this->wdctx_params_cbt )->get_child_node( name = wd_this->wdctx_tab_drehbuch_cbt )->get_child_node( name = wd_this->wdctx_comments_cbt )->get_static_attributes_table( IMPORTING table = lt_comments_cbt ).
      ls_parameter = ls_params_cbt.
      lt_fztyp_params = lt_fztyp_params_cbt.
      lt_qualifikationen = lt_qualifikationen_cbt.
      lt_comments = lt_comments_cbt.
  ENDCASE.

  " SPTT Name und Vorname aktualisieren
  wd_this->set_sptt( CHANGING cs_parameter = ls_parameter ).


  IF ls_interface_to_param-object IS INITIAL.

    zcl_ia_2parameter=>save_std( EXPORTING iv_perimeter    = ls_perimeter-perimeter
                                            is_parameter    = ls_parameter
                                            it_fztyp_params = lt_fztyp_params
                                            it_quali_params = lt_qualifikationen ).

    lv_perimeter = ls_perimeter-perimeter.
    DATA(lo_schichtparameter) = NEW zcl_ia_2parameter( iv_perimeter = lv_perimeter  ).
    lo_schichtparameter->unlock_std( iv_perimeter = lv_perimeter ).

  ELSE.
    "Schichtparameter
    " Ermittlung GBT oder CBT? nicht notwendig, da die Datenstruktur die gleiche ist und immer nur 1 Objekt enthalten ist

*    IF ls_interface_to_param-object IS NOT INITIAL.

    ls_interface_to_param-object->get_parameter( )->set_data( ls_parameter ).
    " Fahrzeugparameter
    ls_interface_to_param-object->get_parameter( )->set_fztyp_params( it_fztyp_params = lt_fztyp_params ).
    " Personalressourcen-Parameter
    ls_interface_to_param-object->get_parameter( )->set_quali_params( it_quali_params = lt_qualifikationen ).
    " DB Kommentare
    ls_interface_to_param-object->get_parameter( )->set_comments( it_comments = wd_comp_controller->prepare_comments( EXPORTING it_wd_comments = lt_comments
                                                                                                                                iv_schicht = ls_interface_to_param-schicht_id  ) ).
*    ls_interface_to_param-object->save( ).

    ls_interface_to_param-object->get_parameter( )->save( ).

    ls_interface_to_param-object->get_parameter( )->unlock( ).

*    ENDIF.

  ENDIF.

  wd_this->wd_get_api( )->get_embedding_window( )->close( ).

ENDMETHOD.

METHOD onactionstd_para_copy .
  DATA: li_popup              TYPE REF TO if_wd_window,
        li_comp_api           TYPE REF TO if_wd_component,
        li_window_man         TYPE REF TO if_wd_window_manager,
        li_view_cont          TYPE REF TO if_wd_view_controller,
        ls_interface_to_param TYPE wd_this->element_interface_to_param.

  DATA: lt_text TYPE string_table,
        lv_text TYPE string.

******************************************************************************************************************
******************************************************************************************************************
********** BESTÄTIGUNGS POPUP

  " nur im Editmodus ändern
  wd_context->get_child_node( name = wd_this->wdctx_interface_to_param )->get_static_attributes( IMPORTING static_attributes = ls_interface_to_param ).

  IF ls_interface_to_param-read_only = abap_false.
    " Window Manager Instanz
    li_comp_api  = wd_comp_controller->wd_get_api( ).
    li_window_man = li_comp_api->get_window_manager( ).



    lv_text = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/RESET_SHIFT_PARAMETERS' ).
    APPEND lv_text TO lt_text.

    li_popup = li_window_man->create_popup_to_confirm( text         = lt_text
                                                       button_kind  = if_wd_window=>co_buttons_yesno
                                                       close_button = abap_false
                                                       window_title = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/RESET_THE_SHIFT_PARAMETERS' ) ).
    " Hole view controller
    li_view_cont = wd_this->wd_get_api( ).

    " Subscribe Buttons
    li_popup->subscribe_to_button_event( EXPORTING button      = if_wd_window=>co_button_no
                                                   button_text = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/NO' )
                                                   action_name = 'CANCEL_RESET'
                                                   action_view = li_view_cont ).

    li_popup->subscribe_to_button_event( EXPORTING button      = if_wd_window=>co_button_yes
                                                   button_text = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG2/YES' )
                                                   action_name = 'ACCEPT_RESET'
                                                   action_view = li_view_cont ).
    li_popup->open( ).
  ENDIF.
ENDMETHOD.

METHOD onactiontoggle .
  DATA: ls_perimter TYPE wd_this->element_perimeter.
  DATA: lv_perimeter_gbt TYPE zia_2_perimeters VALUE 'GBT',
        lv_perimeter_cbt TYPE zia_2_perimeters VALUE 'CBT'.
  DATA: lx_fehler TYPE REF TO zcx_ia_2failure.

  wd_context->get_child_node( name = wd_this->wdctx_perimeter )->get_lead_selection( )->get_static_attributes( IMPORTING static_attributes = ls_perimter ).
  DATA(lo_schichtparameter) = NEW zcl_ia_2parameter( iv_perimeter = lv_perimeter_gbt  ).
  CASE ls_perimter-perimeter.
      WHEN 'GBT':.
      " Standardparameter sind immer im Bearbeitungsmodus, deswegen bei Wechsel Perimeter immer lock/unlock
      lo_schichtparameter->unlock_std( EXPORTING iv_perimeter = lv_perimeter_cbt ).
      TRY.
          lo_schichtparameter->lock_std( EXPORTING iv_perimeter = lv_perimeter_gbt  ).
        CATCH zcx_ia_2failure INTO lx_fehler.
          wd_comp_controller->mo_message_manager->display_exception( ix_fehler = lx_fehler ).
      ENDTRY.
      wd_this->fire_to_gbt_plg( ).
      WHEN 'CBT':.
      lo_schichtparameter->unlock_std( EXPORTING iv_perimeter = lv_perimeter_gbt ).
      TRY.
          lo_schichtparameter->lock_std( EXPORTING iv_perimeter = lv_perimeter_cbt  ).
        CATCH zcx_ia_2failure INTO lx_fehler.
          wd_comp_controller->mo_message_manager->display_exception( ix_fehler = lx_fehler ).
      ENDTRY.
      wd_this->fire_to_cbt_plg( ).
  ENDCASE.

ENDMETHOD.

* +-------------------------------------------------------------------+
* |  supply methods                                                   |
* +-------------------------------------------------------------------+

method SUPPLY_TAB_F_PARAMS_GBT . "#EC NEEDED
endmethod.

method SUPPLY_TAB_Q_PARAMS_GBT . "#EC NEEDED
endmethod.

endclass.
 