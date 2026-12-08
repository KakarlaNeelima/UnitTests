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

METHOD wddoinit .
  "*******************
  "* Message Manager Initialisierung
  "***************
  wd_this->mo_message_manager = zcl_ia_2message_manager=>get_instance( ).
  wd_this->mo_message_manager->set_wd_message_manager( ii_message_manager =  wd_this->wd_get_api( )->get_message_manager( ) ).
  wd_this->mo_message_manager->set_wd_context( ii_context = wd_context ).
  wd_this->mo_message_manager->set_wd_comp_controller( ii_comp_controller = wd_this->wd_get_api( ) ).


ENDMETHOD.

method WDDOPOSTPROCESSING . "#EC NEEDED
endmethod.

METHOD prepare_comments .

  DATA lv_zaehler  TYPE zia_2sf_sb_comm-zaehler VALUE 1.
  DATA lv_modified TYPE abap_bool.
  DATA ls_comment  TYPE zia_2sf_sb_comm.
* Vergleich mit DB wegen DB_COMMENT - kein Ereignis vom Editor wenn Text geändert wird
*  SELECT * FROM zia_2sf_sb_comm
*    WHERE zschicht = @iv_schicht
*    INTO TABLE @DATA(lt_comment_old).
  DATA(lt_comment_old) = wd_assist->get_sf_sb_comm( iv_shift = iv_schicht ).

* daten werden vorbereitet
  LOOP AT it_wd_comments INTO DATA(ls_comment_wd).
    CLEAR lv_modified.
    IF ls_comment_wd-zaehler IS INITIAL OR ls_comment_wd-dirty = abap_true.
      lv_modified = abap_true.
    ELSE.
      READ TABLE lt_comment_old
        WITH KEY zschicht = ls_comment_wd-zschicht zaehler = ls_comment_wd-zaehler
        INTO DATA(ls_comment_old).
      IF ls_comment_wd-db_comment <> ls_comment_old-db_comment.
        lv_modified = abap_true.
      ENDIF.
    ENDIF.
    MOVE-CORRESPONDING ls_comment_wd TO ls_comment.
    ls_comment-zschicht = iv_schicht.
    ls_comment-zaehler = lv_zaehler.
    IF lv_modified = abap_true.
      ls_comment-aenam = syst-uname.
      ls_comment-aedat = sy-datum.
    ENDIF.
    APPEND ls_comment TO rt_comments.
    lv_zaehler = lv_zaehler + 1.
  ENDLOOP.
ENDMETHOD.

* +-------------------------------------------------------------------+
* |  supply methods                                                   |
* +-------------------------------------------------------------------+

METHOD supply_params_cbt .
* data declaration
  DATA ls_params_cbt TYPE wd_this->element_params_cbt.
  DATA ls_perimeter TYPE wd_this->element_perimeter.
  DATA ls_std_para TYPE zia_2std_par.
  DATA ls_interface_to_param TYPE wd_this->element_interface_to_param.
  DATA ls_lueftung_cbt TYPE wd_this->element_lueftung_cbt.

*  CONSTANTS: lc_zzperi_cbt    TYPE zia_2_perimeters VALUE 'CBT'.
  wd_context->get_child_node( name = wd_this->wdctx_interface_to_param )->get_lead_selection( )->get_static_attributes( IMPORTING static_attributes = ls_interface_to_param ).
  wd_context->get_child_node( name = wd_this->wdctx_perimeter )->get_static_attributes( IMPORTING static_attributes = ls_perimeter ).

  IF ls_interface_to_param-object IS NOT INITIAL.
    ls_params_cbt = ls_interface_to_param-object->get_parameter( )->get_data( ).
  ELSE.
    " Lade Standardparameter
    ls_std_para = zcl_ia_2parameter=>get_std_data( iv_perimeter = ls_perimeter-perimeter ).
    MOVE-CORRESPONDING ls_std_para TO ls_params_cbt.
  ENDIF.

  node->bind_structure( new_item             = ls_params_cbt
                        set_initial_elements = abap_true ).


  "Mit dieser Methode wird der zugehörige Text für den Parameter Lueftung_code aus der Tab ZIO_Lueftung ermittelt
  "Lüftungsbeschreibung holen
  IF ls_interface_to_param-object IS NOT INITIAL.
    ls_lueftung_cbt =  ls_interface_to_param-object->get_parameter( )->get_lueftung_bschr( ).
  ELSE.
    " bis Schichtobjekt erstellt Hilfsweg
    IF ls_params_cbt-lueftung_code IS NOT INITIAL.
