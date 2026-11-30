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

    DATA fields_tab TYPE string_table.

    METHODS get_key IMPORTING iv_event        TYPE string
                              is_entity       TYPE any
                    RETURNING VALUE(rv_value) TYPE string.

    METHODS on_created FOR ENTITY EVENT created FOR salesorder~created.

    METHODS on_change FOR ENTITY EVENT change FOR salesorder~changed.

    METHODS on_deleted FOR ENTITY EVENT deleted FOR salesorder~deleted.

    METHODS on_ApprovalStsChanged  FOR ENTITY EVENT ApprovalStsChanged FOR salesorder~ApprovalStsChanged.

    METHODS on_OvrlBlgBlkStsChgd FOR ENTITY EVENT OvrlBlgBlkStsChgd FOR salesorder~OvrlBlgBlkStsChgd.

    METHODS on_OVRLDLVBLKSTSCHGD FOR ENTITY EVENT ovrldlvblkstschgd FOR salesorder~OvrlDlvBlkStsChgd.

    METHODS on_OvrlDlvConfStsChgd FOR ENTITY EVENT OvrlDlvConfStsChgd FOR salesorder~OvrlDlvConfStsChgd .

    METHODS on_OvrlDelivStsChgd   FOR ENTITY EVENT OvrlDelivStsChgd FOR salesorder~OvrlDelivStsChgd .

    METHODS on_OvrlRjcnStsChgd   FOR ENTITY EVENT  OvrlRjcnStsChgd FOR salesorder~OvrlRjcnStsChgd .

    METHODS on_OvrlSDProcStsChgd FOR ENTITY EVENT OvrlSDProcStsChgd  FOR salesorder~OvrlSDProcStsChgd .

    METHODS on_TotCrdtChkStsChgd  FOR ENTITY EVENT TotCrdtChkStsChgd FOR salesorder~TotCrdtChkStsChgd .

    " ITEMS
    METHODS on_ItemCreated FOR ENTITY EVENT  ItemCreated FOR salesorder~ItemCreated.

    METHODS on_itmchange FOR ENTITY EVENT itmchange FOR salesorder~ItemChanged.

    METHODS on_ItemDeleted FOR ENTITY EVENT  ItemDeleted  FOR salesorder~ItemDeleted.

    METHODS on_ItmBillgBlkStsChgd  FOR ENTITY EVENT  ItmBillgBlkStsChgd  FOR salesorder~ItmBillgBlkStsChgd.

    METHODS on_ItmDelivBlkStsChgd FOR ENTITY EVENT  ItmDelivBlkStsChgd FOR salesorder~ItmDelivBlkStsChgd.

    METHODS on_ItmDlvConfStsChgd FOR ENTITY EVENT  ItmDlvConfStsChgd  FOR salesorder~ItmDlvConfStsChgd.

    METHODS on_ItmDelivStsChgd FOR ENTITY EVENT  ItmDelivStsChgd  FOR salesorder~ItmDelivStsChgd.

    METHODS on_ItmGenIncplStsChgd FOR ENTITY EVENT  ItmGenIncplStsChgd FOR salesorder~ItmGenIncplStsChgd.

    METHODS on_ItmPrftCtrChanged FOR ENTITY EVENT  ItmPrftCtrChanged FOR salesorder~ItmPrftCtrChanged.

    METHODS on_ItmRjcnStsChgd FOR ENTITY EVENT  ItmRjcnStsChgd FOR salesorder~ItmRjcnStsChgd.

    METHODS on_ItmSDProcStsChgd  FOR ENTITY EVENT  ItmSDProcStsChgd FOR salesorder~ItmSDProcStsChgd.

    METHODS on_ItmWBSElmntChanged  FOR ENTITY EVENT  ItmWBSElmntChanged FOR salesorder~ItmWBSElmntChanged.

    "Methods to add messages to the business application log
    METHODS log RETURNING VALUE(log) TYPE REF TO if_xco_cp_bal_log.

    METHODS add_message IMPORTING log     TYPE REF TO if_xco_cp_bal_log
                                  message TYPE string.

    METHODS review_event IMPORTING iv_event  TYPE string
                                   is_entity TYPE anY.

    METHODS get_event RETURNING VALUE(rv_event) TYPE string.

    CONSTANTS: gc_behavior    TYPE  sobj_name VALUE 'R_SALESORDERTP',
               gc_external_id TYPE  if_xco_cp_bal_log_header=>tv_external_id VALUE 'RAP_SO',
               gc_catid_bo    TYPE  sibflporb-catid  VALUE 'CL'.

    DATA: go_log            TYPE REF TO if_xco_cp_bal_log.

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

