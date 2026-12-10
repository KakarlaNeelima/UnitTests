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
  wd_this->render_ti_auftraege_alv( ).


  wd_this->mo_nachweise = NEW zcl_ia_2evidence( ).
  wd_this->mo_message_manager = zcl_ia_2message_manager=>get_instance( ).
  wd_this->mo_message_manager->set_wd_message_manager( ii_message_manager =  wd_this->wd_get_api( )->get_message_manager( ) ).
ENDMETHOD.

method WDDOPOSTPROCESSING . "#EC NEEDED
endmethod.

METHOD clear_ws_warn.

  "-----------------------------------------------------------------------
  " Purpose:
  "   Reset the pending warning flag after the MAIN view has displayed
  "   the Work Supervisor (AL) warning message.
  "
  " When is this called?
  "   - In V_MAIN->WDDOMODIFYVIEW after the warning message is shown
  "     using the Web Dynpro MessageManager.
  "
  " Why is only the flag cleared?
  "   - Because the message text is not stored in the controller
  "     (it comes directly from the T100 message in message class ZIA_2_REAL),
  "     so no text cleanup is required.
  "
  " Result:
  "   - Prevents the warning from being shown again on subsequent
  "     roundtrips or UI updates.
  "-----------------------------------------------------------------------

  wd_this->gv_ws_warn_pending = abap_false.

ENDMETHOD.

method CONFIG_TI_AUFTRAEGE_ALV .
***************************************************************************************
** SET CELL EDITOR
***************************************************************************************
  DATA: lt_columns         TYPE salv_wd_t_column_ref,
        lr_column_settings TYPE REF TO if_salv_wd_column_settings.


  FIELD-SYMBOLS: <ls_column> LIKE LINE OF lt_columns,
                 <lr_column> TYPE REF TO cl_salv_wd_column.

  lr_column_settings ?= io_alv_model.
  lt_columns = lr_column_settings->get_columns( ).