*      SELECT SINGLE * FROM zia_2ventilation INTO @ls_lueftung_cbt
*        WHERE lueftung_code = @ls_params_cbt-lueftung_code
*          AND zzperi = @lc_zzperi_cbt
*          AND spras = @syst-langu .
      ls_lueftung_cbt =  wd_assist->get_ventilation_cbt( iv_lueftung_code = ls_params_cbt-lueftung_code ).
    ELSE.
      CLEAR ls_lueftung_cbt.
    ENDIF.
  ENDIF.
*
  node->get_child_node( name = wd_this->wdctx_lueftung_cbt )->bind_structure( new_item             =  ls_lueftung_cbt
                                                                              set_initial_elements = abap_true ).
  IF ls_interface_to_param-object IS NOT INITIAL. "Kommentare gibt es nur bei Schichtparametern
* DB Kommentare
    DATA(li_node_comments) = node->get_child_node( name = wd_this->wdctx_tab_drehbuch_cbt )->get_child_node( name = wd_this->wdctx_comments_cbt ).
    li_node_comments->bind_table( new_items = ls_interface_to_param-object->get_parameter( )->get_comments( ) ).

  ENDIF.
ENDMETHOD.

METHOD supply_params_gbt .

* data declaration
  DATA ls_params_gbt TYPE wd_this->element_params_gbt.
  DATA ls_perimeter TYPE wd_this->element_perimeter.
  DATA ls_std_para TYPE zia_2std_par.
  DATA ls_interface_to_param TYPE wd_this->element_interface_to_param.
  DATA ls_lueftung_gbt TYPE wd_this->element_lueftung_gbt.

*  CONSTANTS: lc_zzperi_gbt    TYPE zia_2_perimeters VALUE 'GBT'.
  wd_context->get_child_node( name = wd_this->wdctx_interface_to_param )->get_static_attributes( IMPORTING static_attributes = ls_interface_to_param ).
  wd_context->get_child_node( name = wd_this->wdctx_perimeter )->get_static_attributes( IMPORTING static_attributes = ls_perimeter ).

  IF ls_interface_to_param-object IS NOT INITIAL.
    "Schichtparams
    ls_params_gbt = ls_interface_to_param-object->get_parameter( )->get_data( ).
  ELSE.
    " Lade Standardparameter
    ls_std_para = zcl_ia_2parameter=>get_std_data( iv_perimeter = ls_perimeter-perimeter ).
    MOVE-CORRESPONDING ls_std_para TO ls_params_gbt.
  ENDIF.

  node->bind_structure( new_item             = ls_params_gbt
                        set_initial_elements = abap_true ).

  "Mit dieser Methode wird der zugehörige Text für den Parameter Lueftung_code aus der Tab ZIO_Lueftung ermittelt
  "Lüftungsbeschreibung holen
  IF ls_interface_to_param-object IS NOT INITIAL.
    ls_lueftung_gbt =  ls_interface_to_param-object->get_parameter( )->get_lueftung_bschr( ).
  ELSE.
    " Standardparameter
    IF ls_params_gbt-lueftung_code IS NOT INITIAL.
*      SELECT SINGLE * FROM zia_2ventilation INTO @ls_lueftung_gbt
*        WHERE lueftung_code = @ls_params_gbt-lueftung_code
*          AND zzperi = @lc_zzperi_gbt
*          AND spras = @syst-langu .
      ls_lueftung_gbt = wd_assist->get_ventilation_gbt( iv_lueftung_code = ls_params_gbt-lueftung_code ).
    ELSE.
      CLEAR ls_lueftung_gbt.
    ENDIF.
  ENDIF.
  IF ls_params_gbt-lueftung_code_ts IS NOT INITIAL.
    DATA(ls_lueftung_gbt_2) = wd_assist->get_ventilation_gbt( iv_lueftung_code = ls_params_gbt-lueftung_code_ts ).
    ls_lueftung_gbt-lueftung_bschr_ts = ls_lueftung_gbt_2-lueftung_bschr.
  ELSE.
    CLEAR ls_lueftung_gbt-lueftung_bschr_ts.
  ENDIF.
  node->get_child_node( name = wd_this->wdctx_lueftung_gbt )->bind_structure( new_item             =  ls_lueftung_gbt
                                                                              set_initial_elements = abap_true ).
