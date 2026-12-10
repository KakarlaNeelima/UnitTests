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
  wd_this->render_alv_planungslog( ).
ENDMETHOD.

method WDDOMODIFYVIEW . "#EC NEEDED
endmethod.

method WDDOONCONTEXTMENU . "#EC NEEDED
endmethod.

METHOD render_alv_planungslog .


  DATA: lo_model TYPE REF TO cl_salv_wd_config_table,
        lo_col   TYPE REF TO cl_salv_wd_column.
  DATA: li_ref_cmp_usage           TYPE REF TO if_wd_component_usage,
        li_ref_interfacecontroller TYPE REF TO iwci_salv_wd_table.

* get reference to the componenet usage of the alv
  li_ref_cmp_usage =   wd_this->wd_cpuse_alv_planungslog( ).
  IF li_ref_cmp_usage->has_active_component( ) IS INITIAL.
    li_ref_cmp_usage->create_component( ).
  ENDIF.

* get reference to the interface controller of the ALV
  li_ref_interfacecontroller =   wd_this->wd_cpifc_alv_planungslog( ).
  lo_model = li_ref_interfacecontroller->get_model( ).

**************************************************************************************
* Rename col titles
**************************************************************************************
  lo_col = lo_model->if_salv_wd_column_settings~get_column( 'MSGTY_IMG' ).
  lo_col->r_header->set_ddic_binding_field( if_salv_wd_c_column_settings=>ddic_bind_none ).
  lo_col->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( 'SOTR_VOCABULARY_BASIC/TYPE' ) ).

  lo_col = lo_model->if_salv_wd_column_settings~get_column( 'MSGTXT' ).
  lo_col->r_header->set_ddic_binding_field( if_salv_wd_c_column_settings=>ddic_bind_none ).
  lo_col->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( 'ZIO_3/MELDUNG' ) ).

  lo_col = lo_model->if_salv_wd_column_settings~get_column( 'MSGV1' ).
  lo_col->r_header->set_ddic_binding_field( if_salv_wd_c_column_settings=>ddic_bind_none ).
  lo_col->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( 'ZIO_3/SCHICHT' ) ).

  lo_col = lo_model->if_salv_wd_column_settings~get_column( 'MSGV2' ).
  lo_col->r_header->set_ddic_binding_field( if_salv_wd_c_column_settings=>ddic_bind_none ).
  lo_col->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( 'ZIO_3/ARBEITSSTELLE' ) ).

  lo_col = lo_model->if_salv_wd_column_settings~get_column( 'MSGV3' ).
  lo_col->r_header->set_ddic_binding_field( if_salv_wd_c_column_settings=>ddic_bind_none ).
  lo_col->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( 'ZIO_3/AUFTRAG' ) ).

  lo_col = lo_model->if_salv_wd_column_settings~get_column( 'MSGV4' ).
  lo_col->r_header->set_ddic_binding_field( if_salv_wd_c_column_settings=>ddic_bind_none ).
  lo_col->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( 'ZIO_3/DAUER' ) ).

  lo_col = lo_model->if_salv_wd_column_settings~get_column( 'MSGID' ).
  lo_col->r_header->set_ddic_binding_field( if_salv_wd_c_column_settings=>ddic_bind_none ).
  lo_col->r_header->set_text( cl_wd_utilities=>get_otr_text_by_alias( 'ZIO_3/REGEL' ) ).

**************************************************************************************
* Hide columns
**************************************************************************************
  wd_assist->salv_format_column( EXPORTING  iv_name = 'MANDT'   iv_hide = 'X'   io_alvmodel = lo_model ).
  wd_assist->salv_format_column( EXPORTING  iv_name = 'MSGID'   iv_hide = 'X'   io_alvmodel = lo_model ).
  wd_assist->salv_format_column( EXPORTING  iv_name = 'MSGTY'   iv_hide = 'X'   io_alvmodel = lo_model ).
  wd_assist->salv_format_column( EXPORTING  iv_name = 'LOG_ID'   iv_hide = 'X'   io_alvmodel = lo_model ).

**************************************************************************************
* Set column positions
**************************************************************************************
  lo_model->if_salv_wd_column_settings~get_column( 'MSGTY_IMG' )->set_position( value = 1 ).
  lo_model->if_salv_wd_column_settings~get_column( 'MSGTXT' )->set_position( value = 2 ).
  lo_model->if_salv_wd_column_settings~get_column( 'MSGTXT' )->set_position( value = 3 ).

**************************************************************************************
* FORMAT COLUMNS
**************************************************************************************
  DATA: lo_image TYPE REF TO cl_salv_wd_uie_image.
*        lo_link  TYPE REF TO cl_salv_wd_uie_link_to_action.

  " Add Status Image
  lo_col = lo_model->if_salv_wd_column_settings~get_column( 'MSGTY_IMG' ).
  lo_image = NEW #( ).
  lo_image->set_source_fieldname( 'MSGTY_IMG' ).
  lo_col->set_cell_editor( lo_image  ).



ENDMETHOD.

endclass.
 