*  DATA(lo_test) = io_alv_model->if_salv_wd_function_settings~create_function_right( id = 'Delete' ).

  LOOP AT lt_columns ASSIGNING  <ls_column>.
    ASSIGN <ls_column>-r_column TO <lr_column>.

    "*******************
    "* Begin Spalten unsichbar machen
    "***************
    IF <lr_column>->get_id( ) EQ 'ID' OR
       <lr_column>->get_id( ) EQ 'MANDT' OR
       <lr_column>->get_id( ) EQ 'ID_EXTERN' OR
       <lr_column>->get_id( ) EQ 'PERNR' OR
       <lr_column>->get_id( ) EQ 'GBDAT' OR
       <lr_column>->get_id( ) EQ 'GBDAT_VIS' OR
       <lr_column>->get_id( ) EQ 'IMAGE_SOURCE_DISPO_STATUS' OR
       <lr_column>->get_id( ) EQ 'ENABLED' OR
       <lr_column>->get_id( ) EQ 'LOCK_TEXT' OR
       <lr_column>->get_id( ) EQ 'IS_LOCKED'.

      <lr_column>->set_visible( value = cl_wd_uielement=>e_visible-none ).
    ENDIF.

    "*******************
    "* Begin Spalten umbenennen
    "***************

    IF <lr_column>->get_id( ) = 'AUFNR'.

      DATA(lo_lta) = NEW cl_salv_wd_uie_link_to_action( ).
      lo_lta->set_text_fieldname( <ls_column>-id ).
      <lr_column>->set_cell_editor( lo_lta ).

    ENDIF.

    IF <lr_column>->get_id( ) EQ 'FIRMA'.
      <lr_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/COMPANY' ) ).
      <lr_column>->r_header->set_tooltip( value = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/COMPANY' ) ).
    ENDIF.

    IF <lr_column>->get_id( ) EQ 'VORNAME'.
      <lr_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIO_3/NACHNAME' ) ).
      <lr_column>->r_header->set_prop_ddic_binding_field( EXPORTING value = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
    ENDIF.

    IF <lr_column>->get_id( ) EQ 'NACHNAME'.
      <lr_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIO_3/VORNAME' ) ).
      <lr_column>->r_header->set_prop_ddic_binding_field( EXPORTING value = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
    ENDIF.

    IF <lr_column>->get_id( ) EQ 'TELEFONNUMMER'.
      <lr_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/MOB_NUM' ) ).
      <lr_column>->r_header->set_prop_ddic_binding_field( EXPORTING value = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
    ENDIF.

    IF <lr_column>->get_id( ) EQ 'SPRAS'.
      <lr_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/LANGUAGE' ) ).
      <lr_column>->r_header->set_prop_ddic_binding_field( EXPORTING value = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
      <lr_column>->r_header->set_tooltip( value = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/LANGUAGE' ) ).
    ENDIF.

    IF <lr_column>->get_id( ) EQ 'DISPONIEREN'.
      DATA(lo_dispo_button) = NEW cl_salv_wd_uie_button( ).
      lo_dispo_button->set_tooltip_fieldname( 'LOCK_TEXT' ).
      lo_dispo_button->set_text_fieldname( value = 'DISPO_ACTION_TEXT' ).
      lo_dispo_button->set_width( value = '100' ).
      <lr_column>->set_width( value = '100' ).
      <lr_column>->set_cell_editor( value =  lo_dispo_button ).
    ENDIF.

    "Status - Icon
    IF <lr_column>->get_id( ) EQ 'ZDISPO_STATUS'.
      DATA(lo_dispo_status_img) = NEW cl_salv_wd_uie_image( ).
      lo_dispo_status_img->set_source_fieldname( value = 'IMAGE_SOURCE_DISPO_STATUS' ).
      <lr_column>->set_cell_editor( value =  lo_dispo_status_img ).
      <lr_column>->set_h_align( value = cl_wd_table_column=>e_h_align-center ).
    ENDIF.

    "Status - Icon
    IF <lr_column>->get_id( ) EQ 'ANZAHL_MAINS'.
      <lr_column>->set_h_align( value = cl_wd_table_column=>e_h_align-center ).
    ENDIF.

    "Editierbare Spalte
    IF <lr_column>->get_id( ) EQ 'ZIR_NUMMER'.

      DATA(lo_input_ir_nummer) = NEW cl_salv_wd_uie_input_field( value_fieldname = 'ZIR_NUMMER' ).

      lo_input_ir_nummer->set_enabled_fieldname( value = 'ENABLED' ).
      lo_input_ir_nummer->set_tooltip_fieldname( 'LOCK_TEXT' ).

      <lr_column>->set_cell_editor( value =  lo_input_ir_nummer ).

    ENDIF.
  ENDLOOP.

***************************************************************************************
** SET ALV SETTINGS
***************************************************************************************
  "Fülle das Komplette Fenster über die Breite aus
  io_alv_model->if_salv_wd_table_settings~set_width( value = '100%' ).

  "Anzahl sichtbare Zeilen
  io_alv_model->if_salv_wd_table_settings~set_visible_row_count( value = 15 ).

  "Hier würden dann alle Zeilen angzeigt werden
  "io_alv_model->if_salv_wd_table_settings~set_visible_row_count( value = -1 ).

  " Editierbar machen
  io_alv_model->if_salv_wd_table_settings~set_read_only( value = abap_false ).

  "Selektion Mode
  io_alv_model->if_salv_wd_table_settings~set_selection_mode( value = cl_wd_table=>e_selection_mode-auto ).

  "Prüfen Button ausblenden
  io_alv_model->if_salv_wd_std_functions~set_edit_check_available( value = abap_false ).

  "Enable the ON_CELL_ACTION Event
  io_alv_model->if_salv_wd_table_settings~set_cell_action_event_enabled( EXPORTING value = abap_true ).

  "Header Line ausblenden
  io_alv_model->if_salv_wd_std_functions~set_view_list_allowed( value = abap_true ).
  io_alv_model->if_salv_wd_std_functions~set_export_allowed( value = abap_false ).
  io_alv_model->if_salv_wd_std_functions~set_pdf_allowed( value = abap_false ).
  io_alv_model->if_salv_wd_std_functions~set_dialog_settings_allowed( value = abap_true ).

  "Zeile anhängen Button ausblenden
  io_alv_model->if_salv_wd_std_functions~set_edit_append_row_allowed( value = abap_false ).
  io_alv_model->if_salv_wd_std_functions~set_edit_insert_row_allowed( value = abap_false ).
  io_alv_model->if_salv_wd_std_functions~set_edit_delete_row_allowed( value = abap_false ).
endmethod.

METHOD config_ti_dispo_alv .
***************************************************************************************
** SET CELL EDITOR
***************************************************************************************
  DATA: lt_columns         TYPE salv_wd_t_column_ref,
        lr_column_settings TYPE REF TO if_salv_wd_column_settings.

  ##NEEDED DATA: lv_read_mode       TYPE wdy_boolean.

  FIELD-SYMBOLS: <ls_column> LIKE LINE OF lt_columns,
                 <lr_column> TYPE REF TO cl_salv_wd_column.

  lr_column_settings ?= io_alv_model.
  lt_columns = lr_column_settings->get_columns( ).

  "*******************
  "* Spalten-Konfiguration
  "***************

  LOOP AT lt_columns ASSIGNING  <ls_column>.
    ASSIGN <ls_column>-r_column TO <lr_column>.

    "*******************
    "*  Spalten unsichbar machen
    "***************
    IF
       <lr_column>->get_id( ) EQ 'ID_QUALI' OR
       <lr_column>->get_id( ) EQ 'ID_DISPO' OR
       <lr_column>->get_id( ) EQ 'AUFNR' OR
       <lr_column>->get_id( ) EQ 'VORNAME' OR
       <lr_column>->get_id( ) EQ 'NACHNAME' OR
       <lr_column>->get_id( ) EQ 'FIRMA' OR
       <lr_column>->get_id( ) EQ 'ID_MAIN' OR
       <lr_column>->get_id( ) EQ 'TELEFONNUMMER' OR
       <lr_column>->get_id( ) EQ 'ADD_EXTERN' OR
       <lr_column>->get_id( ) EQ 'SPRAS' OR
       <lr_column>->get_id( ) EQ 'READ_ONLY' OR
       <lr_column>->get_id( ) EQ 'ENABLED' OR
       <lr_column>->get_id( ) EQ 'IS_SELECTED' OR
       <lr_column>->get_id( ) EQ 'TOOLTIP' OR
       <lr_column>->get_id( ) EQ 'IMG_SOURCE_STATUS' OR
       <lr_column>->get_id( ) EQ 'IMG_SOURCE_ZUTRITT' OR
       <lr_column>->get_id( ) EQ 'LO_NACHWEIS_LOG'.

      <lr_column>->set_visible( value = cl_wd_uielement=>e_visible-none ).
    ENDIF.

    "*******************
    "* Spalten umbenennen
    "***************
    IF <lr_column>->get_id( ) EQ 'FIRMA'.
      <lr_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/COMPANY' ) ).
      <lr_column>->r_header->set_tooltip( value = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/COMPANY' ) ).
    ENDIF.

    "Editierbare Spalte
    IF <lr_column>->get_id( ) EQ 'ZUEUSER'.
      DATA(lo_input) = NEW cl_salv_wd_uie_input_field( value_fieldname = 'ZUEUSER' ).
      lo_input->set_suggest_values( abap_true ).
      lo_input->set_enabled_fieldname( value = 'ENABLED' ).
      <lr_column>->set_cell_editor( value =  lo_input ).
      <lr_column>->r_header->set_prop_ddic_binding_field( EXPORTING value    = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
      <lr_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/U_UE_USER' ) ).
    ENDIF.

    "Editierbare Spalte
    IF <lr_column>->get_id( ) EQ 'GSMR'.
      DATA(lo_input_gsmr) = NEW cl_salv_wd_uie_input_field( value_fieldname = 'GSMR' ).
      lo_input_gsmr->set_enabled_fieldname( value = 'ENABLED' ).
      <lr_column>->set_cell_editor( value =  lo_input_gsmr ).
    ENDIF.

    IF <lr_column>->get_id( ) EQ 'ZUTRITT'.
      DATA(lo_la) = NEW cl_salv_wd_uie_link_to_action( ).
      lo_la->set_image_source_fieldname( value = 'IMG_SOURCE_ZUTRITT' ).
      <lr_column>->set_cell_editor( value =  lo_la ).
      <lr_column>->set_h_align( value = cl_wd_table_column=>e_h_align-center ).
    ENDIF.

    IF <lr_column>->get_id( ) EQ 'ZAL'.
      DATA(lo_cb_zal) = NEW cl_salv_wd_uie_checkbox( checked_fieldname = 'ZAL' ).
      lo_cb_zal->set_enabled_fieldname( value = 'ENABLED' ).
      <lr_column>->set_cell_editor( value =  lo_cb_zal ).
      <lr_column>->set_h_align( value = cl_wd_table_column=>e_h_align-center ).
      <lr_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIO_3/AL' ) ).
    ENDIF.

    IF <lr_column>->get_id( ) EQ 'ZSC'.
      DATA(lo_cb_zsc) = NEW cl_salv_wd_uie_checkbox( checked_fieldname = 'ZSC' ).
      lo_cb_zsc->set_enabled_fieldname( value = 'ENABLED' ).
      <lr_column>->set_cell_editor( value =  lo_cb_zsc ).
      <lr_column>->set_h_align( value = cl_wd_table_column=>e_h_align-center ).
      <lr_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/SC' ) ).
    ENDIF.

    IF <lr_column>->get_id( ) EQ 'ZNO_DISPO'.
      DATA(lo_cb_zno_dispo) = NEW cl_salv_wd_uie_checkbox( checked_fieldname = 'ZNO_DISPO' ).
      lo_cb_zno_dispo->set_enabled_fieldname( value = 'ENABLED' ).
      <lr_column>->set_cell_editor( value =  lo_cb_zno_dispo ).
      <lr_column>->set_h_align( value = cl_wd_table_column=>e_h_align-center ).
    ENDIF.


    IF <lr_column>->get_id( ) EQ 'ZUNAME'.
      <lr_column>->r_header->set_prop_ddic_binding_field( EXPORTING value    = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
      <lr_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/NAME' ) ).
    ENDIF.
  ENDLOOP.


***************************************************************************************
** SET ALV SETTINGS
***************************************************************************************
  "Fülle das Komplette Fenster über die Breite aus
  io_alv_model->if_salv_wd_table_settings~set_width( value = '100%' ).

  "Anzahl sichtbare Zeilen
  io_alv_model->if_salv_wd_table_settings~set_visible_row_count( value = 20 ).

  io_alv_model->if_salv_wd_table_settings~set_selection_mode( value = cl_wd_table=>e_selection_mode-none ).

  " Editierbar machen
  io_alv_model->if_salv_wd_table_settings~set_read_only( value = abap_false ).


  "Header Line ausblenden
  io_alv_model->if_salv_wd_std_functions~set_view_list_allowed( value = abap_false ).
  io_alv_model->if_salv_wd_std_functions~set_export_allowed( value = abap_false ).
  io_alv_model->if_salv_wd_std_functions~set_pdf_allowed( value = abap_false ).
  io_alv_model->if_salv_wd_std_functions~set_dialog_settings_allowed( value = abap_false ).


  "Zeile anhängen Button ausblenden
  io_alv_model->if_salv_wd_std_functions~set_edit_append_row_allowed( value = abap_false ).
  "Prüfen Button ausblenden
  io_alv_model->if_salv_wd_std_functions~set_edit_check_available( value = abap_false ).

***  io_alv_model->if_salv_wd_std_functions~set_fixed_cols_left_allowed( value = abap_true ).
***  <lr_column>->set_fixed_position( value = cl_wd_abstr_table_column=>e_fixed_position-left ).



  "Enable the ON_CELL_ACTION Event
  io_alv_model->if_salv_wd_table_settings~set_cell_action_event_enabled( EXPORTING value = abap_true ).

*  DATA(lo_test) = io_alv_model->if_salv_wd_function_settings~create_function_right( id = 'Delete' ).




***  "*******************
***  "* Tooblar
***  "***************
***  DATA(lo_button_ui) = NEW cl_salv_wd_fe_button( ).
***  lo_button_ui->set_text( 'Eintrag löschen' ).
***
***  DATA(lo_btn_button) = io_alv_model->if_salv_wd_function_settings~create_function( id = 'DEL_ENTRY' ).
***  lo_btn_button->set_editor( lo_button_ui ).
ENDMETHOD.

METHOD config_ti_quali_alv .

***************************************************************************************
** SET CELL EDITOR
***************************************************************************************
  DATA: lt_columns         TYPE salv_wd_t_column_ref,
        lr_column_settings TYPE REF TO if_salv_wd_column_settings.

  ##NEEDED DATA: lv_read_mode       TYPE wdy_boolean.

  FIELD-SYMBOLS: <ls_column> LIKE LINE OF lt_columns,
                 <lr_column> TYPE REF TO cl_salv_wd_column.

  lr_column_settings ?= io_alv_model.
  lt_columns = lr_column_settings->get_columns( ).

  "*******************
  "* Spalten-Konfiguration
  "***************

  LOOP AT lt_columns ASSIGNING  <ls_column>.
    ASSIGN <ls_column>-r_column TO <lr_column>.

    "*******************
    "*  Spalten unsichbar machen
    "***************
    IF
       <lr_column>->get_id( ) EQ 'ID_QUALI' OR
       <lr_column>->get_id( ) EQ 'ID_DISPO' OR
       <lr_column>->get_id( ) EQ 'AUFNR' OR
       <lr_column>->get_id( ) EQ 'DATUM' OR
       <lr_column>->get_id( ) EQ 'ADD_EXTERN' OR
       <lr_column>->get_id( ) EQ 'VORNAME' OR
       <lr_column>->get_id( ) EQ 'NACHNAME' OR
       <lr_column>->get_id( ) EQ 'FIRMA' OR
       <lr_column>->get_id( ) EQ 'ID_MAIN' OR
       <lr_column>->get_id( ) EQ 'TELEFONNUMMER' OR
       <lr_column>->get_id( ) EQ 'SPRAS' OR
       <lr_column>->get_id( ) EQ 'READ_ONLY' OR
       <lr_column>->get_id( ) EQ 'ENABLED' OR
       <lr_column>->get_id( ) EQ 'IS_SELECTED' OR
       <lr_column>->get_id( ) EQ 'TOOLTIP' OR
       <lr_column>->get_id( ) EQ 'IMG_SOURCE_STATUS' OR
       <lr_column>->get_id( ) EQ 'IMG_SOURCE_ZUTRITT'.

      <lr_column>->set_visible( value = cl_wd_uielement=>e_visible-none ).
    ENDIF.

    "*******************
    "* Spalten umbenennen
    "***************
    IF <lr_column>->get_id( ) EQ 'FIRMA'.
      <lr_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/COMPANY' ) ).
      <lr_column>->r_header->set_tooltip( value = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/COMPANY' ) ).
    ENDIF.


    "Editierbare Spalte
    IF <lr_column>->get_id( ) EQ 'ZUEUSER'.

      DATA(lo_input) = NEW cl_salv_wd_uie_input_field( value_fieldname = 'ZUEUSER' ).
      lo_input->set_enabled_fieldname( value = 'ENABLED' ).
      lo_input->set_suggest_values( abap_true ).
      <lr_column>->set_cell_editor( value =  lo_input ).
      <lr_column>->r_header->set_prop_ddic_binding_field( EXPORTING value    = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
      <lr_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/U_UE_USER' ) ).
    ENDIF.

    "Editierbare Spalte
    IF <lr_column>->get_id( ) EQ 'GSMR'.

      DATA(lo_input_gsmr) = NEW cl_salv_wd_uie_input_field( value_fieldname = 'GSMR' ).
      lo_input_gsmr->set_enabled_fieldname( value = 'ENABLED' ).
      <lr_column>->set_cell_editor( value =  lo_input_gsmr ).

    ENDIF.

    IF <lr_column>->get_id( ) EQ 'ZAL'.
      DATA(lo_cb_zal) = NEW cl_salv_wd_uie_checkbox( checked_fieldname = 'ZAL' ).
      lo_cb_zal->set_enabled_fieldname( value = 'ENABLED' ).
      <lr_column>->set_cell_editor( value =  lo_cb_zal ).
      <lr_column>->set_h_align( value = cl_wd_table_column=>e_h_align-center ).
      <lr_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/AL' ) ).
    ENDIF.

    IF <lr_column>->get_id( ) EQ 'ZSC'.
      DATA(lo_cb_zsc) = NEW cl_salv_wd_uie_checkbox( checked_fieldname = 'ZSC' ).
      lo_cb_zsc->set_enabled_fieldname( value = 'ENABLED' ).
      <lr_column>->set_cell_editor( value =  lo_cb_zsc ).
      <lr_column>->set_h_align( value = cl_wd_table_column=>e_h_align-center ).
      <lr_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/SC' ) ).
    ENDIF.

    IF <lr_column>->get_id( ) EQ 'ZNO_DISPO'.
      DATA(lo_cb_zno_dispo) = NEW cl_salv_wd_uie_checkbox( checked_fieldname = 'ZNO_DISPO' ).
      lo_cb_zno_dispo->set_enabled_fieldname( value = 'ENABLED' ).
      <lr_column>->set_cell_editor( value =  lo_cb_zno_dispo ).
      <lr_column>->set_h_align( value = cl_wd_table_column=>e_h_align-center ).
    ENDIF.


    IF <lr_column>->get_id( ) EQ 'ZUNAME'.
      <lr_column>->r_header->set_prop_ddic_binding_field( EXPORTING value    = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
      <lr_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/NAME' ) ).
    ENDIF.


    IF <lr_column>->get_id( ) EQ 'ZQUALI_TXT'.
      <lr_column>->r_header->set_prop_ddic_binding_field( EXPORTING value    = if_salv_wd_c_ddic_binding=>ddic_bind_none ).
      <lr_column>->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/DESIGNATION' ) ).
    ENDIF.

  ENDLOOP.


***************************************************************************************
** SET ALV SETTINGS
***************************************************************************************
  "Fülle das Komplette Fenster über die Breite aus
  io_alv_model->if_salv_wd_table_settings~set_width( value = '70%' ).

  "Anzahl sichtbare Zeilen
  io_alv_model->if_salv_wd_table_settings~set_visible_row_count( value = -1 ).
  io_alv_model->if_salv_wd_table_settings~set_selection_mode( value = cl_wd_table=>e_selection_mode-none ).

  " Editierbar machen
  io_alv_model->if_salv_wd_table_settings~set_read_only( value = abap_false ).

  "Header Line ausblenden
  io_alv_model->if_salv_wd_std_functions~set_view_list_allowed( value = abap_false ).
  io_alv_model->if_salv_wd_std_functions~set_export_allowed( value = abap_false ).
  io_alv_model->if_salv_wd_std_functions~set_pdf_allowed( value = abap_false ).
  io_alv_model->if_salv_wd_std_functions~set_dialog_settings_allowed( value = abap_false ).


  "Zeile anhängen Button ausblenden
  io_alv_model->if_salv_wd_std_functions~set_edit_append_row_allowed( value = abap_false ).
  "Prüfen Button ausblenden
  io_alv_model->if_salv_wd_std_functions~set_edit_check_available( value = abap_false ).

***  io_alv_model->if_salv_wd_std_functions~set_fixed_cols_left_allowed( value = abap_true ).
***  <lr_column>->set_fixed_position( value = cl_wd_abstr_table_column=>e_fixed_position-left ).



  "Enable the ON_CELL_ACTION Event
  io_alv_model->if_salv_wd_table_settings~set_cell_action_event_enabled( EXPORTING value = abap_true ).

*  DATA(lo_test) = io_alv_model->if_salv_wd_function_settings~create_function_right( id = 'Delete' ).




***  "*******************
***  "* Tooblar
***  "***************
***  DATA(lo_button_ui) = NEW cl_salv_wd_fe_button( ).
***  lo_button_ui->set_text( 'Eintrag löschen' ).
***
***  DATA(lo_btn_button) = io_alv_model->if_salv_wd_function_settings~create_function( id = 'DEL_ENTRY' ).
***  lo_btn_button->set_editor( lo_button_ui ).

ENDMETHOD.

method DISPLAY_ORDER_OBN .
  wd_assist->webgui_simple_call_transaction( EXPORTING iv_tcode    = 'IW33'
                                                       iv_okcode   = '/0'
                                                       iv_parnam   = 'CAUFVD-AUFNR'
                                                       iv_parval   = CONV string( iv_aufnr )
                                                       ii_comp_api = wd_this->wd_get_api( ) ).
endmethod.

method DISPLAY_T100_MESSAGE .

  DATA: lv_msgv1 TYPE syst-msgv1,
        lv_msgv2 TYPE syst-msgv2,
        lv_msgv3 TYPE syst-msgv3,
        lv_msgv4 TYPE syst-msgv4.

  lv_msgv1 = iv_msgv1. SHIFT lv_msgv1 LEFT DELETING LEADING ''.
  lv_msgv2 = iv_msgv2. SHIFT lv_msgv2 LEFT DELETING LEADING ''.
  lv_msgv3 = iv_msgv3. SHIFT lv_msgv3 LEFT DELETING LEADING ''.
  lv_msgv4 = iv_msgv4. SHIFT lv_msgv4 LEFT DELETING LEADING ''.

  wd_this->wd_get_api( )->get_message_manager( )->report_t100_message(
           EXPORTING
             msgid         =     iv_msgid
             msgno         =     iv_msgno
             msgty         =     iv_msgty
             p1            =     lv_msgv1
             p2            =     lv_msgv2
             p3            =     lv_msgv3
             p4            =     lv_msgv4
     ).
endmethod.

METHOD invalidate .
  CONSTANTS: lc_context TYPE maintenanceprocessingcontext VALUE 001.
  " DECLARATION OF INTERNAL TABLES AND STRUCTURES
  DATA: ls_date_nav       TYPE wd_this->element_date_navigator,
        ls_date_navigator TYPE wd_this->element_date_navigator_gbt,
        ls_mp_arbst       TYPE wd_this->element_t_mp_arbst,
        lv_objnr          TYPE j_objnr,
        lv_loghandle      TYPE balloghndl,
        ls_auftrag        TYPE wd_this->element_t_auftraege.

  ##NEEDED DATA:   lt_auftraege1     TYPE wd_this->elements_t_auftraege.
  wd_context->get_child_node( name = wd_this->wdctx_t_auftraege )->get_static_attributes_table( IMPORTING table = lt_auftraege1 ).

  " RETREIVE THE NAME OF THE TRIGGRED EVENT USING THE BELOW METHOD
  ##NEEDED DATA(lv_test) = io_event->get_name( ).
  " HANDLING DIFFRENT CUSTOM EVENTS TRIGGRED FROM THE UI
  CASE io_event->get_name( ).
      " EVENT TRIGGERED WHEN A SPECIFIC DAY IS SELECTED IN THE UI
    WHEN 'ON_DAY_SELECT'.
      wd_assist->wd_unlock_all_aufnr( ii_element = wd_context->get_child_node( name = wd_this->wdctx_t_auftraege ) ).
      wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_static_attributes( IMPORTING static_attributes = ls_date_nav ).

      ls_date_nav = VALUE #( last_klicked_calender = io_event->get_string( EXPORTING name = 'ID' )
                             perimeter             = ls_date_nav-last_klicked_calender+15(3)  ).
      wd_assist->gv_tunnel = ls_date_nav-perimeter.
      wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->set_static_attributes( ls_date_nav ).

      wd_context->get_child_node( name = wd_this->wdctx_t_mp_arbst )->invalidate( ).
      wd_context->get_child_node( name = wd_this->wdctx_t_auftraege )->invalidate( ).
      wd_context->get_child_node( name = wd_this->wdctx_s_ui_labels )->invalidate( ).

      " EVENT TRIGGERED WHEN A START DATE IS CHANGED BY THE USER
    WHEN 'ON_START_DATE_CHANGED'.
      wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_static_attributes( IMPORTING static_attributes = ls_date_nav ).
      ls_date_nav = VALUE #( last_klicked_calender = io_event->get_string( EXPORTING name = 'ID' )
                             perimeter             = ls_date_nav-last_klicked_calender+15(3)  ).

      " BASED ON TUNNEL GETTING THE DATA
      CASE ls_date_nav-perimeter.
        WHEN wd_assist->mc_gbt.
          wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_child_node( name = wd_this->wdctx_date_navigator_gbt )->get_child_node( name = wd_this->wdctx_markings_gbt )->invalidate( ).
        WHEN 'CBT'.
          wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_child_node( name = wd_this->wdctx_date_navigator_cbt )->get_child_node( name = wd_this->wdctx_markings_cbt )->invalidate( ).
      ENDCASE.

      "ON_ACTION - TRIGGRED WHEN THE USER CLICKS A BUTTON OR TRIGGRES A MANUAL ACTION
      "ON_ENTER - TRIGGRED WHEN THE USER ENTERS IN AN INPUT FIELD
    WHEN 'ON_ACTION' OR 'ON_ENTER'.
      " READ THE "ID" PARAMETER FROM THE EVENT
      CASE io_event->get_string( EXPORTING name = 'ID' ).
          " USER CLICKED THE EDIT BUTTON TO ENABLE EDITING IN THE UI
          WHEN 'BTN_EDIT_MODE':.

          AUTHORITY-CHECK OBJECT 'ZIA_2DI_CH'             "#EC CI_SUBRC
            ID 'ZIA_2ACTVT' FIELD '02'.
          IF sy-subrc NE 0.
            DATA lv_message2 TYPE t100-text.
            MESSAGE e387(zia_2_real) INTO lv_message2.
            DATA(lo_msg_mgrx2) = wd_this->wd_get_api( )->get_message_manager( ).
            lo_msg_mgrx2->report_error_message( lv_message2 ).
          ENDIF.
          wd_context->get_child_node( name = wd_this->wdctx_t_mp_arbst  )->get_lead_selection( )->get_static_attributes( IMPORTING static_attributes = ls_mp_arbst ).
          ls_mp_arbst-edit_mode = COND #( WHEN ls_mp_arbst-edit_mode EQ abap_true THEN abap_false ELSE abap_true ).

          IF ls_mp_arbst-edit_mode EQ abap_false.
            wd_assist->wd_unlock_all_aufnr( ii_element = wd_context->get_child_node( name = wd_this->wdctx_t_auftraege ) ).
          ENDIF.

          wd_context->get_child_node( name = wd_this->wdctx_t_mp_arbst  )->get_lead_selection( )->set_static_attributes( static_attributes = ls_mp_arbst ).
          wd_context->get_child_node( name = wd_this->wdctx_t_auftraege )->invalidate( ).
          wd_context->get_child_node( name = wd_this->wdctx_s_ui_labels )->invalidate( ).

          WHEN 'BTN_SET_STATUS_ANMA':.

          AUTHORITY-CHECK OBJECT 'ZIA_2DI_EX'             "#EC CI_SUBRC
            ID 'ZIA_2ACTVT' FIELD '02'.
          IF sy-subrc NE 0.
            DATA lv_message TYPE t100-text.
            MESSAGE e386(zia_2_real) INTO lv_message.
            DATA(lo_msg_mgrx) = wd_this->wd_get_api( )->get_message_manager( ).
            lo_msg_mgrx->report_error_message( lv_message ).
          ENDIF.

          wd_context->get_child_node( name = wd_this->wdctx_t_mp_arbst  )->get_lead_selection( )->get_static_attributes( IMPORTING static_attributes = ls_mp_arbst ).
          " Check if edit mode is enabled
          IF ls_mp_arbst-edit_mode = abap_false.
            " Show error message and exit
            DATA(lo_msg_mgr) = wd_this->wd_get_api( )->get_message_manager( ).
            lo_msg_mgr->report_t100_message( EXPORTING msgid = 'ZIA_2_REAL'
                                                       msgno = '482'
                                                       msgty = 'E'
                                                      ).
            RETURN.
          ENDIF.
          " Proceed with normal logic
          wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_static_attributes( IMPORTING static_attributes = ls_date_nav ).
          wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_child_node( name = ls_date_nav-last_klicked_calender )->get_element( )->get_static_attributes( IMPORTING static_attributes = ls_date_navigator ).
          wd_context->get_child_node( name = wd_this->wdctx_t_auftraege )->get_lead_selection( )->get_static_attributes( IMPORTING static_attributes = ls_auftrag ).
          DATA(lv_status) = zcl_ia_2di_order=>get_dispo_status(
                    iv_datum = ls_date_navigator-firstselecteddate
                    iv_aufnr = ls_auftrag-aufnr ).

          IF lv_status <> abap_true.
            DATA(lo_msg_mgr1) = wd_this->wd_get_api( )->get_message_manager( ).
            lo_msg_mgr1->report_t100_message( EXPORTING msgid = 'ZIA_2_REAL'
                                                       msgno = '481'
                                                       msgty = 'E'
                                                       p1    = CONV syst_msgv( ls_auftrag-aufnr ) ).
            RETURN.   " Do NOT update anything
          ELSE.


            wd_assist->update_status_of_order(
                               EXPORTING
                                 iv_objnr = ls_auftrag-objnr
                                 iv_status_number = 'I0117'
                                 iv_inactive = 'X' ).

            wd_assist->update_component(
                    EXPORTING
                      iv_aufnr = ls_auftrag-aufnr
                      iv_zzperi = ls_auftrag-zzperi
                      iv_zdidok = ls_auftrag-zdidok
                      iv_zlage = ls_auftrag-zlage ).

            wd_assist->set_ready_for_execution(
                    EXPORTING
                      iv_datum           = ls_date_navigator-firstselecteddate
                      iv_aufnr           = ls_auftrag-aufnr ).

            DATA(li_loghandler) = CAST if_eam_business_transact_log( cl_eam_business_transact_log=>get_instance( ) ).
            li_loghandler->set_loghandle( lv_loghandle ).
            DATA(lo_eam_util) =  cl_eam_order_btransactions=>get_instance(  ).
            CONCATENATE 'OR' ls_auftrag-aufnr INTO lv_objnr.
***            lo_eam_util->release_order( objectnumber = lv_objnr  processing_context = lc_context log_handle_id = lv_loghandle ).
            lo_eam_util->dispatch_operations( objectnumber = lv_objnr processing_context = lc_context log_handle_id = lv_loghandle ).

          ENDIF.
          wd_context->get_child_node( name = wd_this->wdctx_t_auftraege )->invalidate( ).

          WHEN 'BTN_DREHBUCH_GENERIEREN':.
          wd_this->popup_progress_indicator( ).
*
          WHEN 'BTN_AS':.
          "SELEKTION DER ARBEITSSTELLE
          DATA(li_element) = io_event->get_context_element( name =  'CONTEXT_ELEMENT' ).

          wd_assist->wd_unlock_all_aufnr( ii_element = wd_context->get_child_node( name = wd_this->wdctx_t_auftraege ) ).

          wd_assist->wd_switch_selected_arbst( EXPORTING ii_new = li_element
                                                         ii_old = wd_context->get_child_node( name = wd_this->wdctx_t_mp_arbst )->get_lead_selection( ) ).

          wd_context->get_child_node( name = wd_this->wdctx_t_mp_arbst )->set_lead_selection( element = li_element ).

          wd_context->get_child_node( name = wd_this->wdctx_t_auftraege )->invalidate( ).
          wd_context->get_child_node( name = wd_this->wdctx_s_ui_labels )->invalidate( ).


          "*******************
          "*ORDER SEARCH => SEARCH ORDER => DATA NAVIGATOR, JOB, SET ORDER
          "***************
          WHEN wd_assist->mc_btn_search OR 'TC_AUFNR_SUCHE_AUFNR':.
          DATA: ls_s_aufnr_suche TYPE wd_this->element_s_aufnr_suche,
                lt_mp_arbst      TYPE wd_this->elements_t_mp_arbst,
                lv_index         TYPE i,
                lt_auftraege     TYPE wd_this->elements_t_auftraege,
                ls_ti_auftrag    TYPE zcl_ia_2di_assitance=>ts_auftrag.

          "SELECT ORDER
          wd_context->get_child_node( name = wd_this->wdctx_s_aufnr_suche )->get_element( )->get_static_attributes( IMPORTING static_attributes = ls_s_aufnr_suche ).
          " GET ORDER NUMBER, FUNCTIONAL LOCATION, BASIC START DATE,BASIC START (TIME), TUNNEL
          ls_ti_auftrag = wd_assist->get_auftrag( iv_aufnr = ls_s_aufnr_suche-aufnr ).

          IF ls_ti_auftrag IS INITIAL.
            DATA(lo_msg_mgr2) = wd_this->wd_get_api( )->get_message_manager( ).
            lo_msg_mgr2->report_t100_message( EXPORTING msgid = 'ZIA_2_REAL'
                                                       msgno = '000'
                                                       msgty = 'E'
                                                       p1    = CONV syst_msgv( ls_s_aufnr_suche-aufnr ) ).

            RETURN.
          ENDIF.

          "NAVIGATION AUF DAS BEGIN DATUM VOM AUFTRAG
          ls_date_navigator-firstselecteddate = ls_ti_auftrag-gstrp.
          ls_date_navigator-startswith = ls_ti_auftrag-gstrp.
          ls_date_navigator-lastselecteddate = ls_ti_auftrag-gstrp.
          CASE ls_ti_auftrag-zzperi.
            WHEN wd_assist->mc_gbt.
              wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_static_attributes( IMPORTING static_attributes = ls_date_nav ).
              ls_date_nav-last_klicked_calender = wd_assist->mc_dat_nav_gbt.
              ls_date_nav-perimeter = wd_assist->mc_gbt.
*              LS_DATE_NAV-PERIMETER = 'GBT'.
              wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->set_static_attributes( static_attributes = ls_date_nav ).
              wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_child_node( name = ls_date_nav-last_klicked_calender )->get_element( )->set_static_attributes( static_attributes = ls_date_navigator ).
            WHEN wd_assist->mc_cbt.
              wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_static_attributes( IMPORTING static_attributes = ls_date_nav ).
              ls_date_nav-last_klicked_calender = wd_assist->mc_dat_nav_cbt.
              ls_date_nav-perimeter = wd_assist->mc_cbt.
              wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->set_static_attributes( static_attributes = ls_date_nav ).
              wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_child_node( name = ls_date_nav-last_klicked_calender )->get_element( )->set_static_attributes( static_attributes = ls_date_navigator ).
          ENDCASE.

          wd_context->get_child_node( name = wd_this->wdctx_t_mp_arbst )->invalidate( ).
          wd_context->get_child_node( name = wd_this->wdctx_t_mp_arbst )->get_static_attributes_table( IMPORTING table = lt_mp_arbst ).

          READ TABLE lt_mp_arbst TRANSPORTING NO FIELDS WITH KEY arbst_stext = zcl_ia_2di_order=>get_arbst_stxt_via_customizing( iv_aufnr = ls_s_aufnr_suche-aufnr ).

          lv_index = syst-tabix.

          wd_assist->wd_switch_selected_arbst( EXPORTING ii_old = wd_context->get_child_node( name = wd_this->wdctx_t_mp_arbst )->get_lead_selection( )
                                                         ii_new = wd_context->get_child_node( name = wd_this->wdctx_t_mp_arbst )->get_element( index = lv_index ) ).

          wd_context->get_child_node( name = wd_this->wdctx_t_mp_arbst )->set_lead_selection_index( index = lv_index ).
          wd_context->get_child_node( name = wd_this->wdctx_t_auftraege )->invalidate( ).
          wd_context->get_child_node( name = wd_this->wdctx_t_auftraege )->get_static_attributes_table( IMPORTING table = lt_auftraege ).

          READ TABLE lt_auftraege TRANSPORTING NO FIELDS WITH KEY aufnr = ls_s_aufnr_suche-aufnr.
          lv_index = syst-tabix.
          wd_context->get_child_node( name = wd_this->wdctx_t_auftraege )->set_lead_selection_index( index = lv_index ).

          wd_context->get_child_node( name = wd_this->wdctx_s_ui_labels )->invalidate( ).
*
          WHEN 'BTN_PO_DATEN':.

          AUTHORITY-CHECK OBJECT 'ZIA_2DI_EX'             "#EC CI_SUBRC
            ID 'ZIA_2ACTVT' FIELD '02'.
          IF sy-subrc NE 0.
            DATA lv_message1 TYPE t100-text.
            MESSAGE e385(zia_2_real) INTO lv_message1.
            DATA(lo_msg_mgrx1) = wd_this->wd_get_api( )->get_message_manager( ).
            lo_msg_mgrx1->report_error_message( lv_message1 ).
          ENDIF.

          wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_element( )->get_static_attributes( IMPORTING static_attributes = ls_date_nav ).
          wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_child_node( name = ls_date_nav-last_klicked_calender )->get_element( )->get_static_attributes( IMPORTING static_attributes = ls_date_navigator ).
          DATA(li_personelocation) = NEW zcl_ia_2person_location( iv_ti_date = ls_date_navigator-firstselecteddate
                                                                 iv_ti_peri = CONV zia_2_perimeters( ls_date_nav-perimeter ) ).
          lo_msg_mgr = wd_this->wd_get_api( )->get_message_manager( ).

          CHECK li_personelocation->check_send_data_to_po( ).
          li_personelocation->invoke_ti_webservice( CHANGING co_message_manager = wd_this->mo_message_manager ).

          wd_this->mo_message_manager->reset( ).
          " Prepare BAPIRET2 structure with message details
          DATA(ls_bapiret) = VALUE bapiret2(
            type       = 'E'
            message_v1 = sy-msgv1
             ).

          ls_bapiret-message = |{ sy-msgv1 }: { li_personelocation->gs_output-error }|.
          wd_this->mo_message_manager->add_bapiret( is_bapiret = ls_bapiret ).
          wd_this->mo_message_manager->display_messages( ).

          WHEN 'BTN_LOG_PO_DATEN':.
          DATA: lo_window_manager TYPE REF TO if_wd_window_manager,
                lo_api_component  TYPE REF TO if_wd_component,
                lo_window         TYPE REF TO if_wd_window,
                lt_buttons        TYPE wdr_popup_button_list,
                ls_canc_action    TYPE wdr_popup_button_action.

          "************************************************************************************************************************
          "*  DATEN FÜR POPUP AUFBEREITEN, FEHLERPRÜFUNG
          "************************************************************************************************************************
          wd_context->get_child_node( name = wd_this->wdctx_t_log_po_data )->invalidate( ).

          IF wd_context->get_child_node( name = wd_this->wdctx_t_log_po_data )->get_element_count( ) = 0.
            wd_this->wd_get_api( )->get_message_manager( )->report_t100_message( EXPORTING msgid = 'ZIA_2_REAL'
                                                                                           msgno = '251'
                                                                                           msgty = 'E' ).
            RETURN.
          ENDIF.

          "*************************************************************************************************************************
          " *  POPUP ÖFFNEN
          " ************************************************************************************************************************
          lo_api_component           = wd_this->wd_get_api( ).
          lo_window_manager          = lo_api_component->get_window_manager( ).
          ls_canc_action-action_name = '*'.
          lt_buttons = lo_window_manager->get_buttons_close( ).
          lo_window = lo_window_manager->create_and_open_popup(
            window_name          = 'W_POPUP_LOG_PO_DATA'
            message_type         = if_wd_window=>co_msg_type_none
            message_display_mode = if_wd_window=>co_msg_display_mode_selected
            buttons              = lt_buttons
*            title                = 'Test Po Log'
            title                = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/PO_LOG_DATA' )
            cancel_action        = ls_canc_action  ).

          wd_this->mo_popup = lo_window.

      ENDCASE.

    WHEN 'ON_CELL_ACTION'.

      DATA lo_cell_action TYPE REF TO cl_salv_wd_table_cell_action .
      lo_cell_action ?= io_event->get_object( name = 'R_PARAM' ).

      CASE lo_cell_action->if_salv_wd_table_event~cmp_usage_name.

        WHEN 'ALV_TI_DISPO'.   "NACHWEISLOG
          DATA: ls_dispo_mains TYPE wd_this->element_t_dispo_mains.
          wd_context->get_child_node( name = wd_this->wdctx_t_dispo_mains )->get_element( )->get_static_attributes( IMPORTING static_attributes = ls_dispo_mains ).
          wd_context->get_child_node( name = wd_this->wdctx_s_log_entry )->get_element( )->set_attribute( EXPORTING value =  ls_dispo_mains-lo_nachweis_log
                                                                                                                    name  = 'O_LOG' ).
          wd_this->popup_nachweis_log( ).

        WHEN 'ALV_TI_AUFTRAEGE'.
          "ACTION AUF DEM AUFTRÄGE ALV
          wd_context->get_child_node( name = wd_this->wdctx_t_dispo_quali )->invalidate( ).
          wd_context->get_child_node( name = wd_this->wdctx_t_dispo_mains )->invalidate( ).
          wd_context->get_child_node( name = wd_this->wdctx_t_auftraege )->set_lead_selection_index( index = lo_cell_action->if_salv_wd_table_cell_action~index ).
      ENDCASE.

      "DISPO -> SICHERN GEKLICKT
    WHEN 'ON_YES'.
      ##NEEDED     DATA: lt_t_dispo_mains TYPE wd_this->elements_t_dispo_mains,
         ##NEEDED        ls_t_auftraege   TYPE wd_this->element_t_auftraege.

      wd_context->get_child_node( name = wd_this->wdctx_t_auftraege )->get_lead_selection( )->get_static_attributes( IMPORTING static_attributes = ls_t_auftraege ).

      ##NEEDED     DATA(lt_dispo_mains) = wd_assist->get_dispo_data( is_auftraege = ls_t_auftraege ).


      wd_context->get_child_node( name = wd_this->wdctx_t_auftraege )->get_lead_selection( )->get_static_attributes( IMPORTING static_attributes = ls_auftrag ).
      wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_static_attributes( IMPORTING static_attributes = ls_date_nav ).
      wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_child_node( name = ls_date_nav-last_klicked_calender )->get_element( )->get_static_attributes( IMPORTING static_attributes = ls_date_navigator ).
      ls_auftrag-image_source_dispo_status = zcl_ia_2di_order=>get_dispo_status_as_icon( iv_datum = ls_date_navigator-firstselecteddate  iv_aufnr = ls_auftrag-aufnr ).
      wd_context->get_child_node( name = wd_this->wdctx_t_auftraege )->get_lead_selection( )->set_static_attributes( static_attributes = ls_auftrag ).
      wd_context->get_child_node( name = wd_this->wdctx_t_mp_arbst )->get_lead_selection( )->get_static_attributes( IMPORTING static_attributes = ls_mp_arbst ).
      ls_mp_arbst-image_source = zcl_ia_2dispo_usr=>get_dispo_status_as_icon( iv_datum = ls_date_navigator-firstselecteddate
                                                                                      iv_arbst = CONV zia_2_di_wrkplace( ls_mp_arbst-arbst_stext )
                                                                                      iv_perimter = CONV zia_2_perimeters( ls_date_nav-perimeter ) ).
      wd_context->get_child_node( name = wd_this->wdctx_t_mp_arbst )->get_lead_selection( )->set_static_attributes( static_attributes = ls_mp_arbst ).

  ENDCASE.

ENDMETHOD.

method POPUP_DISPONIEREN .
    wd_this->wd_get_api( )->get_window_manager( )->create_window( window_name            = 'W_DISPO'
                                                                title                  = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/DISPONIEREN' )
                                                                message_display_mode   = if_wd_window=>co_msg_display_mode_selected
                                                                close_button           = abap_true
                                                                close_in_any_case      = abap_false
                                                                button_kind            = if_wd_window=>co_buttons_yesno
                                                                message_type           = if_wd_window=>co_msg_type_none
                                                                default_button         = if_wd_window=>co_button_ok )->open( ).

endmethod.

method POPUP_NACHWEIS_LOG .
  IF wd_this->wd_cpuse_log_window( )->has_active_component( ) IS INITIAL.
    wd_this->wd_cpuse_log_window( )->create_component( ).
  ENDIF.

  wd_this->wd_get_api( )->get_window_manager( )->create_window_for_cmp_usage( interface_view_name  = 'W_EVIDENCE_LOG'
                                                                              component_usage_name = 'LOG_WINDOW'
                                                                              title                = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/EVIDENCE_LOG' ) )->open( ).
endmethod.

METHOD popup_progress_indicator .
  IF wd_this->mo_pi_assist IS INITIAL.

    IF wd_this->wd_cpuse_pi_window( )->has_active_component( ) IS INITIAL.
      wd_this->wd_cpuse_pi_window( )->create_component( ).
    ENDIF.

    DATA lo_interfacecontroller TYPE REF TO ziwci_ia_wdc_2pi_window.
    lo_interfacecontroller = wd_this->wd_cpifc_pi_window( ).
    wd_this->mo_pi_assist = lo_interfacecontroller->get_model( ).

  ENDIF.

   wd_this->wd_get_api( )->get_window_manager( )->create_window_for_cmp_usage( interface_view_name  = 'W_MAIN'
                                                                              component_usage_name = 'PI_WINDOW'
                                                                              title                = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIO_3/DREHBUCHGENERIERUNG' ) )->open( ).


ENDMETHOD.

METHOD render_ti_auftraege_alv .
**************************************************************************************
* DATA-Definition
**************************************************************************************
  DATA: lo_alv_model              TYPE REF TO cl_salv_wd_config_table,
        l_ref_interfacecontroller TYPE REF TO iwci_salv_wd_table,
        l_ref_cmp_usage           TYPE REF TO if_wd_component_usage.

  ##NEEDED DATA: lv_read_mode TYPE wdy_boolean.
**************************************************************************************
* CREATE ALV
**************************************************************************************
  l_ref_cmp_usage = wd_this->wd_cpuse_alv_ti_auftraege( ).

  IF l_ref_cmp_usage->has_active_component( ) IS INITIAL.
    l_ref_cmp_usage->create_component( ).
  ENDIF.

  l_ref_interfacecontroller = wd_this->wd_cpifc_alv_ti_auftraege( ).
  lo_alv_model = l_ref_interfacecontroller->get_model( ).

**************************************************************************************
* START DEFAULT ALV RENDERINMG
**************************************************************************************
  wd_this->config_ti_auftraege_alv( io_alv_model = lo_alv_model ).
ENDMETHOD.

METHOD render_ti_dispo_alv .
**************************************************************************************
* DATA-Definition
**************************************************************************************
  DATA: lo_alv_model              TYPE REF TO cl_salv_wd_config_table,
        l_ref_interfacecontroller TYPE REF TO iwci_salv_wd_table,
        l_ref_cmp_usage           TYPE REF TO if_wd_component_usage.

  ##NEEDED DATA: lv_read_mode TYPE wdy_boolean.
**************************************************************************************
* CREATE ALV
**************************************************************************************
  l_ref_cmp_usage = wd_this->wd_cpuse_alv_ti_dispo( ).

  IF l_ref_cmp_usage->has_active_component( ) IS INITIAL.
    l_ref_cmp_usage->create_component( ).
  ENDIF.

  l_ref_interfacecontroller = wd_this->wd_cpifc_alv_ti_dispo( ).
  lo_alv_model = l_ref_interfacecontroller->get_model( ).

**************************************************************************************
* START DEFAULT ALV RENDERINMG
**************************************************************************************
  wd_this->config_ti_dispo_alv( io_alv_model = lo_alv_model ).


ENDMETHOD.

METHOD render_ti_quali_alv .
**************************************************************************************
* DATA-Definition
**************************************************************************************
  DATA: lo_alv_model              TYPE REF TO cl_salv_wd_config_table,
        l_ref_interfacecontroller TYPE REF TO iwci_salv_wd_table,
        l_ref_cmp_usage           TYPE REF TO if_wd_component_usage.

  ##NEEDED DATA: lv_read_mode TYPE wdy_boolean.
**************************************************************************************
* CREATE ALV
**************************************************************************************
  l_ref_cmp_usage = wd_this->wd_cpuse_alv_ti_quali( ).

  IF l_ref_cmp_usage->has_active_component( ) IS INITIAL.
    l_ref_cmp_usage->create_component( ).
  ENDIF.

  l_ref_interfacecontroller = wd_this->wd_cpifc_alv_ti_quali( ).
  lo_alv_model = l_ref_interfacecontroller->get_model( ).

**************************************************************************************
* START DEFAULT ALV RENDERINMG
**************************************************************************************
  wd_this->config_ti_quali_alv( io_alv_model = lo_alv_model ).
ENDMETHOD.

method SET_GSMR .
  DATA: ls_dispo TYPE ZIA_2_DI_DISPO_ALV_S.

  rv_return = abap_false.
  ls_dispo = is_dispo.

  "*******************
  "* Anything else to do?
  "***************
  rv_return = abap_true.

  CASE iv_cmp_usage_name.
    WHEN: 'ALV_TI_QUALI'.
      wd_assist->wd_set_dispo_elemnt( EXPORTING is_dispo   = ls_dispo
                                                ii_element = wd_context->get_child_node( name = wd_this->wdctx_t_dispo_quali )->get_lead_selection( ) ).
    WHEN: 'ALV_TI_DISPO'.
      wd_assist->wd_set_dispo_elemnt( EXPORTING is_dispo   = ls_dispo
                                                ii_element = wd_context->get_child_node( name = wd_this->wdctx_t_dispo_mains )->get_lead_selection( ) ).
  ENDCASE.


endmethod.

method SET_IR_NUMMER .
  "*******************
  "* Noch was machen?
  "***************
  DATA: ls_auftrag TYPE wd_this->element_t_auftraege.

  wd_context->get_child_node( name = wd_this->wdctx_t_auftraege )->get_element( index = iv_index )->get_static_attributes( IMPORTING static_attributes = ls_auftrag ).

*  UPDATE zia_2di_orders SET zir_nummer = ls_auftrag-zir_nummer WHERE aufnr EQ ls_auftrag-aufnr.
   wd_assist->update_di_orders( is_auftrag = ls_auftrag ).
endmethod.

METHOD set_name_for_ueuser .
  DATA: ls_dispo TYPE zia_2_di_dispo_alv_s.
*
  rv_return = abap_false.
  ls_dispo = is_dispo.
*
*  "*******************
*  "* Initialization with empty E/UE/U-User field
*  "***************
  IF is_dispo-zueuser IS INITIAL.
    rv_return = abap_true.
*
    CASE iv_cmp_usage_name.
      WHEN: 'ALV_TI_QUALI'.
        wd_assist->wd_clear_dispo_elemnt( is_dispo   = is_dispo
                                          ii_element = wd_context->get_child_node( name = wd_this->wdctx_t_dispo_quali )->get_lead_selection( ) ).
      WHEN: 'ALV_TI_DISPO'.

        wd_assist->wd_clear_dispo_elemnt( is_dispo   = is_dispo
                                          ii_element = wd_context->get_child_node( name = wd_this->wdctx_t_dispo_mains )->get_lead_selection( ) ).
    ENDCASE.

    RETURN.
  ENDIF.

  ls_dispo = is_dispo.
  TRY.
      wd_assist->set_new_dispo_user( CHANGING cs_data = ls_dispo ).
    ##NO_HANDLER   ##NEEDED   CATCH zcx_ia_2failure INTO DATA(lx_exc).
  ENDTRY.
*  "Neues LogObjekt erstellen, oder das Log initialisieren
  IF ls_dispo-lo_nachweis_log IS INITIAL.
    ls_dispo-lo_nachweis_log = NEW ZCL_IA_2certificates_LOG( ).
  ELSE.
    ls_dispo-lo_nachweis_log->clear( ).
  ENDIF.
*
*  "access
  IF iv_cmp_usage_name EQ 'ALV_TI_DISPO'.
    DATA: ls_date_nav TYPE wd_this->element_date_navigator.
    wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_static_attributes( IMPORTING static_attributes = ls_date_nav ).
    wd_this->mo_nachweise->set_perimeter( iv_perimeter = CONV zia_2_perimeters( ls_date_nav-perimeter ) ).

    IF zcl_ia_2di_dispo=>has_zutritt( EXPORTING io_nachweise = wd_this->mo_nachweise
                                                 iv_id_dispo  = ls_dispo-id_dispo
                                                 iv_id_main = CONV zia_2_id_externals( ls_dispo-id_main )
                                       CHANGING  co_nachweis_log = ls_dispo-lo_nachweis_log ).
      "Context Daten
      ls_dispo-img_source_zutritt = wd_assist->get_path_to_mime( iv_mime = '~Icon/Approve' ).
    ELSE.
      "Context Daten
      ls_dispo-img_source_zutritt = wd_assist->get_path_to_mime( iv_mime = '~Icon/Reject' ).
    ENDIF.
  ENDIF.
*
*
  IF ls_dispo-zueuser IS INITIAL.
    "Context Daten
    ls_dispo-img_source_zutritt = wd_assist->get_path_to_mime( iv_mime = '~Icon/Reject' ).
*    CLEAR: ls_dispo-zueuser, ls_dispo-zuname, ls_dispo-zno_dispo.
    CLEAR:  ls_dispo-zuname, ls_dispo-zno_dispo.
    ls_dispo-zueuser = is_dispo-zueuser.
    rv_return = abap_false.
  ELSE.
    rv_return = abap_true.
  ENDIF.
*
*
  CASE iv_cmp_usage_name.
    WHEN: 'ALV_TI_QUALI'.
      wd_assist->wd_set_dispo_elemnt( EXPORTING is_dispo   = ls_dispo
                                               ii_element = wd_context->get_child_node( name = wd_this->wdctx_t_dispo_quali )->get_lead_selection( ) ).
    WHEN: 'ALV_TI_DISPO'.
      wd_assist->wd_set_dispo_elemnt( EXPORTING is_dispo   = ls_dispo
                                                ii_element = wd_context->get_child_node( name = wd_this->wdctx_t_dispo_mains )->get_lead_selection( ) ).
  ENDCASE.
ENDMETHOD.

METHOD set_ws_warn.

  "-----------------------------------------------------------------------
  " Purpose:
  "   Set a flag indicating that a warning message about missing
  "   Work Supervisor (AL) should be shown in the MAIN view after the
  "   Disposition popup is closed.
  "
  " Why only the flag?
  "   - The actual message text comes from a T100 message (message class),
  "     so it does not need to be stored here.
  "   - The MAIN view (WDDOMODIFYVIEW) reads this flag and triggers
  "     report_t100_message(...) with message_id/msgno/msgty.
  "
  " Usage:
  "   - Called inside V_DISPO_VIS->ONACTIONOK after determining a yellow
  "     disposition status (i.e. personnel exists but no AL selected).
  "   - MAIN view resets the flag after showing the warning.
  "-----------------------------------------------------------------------

  wd_this->gv_ws_warn_pending = iv_pending.
ENDMETHOD.

* +-------------------------------------------------------------------+
* |  event handlers                                                   |
* +-------------------------------------------------------------------+

METHOD catch_keep_alive_pi .
  "*******************
  "* Start der Drehbuchgenerierung
  "***************
  DATA: ls_date_nav           TYPE wd_this->element_date_navigator,
        ls_date_navigator_gbt TYPE wd_this->element_date_navigator_gbt.

  wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_element( )->get_static_attributes( IMPORTING static_attributes = ls_date_nav ).
  "Initialisierung vom DB Generator.
  IF wd_this->mo_db_generator IS INITIAL.
    wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_child_node( name = ls_date_nav-last_klicked_calender )->get_element( )->get_static_attributes( IMPORTING static_attributes = ls_date_navigator_gbt ).
    wd_this->mo_db_generator = NEW zcl_ia_2di_db_generator( iv_datum      = ls_date_navigator_gbt-firstselecteddate
                                                            iv_perimeter  = CONV zia_2_perimeters( ls_date_nav-perimeter ) ).
  ENDIF.

  IF wd_this->mo_db_generator->is_done( ) EQ abap_false.
    wd_this->mo_db_generator->do_work( ).
    wd_this->mo_pi_assist->set_status_comp( wd_this->mo_db_generator->get_status_text( ) ).
    wd_this->mo_pi_assist->set_progress_msg( wd_this->mo_db_generator->get_msg_text( ) ).
    wd_this->mo_pi_assist->set_percent_comp( wd_this->mo_pi_assist->get_percent_comp( ) + wd_this->mo_db_generator->gv_stepping ).
  ELSE.
    wd_this->mo_zip = wd_this->mo_db_generator->go_zip.
    wd_this->wd_cpuse_pi_window( )->delete_component( ).
    "Get the binary stream for ZIP file
    DATA(lv_zip_xstring) = wd_this->mo_zip->save( ).
    wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_child_node( name = ls_date_nav-last_klicked_calender )->get_lead_selection( )->get_static_attributes( IMPORTING static_attributes = ls_date_navigator_gbt ).

    "Zip File als Download bereitstellen
    cl_wd_runtime_services=>attach_file_to_response(
      EXPORTING
        i_filename      = |{ sy-sysid }_:{ ls_date_nav-perimeter }_:{ ls_date_navigator_gbt-firstselecteddate }.zip|
        i_content       = lv_zip_xstring
        i_mime_type     = 'application/zip'
      ).
    CLEAR: wd_this->mo_db_generator, wd_this->mo_pi_assist.
  ENDIF.
ENDMETHOD.

method CATCH_WINDOW_CLOSE_PI .

  DATA: lt_text TYPE string_table.

  APPEND INITIAL LINE TO lt_text ASSIGNING FIELD-SYMBOL(<lv_text>).
  <lv_text> = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIO_3/DREHBUECHER_NICHT_VOLLSTAENDIG' ).
  APPEND INITIAL LINE TO lt_text ASSIGNING <lv_text>.
  <lv_text> = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIO_3/DREHBUECHER_ERNEUT_GENERIEREN' ).
  APPEND INITIAL LINE TO lt_text ASSIGNING <lv_text>.
  <lv_text> = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIO_3/APPLIKATION_NICHT_VERLASSEN' ).

  wd_this->wd_get_api( )->get_window_manager( )->create_popup_to_confirm( text         = lt_text
                                                                          button_kind  = if_wd_window=>co_buttons_ok
                                                                          close_button = abap_false
                                                                          window_title = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIO_3/DREHBUECHER_GENERIEREN_ERFOLGREICH' ) )->open( ).


  "Get the binary stream for ZIP file
  DATA(lv_zip_xstring) = wd_this->mo_zip->save( ).

  DATA: ls_date_navigator_GBT TYPE wd_this->element_date_navigator_GBT.
  wd_context->get_child_node( name = wd_this->wdctx_date_navigator_GBT )->get_lead_selection( )->get_static_attributes( IMPORTING static_attributes = ls_date_navigator_GBT ).

  "Zip File als Download bereitstellen
  cl_wd_runtime_services=>attach_file_to_response(
    EXPORTING
      i_filename      = |{ ls_date_navigator_GBT-firstselecteddate }.zip|
      i_content       = lv_zip_xstring
      i_mime_type     = 'application/zip'
  ).
endmethod.

* +-------------------------------------------------------------------+
* |  supply methods                                                   |
* +-------------------------------------------------------------------+

*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA
*----------------------------------------------------------------------*
*
*-----------ÄNDERUNGSDOKUMENTATION / DOCUMENTATION OF CHANGES----------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER
* BESCHREIBUNG / DESCRIPTION: TO GET ALL ORDER DETAILS
*----------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM
* CODE MIGRATED FROM - M02(201)
* M02 - WDC - ZIO_5_TI_SCHICHTPLANUNG, SUPPLY FUNCION(METHOD) -
* SUPPLY_AUFTRAEGE
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)
*         ...
*----------------------------------------------------------------------*
METHOD supply_auftraege .
  DATA: lt_auftraege      TYPE wd_this->elements_t_auftraege,
        ls_date_nav       TYPE wd_this->element_date_navigator,
        ls_date_navigator TYPE wd_this->element_date_navigator_gbt,
        ls_mp_arbst       TYPE wd_this->element_t_mp_arbst,
 ##NEEDED       lo_status         TYPE REF TO zcl_ia_2lofpm_clo_status,
 ##NEEDED       lo_status_agent   TYPE REF TO zcl_ia_2lofpm_cla_status.

*  FIELD-SYMBOLS: <ls_orders> TYPE zia_2_di_orders_wd_s.
  DATA lv_maintordovrlprocsubphase TYPE eam_ostat_sphase.

  "READ DATA NAVIGATOR FOR CURRENTLY SELECTED DATE
  "CURRENTLY SELECTED JOB
  wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_element( )->get_static_attributes( IMPORTING static_attributes = ls_date_nav ).
  wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_child_node( name = ls_date_nav-last_klicked_calender )->get_element( )->get_static_attributes( IMPORTING static_attributes = ls_date_navigator ).
  wd_context->get_child_node( name = wd_this->wdctx_t_mp_arbst )->get_lead_selection( )->get_static_attributes( IMPORTING static_attributes = ls_mp_arbst ).
  " Set the currently selected date from the date navigator to controller state
  wd_this->gv_selected_date = ls_date_navigator-firstselecteddate.
  "*******************
  "* SPECIAL WORKPLACE
  "***************
  IF ls_mp_arbst-arbst_stext IS INITIAL..
    " TO GET ORDER NUMBER BASED ON DATE AND TUNNEL
    DATA(lt_spez_as_auftraege) = wd_assist->get_spez_as_auftraege( iv_first_date = ls_date_navigator-firstselecteddate iv_peri = ls_date_nav-perimeter  )
.
    LOOP AT lt_spez_as_auftraege ASSIGNING FIELD-SYMBOL(<ls_spez>) WHERE counter = 0 .
      lt_auftraege = wd_assist->get_all_orders( iv_aufnr = <ls_spez>-aufnr ).
    ENDLOOP.
  ELSE.
    "*******************
    "* ORDERS FOR CUSTOMIZED WORKPLACES
    "***************
    DATA(lt_auftraege1) = wd_assist->get_orders( iv_first_date = ls_date_navigator-firstselecteddate iv_peri = ls_date_nav-perimeter iv_arbst_stext = ls_mp_arbst-arbst_stext  ).
    lt_auftraege = lt_auftraege1[].

  ENDIF.
  "* READ ADDITIONAL DATA ABOUT THE ORDER
  " CALLING GET_INSTANCE METHOD
  TRY.
      zcl_ia_2lofpm_clh_application=>get_instance( iv_applid = 'GBT' ).
    ##NO_HANDLER   ##NEEDED   CATCH cx_static_check INTO DATA(lx_static_check).
  ENDTRY.
  " CREATES AND RETURNS A VALID STATUS AGENT
  lo_status_agent = zcl_ia_2lofpm_cla_agency=>get_status_agent( ).

  LOOP AT lt_auftraege ASSIGNING FIELD-SYMBOL(<ls_auftrag>).
    "ANZAHL MAINS
    <ls_auftrag>-anzahl_mains = wd_assist->get_quali( iv_aufnr = <ls_auftrag>-aufnr ).
    "DISPOSTATUS
    <ls_auftrag>-image_source_dispo_status = zcl_ia_2di_order=>get_dispo_status_as_icon( iv_datum = ls_date_navigator-firstselecteddate iv_aufnr = <ls_auftrag>-aufnr ).

    "ORDER BLOCK
    "IS THE WORKPLACE EDITABLE => BLOCK AND DISPLAY ORDERS
    IF ls_mp_arbst-edit_mode EQ abap_true.
      <ls_auftrag>-is_locked = abap_false.
      TRY.
          IF zcl_ia_2di_order=>is_in_anw_stat_editable( iv_aufnr = <ls_auftrag>-aufnr ) EQ abap_true.
            zcl_ia_2di_order=>lock( iv_aufnr = <ls_auftrag>-aufnr ).
            <ls_auftrag>-enabled = abap_true.
            <ls_auftrag>-is_locked = abap_true.
            <ls_auftrag>-dispo_action_text = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/DISPONIEREN' ).
          ELSE.
            <ls_auftrag>-enabled = abap_false.
            <ls_auftrag>-dispo_action_text = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/ANZEIGEN' ).
            <ls_auftrag>-lock_text = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/NO_EDIT_IN_STATUS' ).
          ENDIF.
          " RAISING EXCEPTION
        CATCH zcx_ia_2failure INTO DATA(lx_fehler).

          LOOP AT lx_fehler->get_bapiret( ) ASSIGNING FIELD-SYMBOL(<ls_bapiret>). "#EC CI_NESTED
            <ls_auftrag>-lock_text = zcl_ia_2utilities=>get_bapiret_text( is_bapiret = <ls_bapiret> ).
            <ls_auftrag>-dispo_action_text = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/ANZEIGEN' ).
            EXIT.
          ENDLOOP.
      ENDTRY.
    ELSE.
      <ls_auftrag>-enabled = abap_false.
      <ls_auftrag>-dispo_action_text = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/ANZEIGEN' ).
    ENDIF.
    "STATUS DAZULESEN
    <ls_auftrag>-status = lo_status_agent->get_ustat_as_string( iv_objnr = <ls_auftrag>-objnr ).

    lv_maintordovrlprocsubphase =  wd_assist->get_subphase( iv_aufnr = <ls_auftrag>-aufnr ).
    DATA(lv_subphase) =  wd_assist->get_results( iv_maintordovrlprocsubphase = lv_maintordovrlprocsubphase ).
    <ls_auftrag>-maintordovrlprocsubphase = lv_maintordovrlprocsubphase.
    <ls_auftrag>-eamovrlprocsubphasedesc  = lv_subphase.
  ENDLOOP.
  " SORT INTERNAL TABLE BY ORDER NUMBER
  SORT lt_auftraege BY aufnr ASCENDING.
  " BIND THE INTERNAL TABLE LT_AUFTRAEGE TO THE CONTEXT NODE
  node->bind_table( new_items            = lt_auftraege
                  set_initial_elements = abap_true ).
ENDMETHOD.

*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, BERN/BERNE/BERNA
*----------------------------------------------------------------------*
*
*-----------ÄNDERUNGSDOKUMENTATION / DOCUMENTATION OF CHANGES----------*
* VERSION SAP-REL    DATUM / DATE      ENTWICKLER / DEVELOPER
* BESCHREIBUNG / DESCRIPTION: We are getting dates
*----------------------------------------------------------------------*
* >000<   7.50       24.03.2025        TCS / SIVASURYA KUCHERLA
* PROGRAMMERSTELLUNG / CREATION OF PROGRAM
* CODE MIGRATED FROM - M02(201)
* M02 - WDC - ZIO_5_TI_SCHICHTPLANUNG, SUPPLY FUNCION(METHOD) -
* SUPPLY_DATE_NAVIGATOR
*----------------------------------------------------------------------*
* >001<   7.50       TT.MM.JJJJ        FIRMA(COMPANY) / NAME(NAME)
*         ...
*----------------------------------------------------------------------*
METHOD supply_date_navigator .
  " Declaring the context node
  DATA ls_date_navigator TYPE wd_this->element_date_navigator.
  " Passing Node and Tunnel to context node
  ls_date_navigator-last_klicked_calender = 'DATE_NAVIGATOR_CBT'.
  ls_date_navigator-perimeter = 'CBT'.
  " Bind the structure LS_DATE_NAVIGATOR to the context node
  node->bind_structure( new_item             = ls_date_navigator
                        set_initial_elements = abap_true ).
ENDMETHOD.

METHOD supply_date_navigator_cbt.
  " Declaring the context node
  DATA ls_date_navigator_cbt TYPE wd_this->element_date_navigator_cbt.
  " Getting dates
  zcl_ia_2utilities=>get_date_interval( IMPORTING ev_firstselecteddate = ls_date_navigator_cbt-firstselecteddate
                                                   ev_startswith        = ls_date_navigator_cbt-startswith
                                                   ev_lastselecteddate  = ls_date_navigator_cbt-firstselecteddate ).
  " Filling last selected Date
  ls_date_navigator_cbt-lastselecteddate = ls_date_navigator_cbt-firstselecteddate.
  " Bind the workarea LS_NAVIGATOR_CBT to the context node
  node->bind_structure( new_item             = ls_date_navigator_cbt
                        set_initial_elements = abap_true ).
ENDMETHOD.

METHOD supply_date_navigator_gbt .
  " Declaring the context node
  DATA ls_date_navigator_gbt TYPE wd_this->element_date_navigator_gbt.
  " Getting dates
  zcl_ia_2utilities=>get_date_interval( IMPORTING ev_firstselecteddate = ls_date_navigator_gbt-firstselecteddate
                                                   ev_startswith        = ls_date_navigator_gbt-startswith
                                                   ev_lastselecteddate  = ls_date_navigator_gbt-firstselecteddate ).
  " Filling last selected Date
  ls_date_navigator_gbt-lastselecteddate = ls_date_navigator_gbt-firstselecteddate.
  " Bind the workarea LS_NAVIGATOR_GBT to the context node
  node->bind_structure( new_item             = ls_date_navigator_gbt
                        set_initial_elements = abap_true ).
ENDMETHOD.

METHOD supply_dispo_mains .

  DATA: lt_t_dispo_mains TYPE wd_this->elements_t_dispo_mains,
        ls_t_auftraege   TYPE wd_this->element_t_auftraege.

  wd_context->get_child_node( name = wd_this->wdctx_t_auftraege )->get_lead_selection( )->get_static_attributes( IMPORTING static_attributes = ls_t_auftraege ).

  DATA(lt_dispo_mains) = wd_assist->get_dispo_data( is_auftraege = ls_t_auftraege ).

  LOOP AT lt_dispo_mains ASSIGNING FIELD-SYMBOL(<ls_dispo_mains>).

    APPEND INITIAL LINE TO lt_t_dispo_mains ASSIGNING FIELD-SYMBOL(<ls_t_dispo_mains>).
    <ls_t_dispo_mains>-id_dispo = <ls_dispo_mains>-zid_dispo.
    <ls_t_dispo_mains>-id_quali = <ls_dispo_mains>-zid_quali.
    <ls_t_dispo_mains>-aufnr = <ls_dispo_mains>-aufnr.
    <ls_t_dispo_mains>-datum = <ls_dispo_mains>-ztag.

    <ls_t_dispo_mains>-zquali = zcl_ia_2di_qualis=>get_quali_ktext( iv_objid = CONV objid( <ls_dispo_mains>-zobjid )
                                                                    iv_objty = CONV objty( <ls_dispo_mains>-zobjty ) ).

    <ls_t_dispo_mains>-zquali_txt = zcl_ia_2di_qualis=>get_quali_txt( iv_objid = CONV objid( <ls_dispo_mains>-zobjid )
                                                                      iv_objty = CONV objty( <ls_dispo_mains>-zobjty ) ).


    <ls_t_dispo_mains>-zsc = <ls_dispo_mains>-is_sc.
    <ls_t_dispo_mains>-zal = <ls_dispo_mains>-is_al.

    <ls_t_dispo_mains>-zutritt = ''.


    <ls_t_dispo_mains>-zueuser = <ls_dispo_mains>-zueuser.
    <ls_t_dispo_mains>-add_extern = ''.

    <ls_t_dispo_mains>-vorname = <ls_dispo_mains>-vorname.
    <ls_t_dispo_mains>-nachname = <ls_dispo_mains>-nachname.
    <ls_t_dispo_mains>-firma = <ls_dispo_mains>-firma.

    "Vollständiger Name
    IF <ls_dispo_mains>-vorname IS NOT INITIAL AND <ls_dispo_mains>-nachname IS NOT INITIAL.
      <ls_t_dispo_mains>-zuname = |{ <ls_dispo_mains>-nachname } { <ls_dispo_mains>-vorname }|.
    ENDIF.
    "Firma
    <ls_t_dispo_mains>-firma = <ls_dispo_mains>-firma.

    "Wenn Firma vorhanden, im Fullname eintragen
    IF <ls_t_dispo_mains>-firma IS NOT INITIAL.
      <ls_t_dispo_mains>-zuname =  |{ <ls_t_dispo_mains>-zuname }| & |({ <ls_t_dispo_mains>-firma })|.
*      <ls_t_dispo_mains>-zuname = <ls_t_dispo_mains>-zuname && ' (' && <ls_t_dispo_mains>-firma && ')'.
    ENDIF.

    <ls_t_dispo_mains>-id_main = <ls_dispo_mains>-id_extern.
    <ls_t_dispo_mains>-telefonnummer = <ls_dispo_mains>-telefonnummer.
    <ls_t_dispo_mains>-spras = <ls_dispo_mains>-spras.
    <ls_t_dispo_mains>-zno_dispo = <ls_dispo_mains>-zno_dispo.
    <ls_t_dispo_mains>-gsmr = <ls_dispo_mains>-gsmr.


    <ls_t_dispo_mains>-read_only = ''.
    <ls_t_dispo_mains>-enabled = ls_t_auftraege-enabled.
    <ls_t_dispo_mains>-is_selected = ''.
    <ls_t_dispo_mains>-tooltip = ''.
    <ls_t_dispo_mains>-img_source_status = ''.

    "Neues LogObjekt erstellen, oder das Log initialisieren
    IF <ls_t_dispo_mains>-lo_nachweis_log IS INITIAL.
      <ls_t_dispo_mains>-lo_nachweis_log = NEW ZCL_IA_2certificates_LOG( iv_zuname = <ls_t_dispo_mains>-zuname ). "+>001<
    ELSE.
      <ls_t_dispo_mains>-lo_nachweis_log->clear( ).
    ENDIF.

    "Zutritt
    DATA: ls_date_nav TYPE wd_this->element_date_navigator.
    wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_static_attributes( IMPORTING static_attributes = ls_date_nav ).
    wd_this->mo_nachweise->set_perimeter( iv_perimeter = CONV zia_2_perimeters( ls_date_nav-perimeter ) ).

    IF ( <ls_t_dispo_mains>-id_main IS NOT INITIAL OR <ls_t_dispo_mains>-zueuser IS NOT INITIAL )
       AND ( zcl_ia_2di_dispo=>has_zutritt( EXPORTING io_nachweise = wd_this->mo_nachweise
                                                       iv_id_dispo  = <ls_t_dispo_mains>-id_dispo
                                                       iv_id_main = <ls_t_dispo_mains>-id_main
                                             CHANGING  co_nachweis_log = <ls_t_dispo_mains>-lo_nachweis_log ) ).
      <ls_t_dispo_mains>-img_source_zutritt = wd_assist->get_path_to_mime( iv_mime = '~Icon/Approve' ).
    ELSE.
      <ls_t_dispo_mains>-img_source_zutritt = wd_assist->get_path_to_mime( iv_mime = '~Icon/Reject' ).
    ENDIF.

  ENDLOOP.

  SORT lt_t_dispo_mains BY datum ASCENDING id_quali ASCENDING.

  node->bind_table( new_items            =  lt_t_dispo_mains
                    set_initial_elements = abap_true ).
ENDMETHOD.

METHOD supply_dispo_quali .
  DATA: lt_t_dispo_quali TYPE wd_this->elements_t_dispo_quali,
        ls_t_auftraege   TYPE wd_this->element_t_auftraege.

  wd_context->get_child_node( name = wd_this->wdctx_t_auftraege )->get_lead_selection( )->get_static_attributes( IMPORTING static_attributes = ls_t_auftraege ).

  DATA(lt_quali) = wd_assist->get_all_quali( iv_aufnr = ls_t_auftraege-aufnr ).
  " Set the selected order number (AUFNR) into the controller state
  wd_this->gv_aufnr = ls_t_auftraege-aufnr.
  LOOP AT lt_quali ASSIGNING FIELD-SYMBOL(<ls_quali>).

    APPEND INITIAL LINE TO lt_t_dispo_quali ASSIGNING FIELD-SYMBOL(<ls_t_dispo_quali>).
    <ls_t_dispo_quali>-id_quali = <ls_quali>-zid_quali.
    <ls_t_dispo_quali>-aufnr = <ls_quali>-aufnr.
    <ls_t_dispo_quali>-datum = ''.

    <ls_t_dispo_quali>-zquali = zcl_ia_2di_qualis=>get_quali_ktext( iv_objid = CONV objid( <ls_quali>-zobjid )
                                                                    iv_objty = CONV objty( <ls_quali>-zobjty ) ).

    <ls_t_dispo_quali>-zquali_txt = zcl_ia_2di_qualis=>get_quali_txt( iv_objid = CONV objid( <ls_quali>-zobjid )
                                                                      iv_objty = CONV objty( <ls_quali>-zobjty ) ).

    <ls_t_dispo_quali>-zsc = ''.
    <ls_t_dispo_quali>-zal = ''.

    cl_wdr_utilities=>construct_mime_url( EXPORTING i_component_name = 'ZIA_WDC_2DISPOSITION'
                                                    i_mime_source    = '~Icon/Reject'
                                          IMPORTING e_absolute_path  = DATA(lv_path) ).
    <ls_t_dispo_quali>-zutritt = ''.

    <ls_t_dispo_quali>-zueuser = ''.
    <ls_t_dispo_quali>-add_extern = ''.
    <ls_t_dispo_quali>-zuname = ''.
    <ls_t_dispo_quali>-vorname = ''.
    <ls_t_dispo_quali>-nachname = ''.
    <ls_t_dispo_quali>-firma = ''.
    ##LITERAL <ls_t_dispo_quali>-id_main = ''.
    <ls_t_dispo_quali>-telefonnummer = ''.
    <ls_t_dispo_quali>-spras = ''.
    <ls_t_dispo_quali>-read_only = ''.
    <ls_t_dispo_quali>-enabled = ls_t_auftraege-enabled.
    <ls_t_dispo_quali>-is_selected = ''.
    <ls_t_dispo_quali>-tooltip = ''.
    <ls_t_dispo_quali>-img_source_status = ''.
    <ls_t_dispo_quali>-img_source_zutritt = lv_path.

  ENDLOOP.

  SORT lt_t_dispo_quali BY id_quali ASCENDING.

  node->bind_table( new_items            = lt_t_dispo_quali
                    set_initial_elements = abap_true ).


ENDMETHOD.

METHOD supply_legend_cbt .
  DATA: lt_legend_cbt TYPE wd_this->elements_legend_cbt.

  APPEND INITIAL LINE TO lt_legend_cbt ASSIGNING FIELD-SYMBOL(<ls_legend_cbt>).

  <ls_legend_cbt>-category = cl_wd_date_nav_marking=>e_day_semantics-criticalvalue_medium.
  <ls_legend_cbt>-tooltip = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/AUFTRAG_VORHANDEN' ).

  node->bind_table( new_items            = lt_legend_cbt
                    set_initial_elements = abap_true ).
ENDMETHOD.

METHOD supply_legend_gbt .
  DATA: lt_legend_gbt TYPE wd_this->elements_legend_gbt.

  APPEND INITIAL LINE TO lt_legend_gbt ASSIGNING FIELD-SYMBOL(<ls_legend_gbt>).

  <ls_legend_gbt>-category = cl_wd_date_nav_marking=>e_day_semantics-criticalvalue_medium.
  <ls_legend_gbt>-tooltip = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/AUFTRAG_VORHANDEN' ).

  node->bind_table( new_items            = lt_legend_gbt
                    set_initial_elements = abap_true ).

ENDMETHOD.

METHOD supply_log_po_data .
  " data declaration
  DATA: ls_date_nav       TYPE wd_this->element_date_navigator,
        ls_date_navigator TYPE wd_this->element_date_navigator_gbt.

  DATA: lt_log_po_data TYPE wd_this->elements_t_log_po_data.
  ##NEEDED DATA: ls_log_po_data LIKE LINE OF lt_log_po_data,
  ##NEEDED       lv_success     TYPE boolean.


  wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_element( )->get_static_attributes( IMPORTING static_attributes = ls_date_nav ).
  wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_child_node( name = ls_date_nav-last_klicked_calender )->get_element( )->get_static_attributes( IMPORTING static_attributes = ls_date_navigator ).

  DATA(lt_po_data) = wd_assist->get_log_po_data( iv_date = ls_date_navigator-firstselecteddate iv_peri = ls_date_nav-perimeter ).

* bind all the elements
  node->bind_table(
    new_items            =  lt_po_data
    set_initial_elements = abap_true ).
ENDMETHOD.

METHOD supply_markings_cbt .

  DATA: ls_date_navigator TYPE wd_this->element_date_navigator_cbt,
        lt_markings_cbt   TYPE wd_this->elements_markings_cbt,
        ls_markings_cbt   TYPE wd_this->element_markings_cbt.

  parent_element->get_static_attributes( IMPORTING static_attributes = ls_date_navigator ).

  zcl_ia_2utilities=>get_date_interval( EXPORTING iv_startdatum = ls_date_navigator-startswith
                                        IMPORTING ev_lastselecteddate = DATA(lv_end_datum) ).
  DATA(lv_date) = ls_date_navigator-startswith.

  WHILE lv_date <= lv_end_datum.
    "Setze Datum
    ls_markings_cbt-date = lv_date.

*    SELECT COUNT( DISTINCT aufnr ) FROM zia_2di_orders
*      INTO @DATA(lv_counter)
*      WHERE gstrp <= @lv_date
*      AND   gltrp >= @lv_date
*      AND   zzperi = 'CBT'.
    DATA(lv_counter) = wd_assist->get_cbt_order_count( iv_date = lv_date ).

    IF lv_counter > 0.
      ls_markings_cbt-category = cl_wd_date_nav_marking=>e_day_semantics-criticalvalue_medium.
    ELSE.
      ls_markings_cbt-category = cl_wd_date_nav_marking=>e_day_semantics-color_white.
    ENDIF.

    APPEND ls_markings_cbt TO lt_markings_cbt. CLEAR ls_markings_cbt.
    lv_date = lv_date + 1.
  ENDWHILE.

  node->bind_table( new_items            = lt_markings_cbt
                    set_initial_elements = abap_true ).
ENDMETHOD.

METHOD supply_markings_gbt .
  DATA: ls_date_navigator TYPE wd_this->element_date_navigator_gbt,
        lt_markings_gbt   TYPE wd_this->elements_markings_gbt,
        ls_markings_gbt   TYPE wd_this->element_markings_gbt.

  parent_element->get_static_attributes( IMPORTING static_attributes = ls_date_navigator ).

  zcl_ia_2utilities=>get_date_interval( EXPORTING iv_startdatum = ls_date_navigator-startswith
                                        IMPORTING ev_lastselecteddate = DATA(lv_end_datum) ).
  DATA(lv_date) = ls_date_navigator-startswith.

  WHILE lv_date <= lv_end_datum.
    " Setze Datum
    ls_markings_gbt-date = lv_date.

*    SELECT COUNT( DISTINCT aufnr ) FROM ZIA_2DI_ORDERS
*      INTO @DATA(lv_counter)
*      WHERE gstrp <= @lv_date
*      AND   gltrp >= @lv_date
*      AND   zzperi = 'GBT'.

    DATA(lv_counter) = wd_assist->get_gbt_order_count( iv_date = lv_date ).

    IF lv_counter > 0.
      ls_markings_gbt-category = cl_wd_date_nav_marking=>e_day_semantics-criticalvalue_medium.
    ELSE.
      ls_markings_gbt-category = cl_wd_date_nav_marking=>e_day_semantics-color_white.
    ENDIF.

    APPEND ls_markings_gbt TO lt_markings_gbt. CLEAR ls_markings_gbt.
    lv_date = lv_date + 1.
  ENDWHILE.

  node->bind_table( new_items            = lt_markings_gbt
                    set_initial_elements = abap_true ).
ENDMETHOD.

METHOD supply_mp_arbst .
  " DECLARATION OF TABLES AND STRUCTURES
  DATA: lt_mp_arbst       TYPE wd_this->elements_t_mp_arbst,
        ls_date_nav       TYPE wd_this->element_date_navigator,
        ls_date_navigator TYPE wd_this->element_date_navigator_gbt.
  " ACCESS THE CHILD CONTEXT NODE FROM THE ROOT NODE WD_CONTEXT
  wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_element( )->get_static_attributes( IMPORTING static_attributes = ls_date_nav ).
  wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_child_node( name = ls_date_nav-last_klicked_calender )->get_element( )->get_static_attributes( IMPORTING static_attributes = ls_date_navigator ).

  "*******************
  "* SPECIAL WORKSTATION - ALL ORDERS THAT CANNOT BE ASSIGNED TO A WORKSTATION (CUSTOMIZING)
*  "***************
  APPEND INITIAL LINE TO lt_mp_arbst ASSIGNING FIELD-SYMBOL(<ls_mp_arbst>).
  <ls_mp_arbst>-arbst_stext = ''.
  <ls_mp_arbst>-design = 01.
  <ls_mp_arbst>-image_source = '~Icon/InactiveLed'.
  <ls_mp_arbst>-image_source_spez_as = '~Icon/StructureView'.
  <ls_mp_arbst>-tooltip = cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/NO_AS' ).

  " GET WORKPLACE AND WORK ORDER
  DATA(lt_spez_as_auftraege) = wd_assist->get_spez_as_auftraege( iv_first_date = ls_date_navigator-firstselecteddate
                                                                 iv_peri = ls_date_nav-perimeter  ).

  " GETTING THE RECORDS WHERE COUNTER IS EMPTY
  READ TABLE lt_spez_as_auftraege WITH KEY counter = 0 TRANSPORTING NO FIELDS.
  " GETTING IMAGESOURCE
  <ls_mp_arbst>-image_source = zcl_ia_2dispo_usr=>get_dispo_status_as_icon( EXPORTING iv_datum    = ls_date_navigator-firstselecteddate
                                                                                      iv_arbst    = ''
                                                                                      iv_perimter = CONV zia_2_perimeters( ls_date_nav-perimeter ) ).
  "ALL JOBS
  DATA(lt_arbst) = wd_assist->get_workplaces( iv_peri = ls_date_nav-perimeter iv_datum = ls_date_navigator-firstselecteddate ).
  APPEND LINES OF lt_arbst TO lt_mp_arbst.
  " BIND THE INTERNAL TABLE LT_MP_ARBST TO THE CONTEXT NODE
  node->bind_table( new_items            = lt_mp_arbst
                    set_initial_elements = abap_true ).
ENDMETHOD.

method SUPPLY_S_UI_VISABILITY .
    DATA: ls_s_ui_visability TYPE wd_this->element_s_ui_visability.


  ls_s_ui_visability-btn_change = abap_true.                               "TEST"
  ls_s_ui_visability-btn_anma = abap_true.
ls_s_ui_visability-btn_send_to_po = abap_true.                                "TEST"

  node->bind_structure( new_item             = ls_s_ui_visability
                        set_initial_elements = abap_true ).

endmethod.

METHOD suppply_s_ui_labels .

  DATA: ls_s_ui_labels    TYPE wd_this->element_s_ui_labels,
        ls_date_nav       TYPE wd_this->element_date_navigator,
        ls_date_navigator TYPE wd_this->element_date_navigator_gbt,
        ls_mp_arbst       TYPE wd_this->element_t_mp_arbst.

  ##NEEDED  DATA:   lt_auftraege     TYPE wd_this->elements_t_auftraege.

  wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_element( )->get_static_attributes( IMPORTING static_attributes = ls_date_nav ).
  wd_context->get_child_node( name = wd_this->wdctx_date_navigator )->get_child_node( name = ls_date_nav-last_klicked_calender )->get_element( )->get_static_attributes( IMPORTING static_attributes = ls_date_navigator ).
  wd_context->get_child_node( name = wd_this->wdctx_t_mp_arbst  )->get_lead_selection( )->get_static_attributes( IMPORTING static_attributes = ls_mp_arbst ).
  wd_context->get_child_node( name = wd_this->wdctx_t_auftraege )->get_static_attributes_table( IMPORTING table = lt_auftraege ).

  ls_mp_arbst-arbst_stext = COND #( WHEN ls_mp_arbst-arbst_stext IS INITIAL THEN 'SpezAS' ELSE ls_mp_arbst-arbst_stext ).

  ls_s_ui_labels-as_header_label = |{ cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/AS_TI_V' ) } { ls_mp_arbst-tooltip } -|.
  ls_s_ui_labels-as_header_label = |{ ls_s_ui_labels-as_header_label } { ls_date_navigator-firstselecteddate+6(2) }.{ ls_date_navigator-firstselecteddate+4(2) }.{ ls_date_navigator-firstselecteddate(4) } |.

  DATA(lv_edit_mode) = COND string( WHEN ls_mp_arbst-edit_mode EQ abap_true
                                    THEN cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/CHANGE' )
                                    ELSE cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/DISPLAY' ) ).

  ls_s_ui_labels-as_header_label = |{ ls_s_ui_labels-as_header_label }- { lv_edit_mode }|.
  IF wd_assist->gv_tunnel IS NOT INITIAL.
    ls_s_ui_labels-perimeter = |{ cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/OV_WORKAREAS' ) } - { wd_assist->gv_tunnel }|.
  ELSE.
    ls_s_ui_labels-perimeter = |{ cl_wd_utilities=>get_otr_text_by_alias( alias = 'ZIA_2GBT_PG1/OV_WORKAREAS' ) }|.
  ENDIF.

  node->bind_structure( new_item             = ls_s_ui_labels
                        set_initial_elements = abap_true ).
ENDMETHOD.

endclass.
 