* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
CLASS lcl_he_event DEFINITION INHERITING FROM cl_abap_behavior_event_handler.
  PRIVATE SECTION.

    CONSTANTS: gc_behavior    TYPE  sobj_name VALUE 'I_ENTERPRISEPROJECTTP_2',
               gc_external_id TYPE  if_xco_cp_bal_log_header=>tv_external_id VALUE 'RAP_INP',
               gc_catid_bo    TYPE  sibflporb-catid  VALUE 'CL'.

    DATA go_log            TYPE REF TO if_xco_cp_bal_log.
    DATA fields_tab TYPE string_table.

    METHODS on_created FOR ENTITY EVENT
       created FOR enterpriseproject2~proj_created.

    METHODS on_change FOR ENTITY EVENT
       change FOR enterpriseproject2~proj_changed.

    METHODS on_deleted FOR ENTITY EVENT
       deleted FOR enterpriseproject2~proj_deleted.

    METHODS on_ELEM_CREATED FOR ENTITY EVENT
       elem_created FOR enterpriseproject2~elem_created.

    METHODS on_ELEM_CHANGED FOR ENTITY EVENT
       elem_changed FOR enterpriseproject2~elem_changed.

    METHODS on_elem_deleted FOR ENTITY EVENT
       elem_deleted FOR enterpriseproject2~elem_deleted.

    "Methods to add messages to the business application log
    METHODS log RETURNING VALUE(log) TYPE REF TO if_xco_cp_bal_log.

    METHODS add_message IMPORTING log     TYPE REF TO if_xco_cp_bal_log
                                  message TYPE string.
**********************************************************************
    METHODS get_key IMPORTING iv_event        TYPE string
                              is_entity       TYPE any
                    RETURNING VALUE(rv_value) TYPE string.

    METHODS get_event RETURNING VALUE(rv_event) TYPE string.

    METHODS review_event IMPORTING iv_event  TYPE string
                                   is_entity TYPE anY.

ENDCLASS.