*
  IF ls_interface_to_param-object IS NOT INITIAL. "Kommentare gibt es nur bei Schichtparametern
* DB Kommentare
    DATA(li_node_comments) = node->get_child_node( name = wd_this->wdctx_tab_drehbuch_gbt )->get_child_node( name = wd_this->wdctx_comments_gbt ).
    li_node_comments->bind_table( new_items = ls_interface_to_param-object->get_parameter( )->get_comments( ) ).
  ENDIF.

ENDMETHOD.

METHOD supply_perimeter .
  DATA: lt_perimeter TYPE wd_this->elements_perimeter.

  APPEND INITIAL LINE TO lt_perimeter ASSIGNING FIELD-SYMBOL(<ls_perimeter>).
  <ls_perimeter>-perimeter = 'GBT'.

  APPEND INITIAL LINE TO lt_perimeter ASSIGNING <ls_perimeter>.
  <ls_perimeter>-perimeter = 'CBT'.

  node->bind_table( new_items            = lt_perimeter
                    set_initial_elements = abap_true ).

  "*******************
  "* Vorbelegung anhand von Übergebenen Perimeter
  "***************
  DATA: ls_interface_to_param TYPE wd_this->element_interface_to_param.
  wd_context->get_child_node( name = wd_this->wdctx_interface_to_param )->get_element( )->get_static_attributes( IMPORTING static_attributes = ls_interface_to_param ).

  node->set_lead_selection_index( index = COND #( WHEN ls_interface_to_param-zzperi EQ 'GBT' THEN 1 ELSE 2 ) ).
ENDMETHOD.

METHOD supply_tab_f_params_gbt .

  DATA lt_fztyp_params TYPE zia_2fztyp_params_wd_t.
  DATA ls_interface_to_param TYPE wd_this->element_interface_to_param.
  DATA ls_perimeter TYPE wd_this->element_perimeter.


  wd_context->get_child_node( name = wd_this->wdctx_interface_to_param )->get_element( )->get_static_attributes( IMPORTING static_attributes = ls_interface_to_param ).
  wd_context->get_child_node( name = wd_this->wdctx_perimeter )->get_static_attributes( IMPORTING static_attributes = ls_perimeter ).



  IF ls_interface_to_param-object IS INITIAL. "es sind keine Schichtparameter vorhanden
    " Lade Standardparameter
    lt_fztyp_params = zcl_ia_2parameter=>get_std_fztyp_params( iv_perimeter = ls_perimeter-perimeter ).

  ELSE.

    lt_fztyp_params = ls_interface_to_param-object->get_parameter( )->get_fztyp_params( ).

  ENDIF.


  node->bind_table( new_items = lt_fztyp_params     set_initial_elements = abap_true ).
ENDMETHOD.

METHOD supply_tab_q_params_gbt .

  DATA lt_quali_params TYPE zia_2quali_params_wd_t.
  DATA ls_interface_to_param TYPE wd_this->element_interface_to_param.
  DATA ls_perimeter TYPE wd_this->element_perimeter.


  wd_context->get_child_node( name = wd_this->wdctx_interface_to_param )->get_element( )->get_static_attributes( IMPORTING static_attributes = ls_interface_to_param ).
  wd_context->get_child_node( name = wd_this->wdctx_perimeter )->get_static_attributes( IMPORTING static_attributes = ls_perimeter ).


  IF ls_interface_to_param-object IS INITIAL. "es sind keine Schichtparameter vorhanden
    " Lade Standardparameter
    DATA: lv_perimeter TYPE zia_2_perimeters. lv_perimeter = ls_perimeter-perimeter.
    DATA(lo_std_parameter) = NEW zcl_ia_2parameter( iv_perimeter = lv_perimeter ).
    lt_quali_params = lo_std_parameter->get_std_quali_params( iv_perimeter = ls_perimeter-perimeter ).

  ELSE.
    lt_quali_params = ls_interface_to_param-object->get_parameter( )->get_quali_params( ).

  ENDIF.


  node->bind_table( new_items = lt_quali_params     set_initial_elements = abap_true ).
ENDMETHOD.

endclass.
 