class CL_V_PARAMETER_GBT_Ctr implementation.
 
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

method WDDOINIT . "#EC NEEDED
endmethod.

method WDDOMODIFYVIEW . "#EC NEEDED
endmethod.

method WDDOONCONTEXTMENU . "#EC NEEDED
endmethod.

METHOD check_flags_intern .
  DATA ls_comment1_gbt             TYPE wd_this->element_comments_gbt.
  DATA ls_comment2_gbt             TYPE wd_this->element_comments_gbt.
  DATA ls_comment1                 TYPE zia_2_db_comments_wd_s.
  DATA ls_comment2                 TYPE zia_2_db_comments_wd_s.
  DATA lv_flag                     TYPE string.
  DATA ls_interface_to_param                  TYPE wd_this->element_interface_to_param.

  wd_context->get_child_node( name = wd_this->wdctx_interface_to_param )->get_static_attributes( IMPORTING static_attributes = ls_interface_to_param ).
*****  IF ls_schicht-schicht_id = '0000'.
*****    " Standardparameter
*****  ELSE.
*  SELECT SINGLE zzperi FROM zio_5_schichten INTO @DATA(lv_zzperi) WHERE zschicht = @ls_schicht-schicht_id.
  CASE ls_interface_to_param-zzperi.
    WHEN 'GBT'.
      io_curr_el->get_static_attributes( IMPORTING static_attributes = ls_comment1_gbt ).
      ls_comment1 = ls_comment1_gbt.
  ENDCASE.
  lv_flag = |{ 'F_' }{ iv_side_id }|.

  io_curr_el->get_static_attributes( IMPORTING static_attributes = ls_comment1 ).
  ASSIGN COMPONENT lv_flag OF STRUCTURE ls_comment1 TO FIELD-SYMBOL(<lv_flag1>).
  IF <lv_flag1> = abap_false.
    RETURN.
  ENDIF.

  DATA(lt_elements) = io_nd_comments->get_elements( ).
  LOOP AT lt_elements INTO DATA(li_elem).
    IF li_elem = io_curr_el.
      CONTINUE.
    ENDIF.

*    lo_elem->get_static_attributes( IMPORTING static_attributes = ls_comment2 ).
    CASE ls_interface_to_param-zzperi.
      WHEN 'GBT'.
        li_elem->get_static_attributes( IMPORTING static_attributes = ls_comment2_gbt ).
        ls_comment2 = ls_comment2_gbt.
*          when 'CBT'.
*     lo_elem->get_static_attributes( IMPORTING static_attributes = ls_comment2_cbt ).
*      ls_comment2 = ls_comment2_cBT.
    ENDCASE.
    ASSIGN COMPONENT lv_flag OF STRUCTURE ls_comment2 TO FIELD-SYMBOL(<lv_flag2>).
    IF <lv_flag1> = <lv_flag2>.
      IF ls_comment1-f_mont = ls_comment2-f_mont AND ls_comment2-f_mont = abap_true.
        rv_dupl_field = 'MNT'.
        RETURN.
      ELSEIF ls_comment1-f_zvl = ls_comment2-f_zvl AND ls_comment2-f_zvl = abap_true.
        rv_dupl_field = 'ZVL'.
      ELSEIF ls_comment1-f_ako = ls_comment2-f_ako AND ls_comment2-f_ako = abap_true.
        rv_dupl_field = 'AKO'.
      ELSEIF ls_comment1-f_al = ls_comment2-f_al AND ls_comment2-f_al = abap_true.
        rv_dupl_field = 'AL'.
      ELSEIF ls_comment1-f_cpm = ls_comment2-f_cpm AND ls_comment2-f_cpm = abap_true.
        rv_dupl_field = 'CPM'.
      ELSEIF ls_comment1-f_sc = ls_comment2-f_sc AND ls_comment2-f_sc = abap_true.
        rv_dupl_field = 'SC'.
      ELSEIF ls_comment1-f_tl = ls_comment2-f_tl AND ls_comment2-f_tl = abap_true.
        rv_dupl_field = 'TL'.
      ELSEIF ls_comment1-f_omc = ls_comment2-f_omc AND ls_comment2-f_omc = abap_true.
        rv_dupl_field = 'OMC'.
      ELSEIF ls_comment1-f_tff_eiz = ls_comment2-f_tff_eiz AND ls_comment2-f_tff_eiz = abap_true.
        rv_dupl_field = 'TFF EIZ'.
      ELSEIF ls_comment1-f_tff_gbt = ls_comment2-f_tff_gbt AND ls_comment2-f_tff_gbt = abap_true.
        rv_dupl_field = 'TFF_GBT'.
      ENDIF.

      IF rv_dupl_field IS NOT INITIAL.
        RETURN.
      ENDIF.
    ENDIF.
  ENDLOOP.

