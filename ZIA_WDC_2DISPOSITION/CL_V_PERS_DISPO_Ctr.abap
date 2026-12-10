class CL_V_PERS_DISPO_Ctr implementation.
 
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

METHOD wddoafteraction .
   "Create Schicht Radio Buttons
 ENDMETHOD.

METHOD wddobeforeaction .

  IF wd_this->mo_salv_dispo_pers IS BOUND.
    wd_this->mo_salv_dispo_pers->data_check( ).
  ENDIF.
ENDMETHOD.

method WDDOEXIT . "#EC NEEDED
endmethod.

METHOD wddoinit .


  wd_this->gi_cc_dispo_pers = wd_this->get_cc_dispo_pers_ctr( ).
  wd_this->gi_cc_dispo_pers->render_pers_alv( ).

  wd_this->mo_salv_dispo_pers = wd_this->wd_cpifc_alv_personaldaten( ).
ENDMETHOD.

METHOD wddomodifyview . "#EC NEEDED

ENDMETHOD.

method WDDOONCONTEXTMENU . "#EC NEEDED
endmethod.

* +-------------------------------------------------------------------+
* |  event handlers                                                   |
* +-------------------------------------------------------------------+

method HANDLEFROM_V_MAIN . "#EC NEEDED
endmethod.

endclass.
 