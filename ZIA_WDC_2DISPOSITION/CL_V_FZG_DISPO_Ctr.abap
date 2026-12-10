class CL_V_FZG_DISPO_Ctr implementation.
 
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

METHOD wddobeforeaction .
  IF wd_this->gi_salv_dispo_frzg IS BOUND.
    wd_this->gi_salv_dispo_frzg->data_check( ).
  ENDIF.
ENDMETHOD.

method WDDOEXIT . "#EC NEEDED
endmethod.

METHOD wddoinit .

  wd_this->gi_cc_dispo_frzg = wd_this->get_cc_dispo_frzg_ctr( ).
  wd_this->gi_cc_dispo_frzg->render_frzg_alv( ).

  wd_this->gi_salv_dispo_frzg = wd_this->wd_cpifc_alv_fahrzeugdaten( ).
ENDMETHOD.

method WDDOMODIFYVIEW . "#EC NEEDED
endmethod.

method WDDOONCONTEXTMENU . "#EC NEEDED
endmethod.

* +-------------------------------------------------------------------+
* |  event handlers                                                   |
* +-------------------------------------------------------------------+

method HANDLEFROM_V_MAIN . "#EC NEEDED
endmethod.

endclass.
 