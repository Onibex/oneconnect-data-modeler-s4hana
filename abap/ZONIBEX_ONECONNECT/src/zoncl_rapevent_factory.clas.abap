* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
class ZONCL_RAPEVENT_FACTORY definition
  public
  final
  create public .

public section.

  constants GC_LOG_OBJECT type SXCO_APLO_OBJECT_NAME value 'ZONI_OC' ##NO_TEXT.
  constants GC_LOG_SUBOBJECT type BALSUBOBJ value 'RAP_EVENT' ##NO_TEXT.
  constants GC_JSONLOG_SUBOBJECT type BALSUBOBJ value 'JSON_SEND' ##NO_TEXT.
  constants GC_JSON_LOG_NAME type ZONTA_OC_PARAM-NAME value 'JSON_TO_LOG' ##NO_TEXT.
  constants GC_JSON_LOG_TYPE type ZONTA_OC_PARAM-TYPE value 'P' ##NO_TEXT.

  class-methods PROCCESS_LOG
    returning
      value(IR_IS_LOG) type ABAP_BOOL .
  class-methods RAP_EVENT_ENTITIES
    importing
      !IV_OBJECTTYPE type ZONTA_OBJ_OC-OBJTYPE
    returning
      value(IR_IS_EXIST) type ABAP_BOOL .
  PROTECTED SECTION.
private section.
ENDCLASS.



CLASS ZONCL_RAPEVENT_FACTORY IMPLEMENTATION.


  METHOD proccess_log.

    CONSTANTS lc_name TYPE char11 VALUE 'PROCESS_LOG'.

*Get parameter if we need save in log
    SELECT SINGLE low
      FROM zonta_oc_param
      INTO ir_is_log
      WHERE name = lc_name
      AND low = abap_true.


  ENDMETHOD.


  METHOD rap_event_entities.

    CONSTANTS lc_name TYPE char11 VALUE 'PROCESS_LOG'.

    ir_is_exist = abap_false.

*Validate if coinfigure RAP Event in oneconnect
    SELECT SINGLE objtype
      INTO @DATA(lv_objtype)
      FROM zonta_obj_oc
           WHERE objtype EQ @iv_objecttype.

    IF sy-subrc EQ 0.
      ir_is_exist = abap_true.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