*      review_event( EXPORTING is_event = VALUE #( event = lv_event event_key = <fs_entity>-%key event_lco =  <fs_entity>-EventRaisedDateTime key = <fs_entity>-salesorder   )  ).

      review_event( EXPORTING iv_event = lv_event is_entity = <fs_entity> ).

    ENDLOOP.

  ENDMETHOD.

  METHOD on_change.

    go_log = log( ).

    DATA(lv_event) = get_event(  ).

    LOOP AT change ASSIGNING FIELD-SYMBOL(<fs_entity>).

*      review_event( EXPORTING is_event = VALUE #( event = lv_event event_key = <fs_entity>-%key event_lco =  <fs_entity>-EventRaisedDateTime key = <fs_entity>-%key  ) ).
      review_event( EXPORTING iv_event = lv_event is_entity = <fs_entity> ).

    ENDLOOP.

  ENDMETHOD.

  METHOD on_deleted.

    go_log = log( ).

    DATA(lv_event) = get_event(  ).

    LOOP AT deleted ASSIGNING FIELD-SYMBOL(<fs_entity>).

*      review_event( EXPORTING is_event = VALUE #( event = lv_event event_key = <fs_entity>-%key event_lco =  <fs_entity>-EventRaisedDateTime key = <fs_entity>-salesorder ) ).
      review_event( EXPORTING iv_event = lv_event is_entity = <fs_entity> ).

    ENDLOOP.

  ENDMETHOD.

  METHOD on_ovrldlvblkstschgd.

    go_log = log( ).

    DATA(lv_event) = get_event(  ).

    LOOP AT OvrlDlvBlkStsChgd ASSIGNING FIELD-SYMBOL(<fs_entity>).

*      review_event( EXPORTING is_event = VALUE #( event = lv_event event_key = <fs_entity>-%key event_lco =  <fs_entity>-EventRaisedDateTime key = <fs_entity>-salesorder ) ).
      review_event( EXPORTING iv_event = lv_event is_entity = <fs_entity> ).
    ENDLOOP.

  ENDMETHOD.

  METHOD on_itmchange.

    go_log = log( ).

    DATA(lv_event) = get_event(  ).

    LOOP AT itmchange ASSIGNING FIELD-SYMBOL(<fs_entity>).

*      review_event( EXPORTING is_event = VALUE #( event = lv_event event_key = <fs_entity>-%key event_lco =  <fs_entity>-EventRaisedDateTime key = |{ <fs_entity>-salesorder }{ <fs_entity>-SalesOrderItem }| ) ).
      review_event( EXPORTING iv_event = lv_event is_entity = <fs_entity> ).
    ENDLOOP.

  ENDMETHOD.

  METHOD on_approvalstschanged.

    go_log = log( ).

    DATA(lv_event) = get_event(  ).

    LOOP AT approvalstschanged ASSIGNING FIELD-SYMBOL(<fs_entity>).

*      review_event( EXPORTING is_event = VALUE #( event = lv_event event_key = <fs_entity>-%key event_lco =  <fs_entity>-EventRaisedDateTime key = <fs_entity>-salesorder ) ).
      review_event( EXPORTING iv_event = lv_event is_entity = <fs_entity> ).
    ENDLOOP.

  ENDMETHOD.

  METHOD on_itemcreated.

    go_log = log( ).

    DATA(lv_event) = get_event(  ).

    LOOP AT itemcreated ASSIGNING FIELD-SYMBOL(<fs_entity>).

*      review_event( EXPORTING is_event = VALUE #( event = lv_event event_key = <fs_entity>-%key event_lco =  <fs_entity>-EventRaisedDateTime key = |{ <fs_entity>-salesorder }{ <fs_entity>-SalesOrderItem }| ) ).
      review_event( EXPORTING iv_event = lv_event is_entity = <fs_entity> ).
    ENDLOOP.

  ENDMETHOD.

  METHOD on_itemdeleted.

    go_log = log( ).

    DATA(lv_event) = get_event(  ).

    LOOP AT itemdeleted ASSIGNING FIELD-SYMBOL(<fs_entity>).

*      review_event( EXPORTING is_event = VALUE #( event = lv_event event_key = <fs_entity>-%key event_lco =  <fs_entity>-EventRaisedDateTime key = |{ <fs_entity>-salesorder }{ <fs_entity>-SalesOrderItem }| ) ).
      review_event( EXPORTING iv_event = lv_event is_entity = <fs_entity> ).
    ENDLOOP.

  ENDMETHOD.

  METHOD on_itmbillgblkstschgd.

    go_log = log( ).

    DATA(lv_event) = get_event(  ).

    LOOP AT itmbillgblkstschgd ASSIGNING FIELD-SYMBOL(<fs_entity>).

*      review_event( EXPORTING is_event = VALUE #( event = lv_event event_key = <fs_entity>-%key event_lco =  <fs_entity>-EventRaisedDateTime key = <fs_entity>-salesorder ) ).
      review_event( EXPORTING iv_event = lv_event is_entity = <fs_entity> ).
    ENDLOOP.

  ENDMETHOD.

  METHOD on_itmdelivblkstschgd.

    go_log = log( ).

    DATA(lv_event) = get_event(  ).

    LOOP AT itmdelivblkstschgd ASSIGNING FIELD-SYMBOL(<fs_entity>).

*      review_event( EXPORTING is_event = VALUE #( event = lv_event event_key = <fs_entity>-%key event_lco =  <fs_entity>-EventRaisedDateTime key = <fs_entity>-salesorder ) ).
      review_event( EXPORTING iv_event = lv_event is_entity = <fs_entity> ).
    ENDLOOP.

  ENDMETHOD.

  METHOD on_itmdelivstschgd.

    go_log = log( ).

    DATA(lv_event) = get_event(  ).

    LOOP AT itmdelivstschgd ASSIGNING FIELD-SYMBOL(<fs_entity>).

*      review_event( EXPORTING is_event = VALUE #( event = lv_event event_key = <fs_entity>-%key event_lco =  <fs_entity>-EventRaisedDateTime key = <fs_entity>-salesorder ) ).
      review_event( EXPORTING iv_event = lv_event is_entity = <fs_entity> ).
    ENDLOOP.

  ENDMETHOD.

  METHOD on_itmdlvconfstschgd.

    go_log = log( ).

    DATA(lv_event) = get_event(  ).

    LOOP AT itmdlvconfstschgd ASSIGNING FIELD-SYMBOL(<fs_entity>).

*      review_event( EXPORTING is_event = VALUE #( event = lv_event event_key = <fs_entity>-%key event_lco =  <fs_entity>-EventRaisedDateTime key = <fs_entity>-salesorder ) ).
      review_event( EXPORTING iv_event = lv_event is_entity = <fs_entity> ).
    ENDLOOP.

  ENDMETHOD.

  METHOD on_itmgenincplstschgd.

    go_log = log( ).

    DATA(lv_event) = get_event(  ).

    LOOP AT itmgenincplstschgd ASSIGNING FIELD-SYMBOL(<fs_entity>).

*      review_event( EXPORTING is_event = VALUE #( event = lv_event event_key = <fs_entity>-%key event_lco =  <fs_entity>-EventRaisedDateTime key = <fs_entity>-salesorder ) ).
      review_event( EXPORTING iv_event = lv_event is_entity = <fs_entity> ).
    ENDLOOP.

  ENDMETHOD.

  METHOD on_itmprftctrchanged.

    go_log = log( ).

    DATA(lv_event) = get_event(  ).

    LOOP AT itmprftctrchanged ASSIGNING FIELD-SYMBOL(<fs_entity>).

*      review_event( EXPORTING is_event = VALUE #( event = lv_event event_key = <fs_entity>-%key event_lco =  <fs_entity>-EventRaisedDateTime key = <fs_entity>-salesorder ) ).
      review_event( EXPORTING iv_event = lv_event is_entity = <fs_entity> ).
    ENDLOOP.

  ENDMETHOD.

  METHOD on_itmrjcnstschgd.

    go_log = log( ).

    DATA(lv_event) = get_event(  ).

    LOOP AT itmrjcnstschgd ASSIGNING FIELD-SYMBOL(<fs_entity>).

*      review_event( EXPORTING is_event = VALUE #( event = lv_event event_key = <fs_entity>-%key event_lco =  <fs_entity>-EventRaisedDateTime key = <fs_entity>-salesorder ) ).
      review_event( EXPORTING iv_event = lv_event is_entity = <fs_entity> ).
    ENDLOOP.

  ENDMETHOD.

  METHOD on_itmsdprocstschgd.

    go_log = log( ).

    DATA(lv_event) = get_event(  ).

    LOOP AT itmsdprocstschgd ASSIGNING FIELD-SYMBOL(<fs_entity>).

*      review_event( EXPORTING is_event = VALUE #( event = lv_event event_key = <fs_entity>-%key event_lco =  <fs_entity>-EventRaisedDateTime key = <fs_entity>-salesorder ) ).
      review_event( EXPORTING iv_event = lv_event is_entity = <fs_entity> ).
    ENDLOOP.

  ENDMETHOD.

  METHOD on_itmwbselmntchanged.

    go_log = log( ).

    DATA(lv_event) = get_event(  ).

    LOOP AT itmwbselmntchanged ASSIGNING FIELD-SYMBOL(<fs_entity>).

*      review_event( EXPORTING is_event = VALUE #( event = lv_event event_key = <fs_entity>-%key event_lco =  <fs_entity>-EventRaisedDateTime key = <fs_entity>-salesorder ) ).
      review_event( EXPORTING iv_event = lv_event is_entity = <fs_entity> ).
    ENDLOOP.

  ENDMETHOD.

  METHOD on_ovrlblgblkstschgd.

    go_log = log( ).

    DATA(lv_event) = get_event(  ).

    LOOP AT ovrlblgblkstschgd ASSIGNING FIELD-SYMBOL(<fs_entity>).

*      review_event( EXPORTING is_event = VALUE #( event = lv_event event_key = <fs_entity>-%key event_lco =  <fs_entity>-EventRaisedDateTime key = <fs_entity>-salesorder ) ).
      review_event( EXPORTING iv_event = lv_event is_entity = <fs_entity> ).
    ENDLOOP.

  ENDMETHOD.

  METHOD on_ovrldelivstschgd.

    go_log = log( ).

    DATA(lv_event) = get_event(  ).

    LOOP AT ovrldelivstschgd ASSIGNING FIELD-SYMBOL(<fs_entity>).

*      review_event( EXPORTING is_event = VALUE #( event = lv_event event_key = <fs_entity>-%key event_lco =  <fs_entity>-EventRaisedDateTime key = <fs_entity>-salesorder ) ).
      review_event( EXPORTING iv_event = lv_event is_entity = <fs_entity> ).
    ENDLOOP.

  ENDMETHOD.

  METHOD on_ovrldlvconfstschgd.

    go_log = log( ).

    DATA(lv_event) = get_event(  ).

    LOOP AT ovrldlvconfstschgd ASSIGNING FIELD-SYMBOL(<fs_entity>).

*      review_event( EXPORTING is_event = VALUE #( event = lv_event event_key = <fs_entity>-%key event_lco =  <fs_entity>-EventRaisedDateTime key = <fs_entity>-salesorder ) ).
      review_event( EXPORTING iv_event = lv_event is_entity = <fs_entity> ).
    ENDLOOP.

  ENDMETHOD.

  METHOD on_ovrlrjcnstschgd.

    go_log = log( ).

    DATA(lv_event) = get_event(  ).

    LOOP AT ovrlrjcnstschgd ASSIGNING FIELD-SYMBOL(<fs_entity>).

*      review_event( EXPORTING is_event = VALUE #( event = lv_event event_key = <fs_entity>-%key event_lco =  <fs_entity>-EventRaisedDateTime key = <fs_entity>-salesorder ) ).
      review_event( EXPORTING iv_event = lv_event is_entity = <fs_entity> ).
    ENDLOOP.

  ENDMETHOD.

  METHOD on_ovrlsdprocstschgd.

    go_log = log( ).

    DATA(lv_event) = get_event(  ).

    LOOP AT ovrlsdprocstschgd ASSIGNING FIELD-SYMBOL(<fs_entity>).

*      review_event( EXPORTING is_event = VALUE #( event = lv_event event_key = <fs_entity>-%key event_lco =  <fs_entity>-EventRaisedDateTime key = <fs_entity>-salesorder ) ).
      review_event( EXPORTING iv_event = lv_event is_entity = <fs_entity> ).
    ENDLOOP.

  ENDMETHOD.

  METHOD on_totcrdtchkstschgd.

    go_log = log( ).

    DATA(lv_event) = get_event(  ).

    LOOP AT totcrdtchkstschgd ASSIGNING FIELD-SYMBOL(<fs_entity>).

*      review_event( EXPORTING is_event = VALUE #( event = lv_event event_key = <fs_entity>-%key event_lco =  <fs_entity>-EventRaisedDateTime key = <fs_entity>-salesorder ) ).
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
                WHEN 'ON_CREATED'            THEN 'CREATED'
                WHEN 'ON_CHANGE'             THEN 'CHANGED'
                WHEN 'ON_DELETED'            THEN 'DELETED'
                WHEN 'ON_APPROVALSTSCHANGED' THEN 'APPROVALSTSCHANGED'
                WHEN 'ON_OVRLBLGBLKSTSCHGD'  THEN 'OVRLBLGBLKSTSCHGD'
                WHEN 'ON_OVRLDLVBLKSTSCHGD'  THEN 'OVRLDLVBLKSTSCHGD'
                WHEN 'ON_OVRLDLVCONFSTSCHGD' THEN 'OVRLDLVCONFSTSCHGD'
                WHEN 'ON_OVRLDELIVSTSCHGD'   THEN 'OVRLDELIVSTSCHGD'
                WHEN 'ON_OVRLRJCNSTSCHGD'    THEN 'OVRLRJCNSTSCHGD'
                WHEN 'ON_OVRLSDPROCSTSCHGD'  THEN 'OVRLSDPROCSTSCHGD'
                WHEN 'ON_TOTCRDTCHKSTSCHGD'  THEN 'TOTCRDTCHKSTSCHGD'
                WHEN 'ON_ITEMCREATED'        THEN 'ITEMCREATED'
                WHEN 'ON_ITMCHANGE'          THEN 'ITEMCHANGED'
                WHEN 'ON_ITEMDELETED'        THEN 'ITEMDELETED'
                WHEN 'ON_ITMBILLGBLKSTSCHGD' THEN 'ITMBILLGBLKSTSCHGD'
                WHEN 'ON_ITMDELIVBLKSTSCHGD' THEN 'ITMDELIVBLKSTSCHGD'
                WHEN 'ON_ITMDLVCONFSTSCHGD'  THEN 'ITMDLVCONFSTSCHGD'
                WHEN 'ON_ITMDELIVSTSCHGD'    THEN 'ITMDELIVSTSCHGD'
                WHEN 'ON_ITMGENINCPLSTSCHGD' THEN 'ITMGENINCPLSTSCHGD'
                WHEN 'ON_ITMPRFTCTRCHANGED'  THEN 'ITMPRFTCTRCHANGED'
                WHEN 'ON_ITMRJCNSTSCHGD'     THEN 'ITMRJCNSTSCHGD'
                WHEN 'ON_ITMSDPROCSTSCHGD'   THEN 'ITMSDPROCSTSCHGD'
                WHEN 'ON_ITMWBSELMNTCHANGED' THEN 'ITMWBSELMNTCHANGED'
                ELSE lv_event
    ).

    DATA(lv_fields) =  COND #( WHEN rv_event CP 'ITEM*' OR rv_event CP 'ITM*'
                                THEN |{ 'SALESORDER|SALESORDERITEM' CASE = UPPER }|
                                ELSE |{ 'SALESORDER' CASE = UPPER }| ).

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