ENDMETHOD.

METHOD set_sptt_gbt .
  DATA li_nd_params       TYPE REF TO if_wd_context_node.
  DATA li_el_params       TYPE REF TO if_wd_context_element.
  DATA ls_parameter          TYPE wd_this->element_params_gbt.
  DATA lo_uti             TYPE REF TO zcl_ia_2utilities2.
  DATA lv_vorname         TYPE pad_name.
  DATA lv_nachname        TYPE pad_nachn.


*----------------------------------------------------------------------------------------
* Kontext auslesen
*----------------------------------------------------------------------------------------
  li_nd_params = wd_context->get_child_node( name = wd_this->wdctx_params_gbt ).
  li_el_params = li_nd_params->get_element( ).
  li_el_params->get_static_attributes(
    IMPORTING
      static_attributes = ls_parameter ).


*----------------------------------------------------------------------------------------
* Name ermitteln / prüfen
*----------------------------------------------------------------------------------------
  lo_uti = NEW #( ).

  TRY .

      lo_uti->get_user_details(
        EXPORTING
          iv_uname      = ls_parameter-sptt
        IMPORTING
          ev_vorname    = lv_vorname
          ev_nachname   = lv_nachname
      ).


      IF lv_vorname IS INITIAL AND lv_nachname IS INITIAL.
        wd_comp_controller->mo_message_manager->reset( ).
        wd_comp_controller->mo_message_manager->add_message( EXPORTING iv_msgid = 'ZIA_2_MMT' iv_msgno = '142'    iv_msgty = 'E' ).
        wd_comp_controller->mo_message_manager->display_messages( ).
        CLEAR ls_parameter-sptt_name.

      ELSE.

        CONCATENATE lv_vorname lv_nachname INTO ls_parameter-sptt_name SEPARATED BY space.


      ENDIF.

*----------------------------------------------------------------------------------------
* Kontext setzen
*----------------------------------------------------------------------------------------
      li_el_params->set_static_attributes( static_attributes = ls_parameter ).

*----------------------------------------------------------------------------------------
* Fehlerhandling
*----------------------------------------------------------------------------------------
    CATCH zcx_ia_2failure.    "

      wd_comp_controller->mo_message_manager->reset( ).
      wd_comp_controller->mo_message_manager->add_message( EXPORTING iv_msgid = 'ZIA_2_MMT' iv_msgno = '142'    iv_msgty = 'E' ).
      wd_comp_controller->mo_message_manager->display_messages( ).

  ENDTRY.
ENDMETHOD.

* +-------------------------------------------------------------------+
* |  event handlers                                                   |
* +-------------------------------------------------------------------+

method HANDLEINBOUND_GBT . "#EC NEEDED
endmethod.

METHOD onactioncancel_popup .
  DATA(lo_schichtparameter) = NEW zcl_ia_2parameter( iv_perimeter = 'GBT' ).
  lo_schichtparameter->unlock(  ).

  wd_this->wd_get_api( )->get_embedding_window( )->close( ).
ENDMETHOD.

method ONACTIONCANCEL_RESET . "#EC NEEDED
endmethod.

METHOD onactioncheck_side .

  DATA li_nd_comments         TYPE REF TO if_wd_context_node.
  DATA lv_dupl_field          TYPE string.
  DATA lv_side_id             TYPE string.
  DATA li_api_controller      TYPE REF TO if_wd_controller.
  DATA li_message_manager     TYPE REF TO if_wd_message_manager.

  li_nd_comments = wd_context->path_get_node( path = `PARAMS_GBT.TAB_DREHBUCH_GBT.COMMENTS_GBT` ).

  lv_side_id = 'EIZ_ER'.
  lv_dupl_field = wd_this->check_flags_intern( EXPORTING io_curr_el     = context_element
                                                         io_nd_comments = li_nd_comments
                                                         iv_side_id     = lv_side_id ).

  IF lv_dupl_field IS INITIAL.
    lv_side_id = 'EIZ_BIA'.
    lv_dupl_field = wd_this->check_flags_intern( EXPORTING io_curr_el     = context_element
                                                           io_nd_comments = li_nd_comments
                                                           iv_side_id     = lv_side_id ).
  ENDIF.

  IF lv_dupl_field IS NOT INITIAL.

*   duplicate wurde gefunden

*   get message manager
    li_api_controller ?= wd_this->wd_get_api( ).
    li_message_manager = li_api_controller->get_message_manager( ).

    MESSAGE e179(zia_2_mmt) WITH lv_dupl_field lv_side_id INTO DATA(lv_msg).
