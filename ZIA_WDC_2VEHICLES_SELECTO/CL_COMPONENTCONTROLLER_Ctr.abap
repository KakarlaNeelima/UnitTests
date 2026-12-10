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

METHOD invalidate_context .
  wd_context->get_child_node( name = wd_this->wdctx_fahrzeug_type )->invalidate( ).
  wd_context->get_child_node( name = wd_this->wdctx_fahrzeug_type_count )->invalidate( ).
ENDMETHOD.

* +-------------------------------------------------------------------+
* |  supply methods                                                   |
* +-------------------------------------------------------------------+

METHOD supply_fahrzeug_count .
  DATA li_context_node TYPE REF TO if_wd_context_node.

  DATA(lt_fahrzeug_type) = VALUE wd_this->elements_fahrzeug_type( ).

  li_context_node = wd_context->get_child_node( name = wd_this->wdctx_fahrzeug_type ).
  li_context_node->get_static_attributes_table( IMPORTING table = lt_fahrzeug_type ).

  DATA(lt_fahrzeug_type_count) = CORRESPONDING wd_this->elements_fahrzeug_type_count( lt_fahrzeug_type ).

  li_context_node = wd_context->get_child_node( name = wd_this->wdctx_fahrzeug_type_count ).
  li_context_node->bind_table( new_items = lt_fahrzeug_type_count ).
ENDMETHOD.

METHOD supply_fahrzeug_type .
  DATA(lt_fahrzeug_type) = VALUE wd_this->elements_fahrzeug_type( ).
*
*  SELECT zid_fztyp,
*         zfzztyp_mime_pfad
*    FROM zia_2veh_typ
*    INTO CORRESPONDING FIELDS OF TABLE @lt_fahrzeug_type
*    WHERE zbasisfzg_os   = @abap_false
*      AND zbasisfzg_pneu = @abap_false.
  DATA(lo_assist) = NEW zcl_ia_2lofpm_clh_wd_assist( ).
  lt_fahrzeug_type = lo_assist->get_vehicle_type_data( ).

  LOOP AT lt_fahrzeug_type REFERENCE INTO DATA(ld_fahrzeug_type).

*    SELECT SINGLE zfztyp_txt INTO @ld_fahrzeug_type->zfztyp_txt FROM zia_2veh_typ_t
*      WHERE zid_fztyp = @ld_fahrzeug_type->zid_fztyp
*        AND spras     = @sy-langu.
    ld_fahrzeug_type->zfztyp_txt = lo_assist->get_vehicle_type_text( iv_zid_fztyp = ld_fahrzeug_type->zid_fztyp ).
*    IF ld_fahrzeug_type->zfztyp_txt IS INITIAL.
*      SELECT SINGLE zfztyp_txt INTO @ld_fahrzeug_type->zfztyp_txt FROM zia_2veh_typ_t
*        WHERE zid_fztyp = @ld_fahrzeug_type->zid_fztyp
*          AND spras     = 'D'.
*    ENDIF.

    CONCATENATE zcl_ia_2utilities=>mc_mime_pfad_images  "#EC CI_NOORDER
                ld_fahrzeug_type->zfzztyp_mime_pfad
                zcl_ia_2utilities=>mc_mime_pfad_png
           INTO ld_fahrzeug_type->zfzztyp_mime_pfad.

  ENDLOOP.

  SORT lt_fahrzeug_type BY zfztyp_txt.

  node->bind_table( lt_fahrzeug_type ).
ENDMETHOD.

endclass.
 