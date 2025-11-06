CLASS zcl_sn_ab_first_class DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    interfaces IF_OO_ADT_CLASSRUN.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_sn_ab_first_class IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.

    ""Ctrl+Space after out->, select the function, type Shift+Enter
    out->write(
      EXPORTING
        data   = 'Hello Rappers how are you feeling today!'
*        name   =
*      RECEIVING
*        output =
    ).


  ENDMETHOD.

ENDCLASS.