* Kommentar für &1 und &2 ist schon vorhanden


*     report message
    li_message_manager->report_element_error_message(
        message_text              = lv_msg
        element                   = context_element ).

  ENDIF.

  context_element->set_attribute( EXPORTING name = 'DIRTY'
                                            value = abap_true ).
ENDMETHOD.

METHOD onactiondel_comment .

  DATA li_node TYPE REF TO if_wd_context_node.

  li_node = wd_context->path_get_node( path = `PARAMS_GBT.TAB_DREHBUCH_GBT.COMMENTS_GBT` ).
  DATA(li_elem) = li_node->get_lead_selection( ).
  li_node->remove_element( li_elem ).
ENDMETHOD.

METHOD onactionins_comment .

  DATA li_node    TYPE REF TO if_wd_context_node.

  li_node = wd_context->path_get_node( path = `PARAMS_GBT.TAB_DREHBUCH_GBT.COMMENTS_GBT` ).
  DATA(li_elem) = li_node->create_element(  ).
  CALL METHOD li_node->bind_element
    EXPORTING
      new_item             = li_elem
      set_initial_elements = ABAP_false
*     index                =
*    RECEIVING
*     element              =
    .

ENDMETHOD.

METHOD onactionlueftung .

  DATA: ls_lueftung_gbt TYPE wd_this->element_lueftung_gbt,
        ls_params_gbt   TYPE wd_this->element_params_gbt.


  wd_context->get_child_node( name = wd_this->wdctx_params_gbt )->get_element( )->get_static_attributes(
    IMPORTING
      static_attributes = ls_params_gbt
  ).

  wd_context->get_child_node( name = wd_this->wdctx_params_gbt )->get_child_node( name = wd_this->wdctx_lueftung_gbt )->get_element( )->get_static_attributes(
  IMPORTING
       static_attributes = ls_lueftung_gbt
   ).


*  SELECT SINGLE lueftung_bschr FROM zia_2ventilation INTO @ls_lueftung_gbt-lueftung_bschr
*         WHERE lueftung_code = @ls_params_gbt-lueftung_code
*           AND zzperi = 'GBT'
*           AND spras = @syst-langu .

  DATA(ls_data)  = wd_assist->get_ventilation_gbt( iv_lueftung_code = ls_params_gbt-lueftung_code ).
  ls_lueftung_gbt-lueftung_bschr = ls_data-lueftung_bschr.

  wd_context->get_child_node( name = wd_this->wdctx_params_gbt )->get_child_node( name = wd_this->wdctx_lueftung_gbt )->get_element( )->set_static_attributes(
         static_attributes = ls_lueftung_gbt
   ).
ENDMETHOD.

METHOD onactionlueftung_ts .
  DATA: ls_lueftung_gbt TYPE wd_this->element_lueftung_gbt,
        ls_params_gbt   TYPE wd_this->element_params_gbt.


  wd_context->get_child_node( name = wd_this->wdctx_params_gbt )->get_element( )->get_static_attributes(
    IMPORTING
      static_attributes = ls_params_gbt
  ).

  wd_context->get_child_node( name = wd_this->wdctx_params_gbt )->get_child_node( name = wd_this->wdctx_lueftung_gbt )->get_element( )->get_static_attributes(
  IMPORTING
       static_attributes = ls_lueftung_gbt
   ).


*  SELECT SINGLE lueftung_bschr FROM zia_2ventilation INTO @ls_lueftung_gbt-lueftung_bschr
*         WHERE lueftung_code = @ls_params_gbt-lueftung_code
*           AND zzperi = 'GBT'
*           AND spras = @syst-langu .

  DATA(ls_data) = wd_assist->get_ventilation_gbt( iv_lueftung_code = ls_params_gbt-lueftung_code_ts ).
  ls_lueftung_gbt-lueftung_bschr_ts = ls_data-lueftung_bschr.

  wd_context->get_child_node( name = wd_this->wdctx_params_gbt )->get_child_node( name = wd_this->wdctx_lueftung_gbt )->get_element( )->set_static_attributes(
         static_attributes = ls_lueftung_gbt
   ).
ENDMETHOD.

method ONACTIONSET_LCODE . "#EC NEEDED
endmethod.

METHOD onactionset_sptt .
  wd_this->set_sptt_gbt( ).
ENDMETHOD.

* +-------------------------------------------------------------------+
* |  supply methods                                                   |
* +-------------------------------------------------------------------+

method SUPPLY_TAB_F_PARAMS_GBT . "#EC NEEDED
endmethod.

method SUPPLY_TAB_Q_PARAMS_GBT . "#EC NEEDED
endmethod.

endclass.
 