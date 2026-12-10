class ZCL_IA_2PI_ASSIST definition
  public
  inheriting from CL_WD_COMPONENT_ASSISTANCE
  create public .

public section.

  data GV_PERCENT type I .
  data GV_MESSAGE type STRINGVAL .
  data GV_STATUS type STRINGVAL .

  methods GET_PROGRESS_MSG
    returning
      value(RV_MESSAGE) type STRINGVAL .
  methods SET_PROGRESS_MSG
    importing
      !IV_MESSAGE type STRINGVAL .
  methods SET_PERCENT_COMP
    importing
      !IV_PERCENT type I .
  methods GET_PERCENT_COMP
    returning
      value(RV_PERCENT) type I .
  methods SET_STATUS_COMP
    importing
      !IV_STATUS type STRINGVAL .
  methods GET_STATUS_COMP
    returning
      value(RV_STATUS) type STRINGVAL .
protected section.
private section.
ENDCLASS.



CLASS ZCL_IA_2PI_ASSIST IMPLEMENTATION.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_IA_2PI_ASSIST->GET_PERCENT_COMP
* +-------------------------------------------------------------------------------------------------+
* | [<-()] RV_PERCENT                     TYPE        I
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_percent_comp.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description : GET_PERCENT_COMP
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       20.05.2025     tcs / Pratima Sahu
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*
*----------------------------------------------------------------------*
    rv_percent = gv_percent.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_IA_2PI_ASSIST->GET_PROGRESS_MSG
* +-------------------------------------------------------------------------------------------------+
* | [<-()] RV_MESSAGE                     TYPE        STRINGVAL
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_progress_msg.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description : GET_PROGRESS_MSG
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       20.05.2025     tcs / Pratima Sahu
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*
*----------------------------------------------------------------------*
    rv_message = gv_message.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_IA_2PI_ASSIST->GET_STATUS_COMP
* +-------------------------------------------------------------------------------------------------+
* | [<-()] RV_STATUS                      TYPE        STRINGVAL
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD get_status_comp.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description : GET_STATUS_COMP
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       20.05.2025     tcs / Pratima Sahu
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*
*----------------------------------------------------------------------*
    rv_status = gv_status.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_IA_2PI_ASSIST->SET_PERCENT_COMP
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_PERCENT                     TYPE        I
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD set_percent_comp.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description : SET_PERCENT_COMP
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       20.05.2025     tcs / Pratima Sahu
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*
*----------------------------------------------------------------------*
    gv_percent = iv_percent.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_IA_2PI_ASSIST->SET_PROGRESS_MSG
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_MESSAGE                     TYPE        STRINGVAL
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD set_progress_msg.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description : SET_PROGRESS_MSG
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       20.05.2025     tcs / Pratima Sahu
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*
*----------------------------------------------------------------------*
    gv_message = iv_message.
  ENDMETHOD.


* <SIGNATURE>---------------------------------------------------------------------------------------+
* | Instance Public Method ZCL_IA_2PI_ASSIST->SET_STATUS_COMP
* +-------------------------------------------------------------------------------------------------+
* | [--->] IV_STATUS                      TYPE        STRINGVAL
* +--------------------------------------------------------------------------------------</SIGNATURE>
  METHOD set_status_comp.
*----------------------------------------------------------------------*
* SBB AG, SAP CCC-IT, Bern/Berne/Berna
*----------------------------------------------------------------------*
*
*-----------Änderungsdokumentation / documentation of changes----------*
* Version SAP-Rel    Datum / date      Entwickler / developer
*         Beschreibung / description : SET_STATUS_COMP
*        Code Migrated from - M02(201)
*----------------------------------------------------------------------*
* >000<   7.50       20.05.2025     tcs / Pratima Sahu
*         Programmerstellung / creation of program
*----------------------------------------------------------------------*
* >001<   7.50       tt.mm.jjjj        Firma(company) / Name(name)
*
*----------------------------------------------------------------------*
    gv_status = iv_status.
  ENDMETHOD.
ENDCLASS.