CLASS lcl_he_event IMPLEMENTATION.

  METHOD add_message.
    log->add_text( xco_cp=>string( message ) ).
  ENDMETHOD.

  METHOD log.
    log =  xco_cp_bal=>for->database( )->log->create(
          iv_object      = zoncl_rapevent_factory=>gc_log_object
          iv_subobject   = zoncl_rapevent_factory=>gc_log_subobject
          iv_external_id = gc_external_id
        ).
  ENDMETHOD.

  METHOD on_created.

    go_log = log( ).

    DATA(lv_event) = get_event(  ).

    LOOP AT created ASSIGNING FIELD-SYMBOL(<fs_entity>).
      review_event( EXPORTING iv_event = lv_event is_entity = <fs_entity> ).
    ENDLOOP.

  ENDMETHOD.

  METHOD on_change.

    go_log = log( ).

    DATA(lv_event) = get_event(  ).

    LOOP AT change ASSIGNING FIELD-SYMBOL(<fs_entity>).
      review_event( EXPORTING iv_event = lv_event is_entity = <fs_entity> ).
    ENDLOOP.

  ENDMETHOD.

  METHOD on_deleted.

    go_log = log( ).

    DATA(lv_event) = get_event(  ).

    LOOP AT deleted ASSIGNING FIELD-SYMBOL(<fs_entity>).
      review_event( EXPORTING iv_event = lv_event is_entity = <fs_entity> ).
    ENDLOOP.

  ENDMETHOD.

  METHOD on_elem_changed.

    go_log = log( ).

    DATA(lv_event) = get_event(  ).

    LOOP AT elem_changed ASSIGNING FIELD-SYMBOL(<fs_entity>).
      review_event( EXPORTING iv_event = lv_event is_entity = <fs_entity> ).
    ENDLOOP.

  ENDMETHOD.

  METHOD on_elem_created.

    go_log = log( ).

    DATA(lv_event) = get_event(  ).

    LOOP AT elem_created ASSIGNING FIELD-SYMBOL(<fs_entity>).
      review_event( EXPORTING iv_event = lv_event is_entity = <fs_entity> ).
    ENDLOOP.

  ENDMETHOD.

  METHOD on_elem_deleted.

    go_log = log( ).

    DATA(lv_event) = get_event(  ).

    LOOP AT elem_deleted ASSIGNING FIELD-SYMBOL(<fs_entity>).
      review_event( EXPORTING iv_event = lv_event is_entity = <fs_entity> ).
    ENDLOOP.

  ENDMETHOD.

  METHOD review_event.

    DATA: lv_suppres TYPE boolean_flg,
          lv_msg     TYPE bapi_msg.

    FIELD-SYMBOLS: <fs_fld> TYPE any.

    DATA(ls_event) = VALUE zoncl_oc_rap_eo=>ty_event( behavior = gc_behavior event = iv_event ).

    ASSIGN COMPONENT '%KEY' OF STRUCTURE is_entity TO <fs_fld>.
    IF sy-subrc EQ 0.
      ls_event-behavior_key = <fs_fld>.
    ENDIF.
    ASSIGN COMPONENT 'EVENTRAISEDDATETIME' OF STRUCTURE is_entity TO <fs_fld>.
    IF sy-subrc EQ 0.
      ls_event-behavior_lco = <fs_fld>.
    ENDIF.
    ls_event-key = get_key( EXPORTING iv_event = iv_event is_entity = is_entity ).

    DATA(ls_re_c) = zoncl_oc_rap_eo=>process_event( EXPORTING is_event  = ls_event
                                              IMPORTING ev_supress = lv_suppres
                                                        ev_message = lv_msg ).

    IF lv_msg IS NOT INITIAL.
      add_message( log = go_log message = CONV string( lv_msg ) ).
      RETURN.
    ENDIF.

    "Note: The event is specified with a parameter in the BDEF.
    add_message( log = go_log message = |Key: "{ ls_event-behavior_key ALPHA = OUT }" / SO Event { iv_event } handled RAP EVENT| ).

    " Create data to send event to OC
    DATA(ls_sender) = VALUE sibflporb( typeid = ls_re_c-objtype catid  = gc_catid_bo    instid = ls_event-key ).

    DATA(lo_json_automatic) = NEW zoncl_fetch_data( ).

    lo_json_automatic->send_event_automatic( is_sender = ls_sender
                                             i_event   = CONV sibfevent( iv_event ) ).

  ENDMETHOD.

  METHOD get_event.

    DATA: lt_CALLSTACK    TYPE abap_callstack,
          lT_ET_CALLSTACK TYPE  sys_callst.

    CALL FUNCTION 'SYSTEM_CALLSTACK'
      EXPORTING
        max_level    = 2
      IMPORTING
        callstack    = lt_CALLSTACK
        et_callstack = lT_ET_CALLSTACK.

    DATA(lv_event) = lT_ET_CALLSTACK[ 2 ]-eventname.

    rv_event = SWITCH #( lv_event
                         WHEN 'ON_CREATED' THEN 'CREATED'
                         WHEN 'ON_CHANGE' THEN 'CHANGED'
                         WHEN 'ON_DELETED' THEN 'DELETED'
                         WHEN 'ON_ELEM_CREATED' THEN 'ELEM_CREATED'
                         WHEN 'ON_ELEM_CHANGED' THEN 'ELEM_CHANGED'
                         WHEN 'ON_ELEM_DELETED' THEN 'ELEM_DELETED'
                ELSE lv_event
    ).


    DATA(lv_fields) =  'PROJECTELEMENT'.

    SPLIT lv_fields AT '|' INTO TABLE fields_tab.

  ENDMETHOD.


  METHOD get_key.

    LOOP AT fields_tab INTO DATA(ls_fields).

      ASSIGN COMPONENT ls_fields OF STRUCTURE is_entity TO FIELD-SYMBOL(<fs_fld>).
      IF sy-subrc EQ 0.
        IF rv_value IS INITIAL.
          rv_value = <fs_fld>.
        ELSE.
          rv_value = rv_value && <fs_fld>.
        ENDIF.
      ENDIF.

    ENDLOOP.

  ENDMETHOD.

ENDCLASS.
