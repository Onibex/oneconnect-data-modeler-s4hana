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
    METHODS on_created FOR ENTITY EVENT
       created FOR MaterialDocumentHeader~created.

    METHODS on_canceled FOR ENTITY EVENT
       change FOR MaterialDocumentHeader~Canceled.

    "Methods to add messages to the business application log
    METHODS log RETURNING VALUE(log) TYPE REF TO if_xco_cp_bal_log.

    METHODS add_message IMPORTING log     TYPE REF TO if_xco_cp_bal_log
                                  message TYPE string.

    CONSTANTS: gc_typeid_bo    TYPE  sibflporb-typeid VALUE 'R_MATERIALDOCUMENTTP',
               gc_catid_bo     TYPE  sibflporb-catid VALUE 'CL',
               gc_event_create TYPE  sibfevent VALUE  'CREATE',
               gc_event_change TYPE  sibfevent VALUE  'CHANGE',
               gc_event_delete TYPE  sibfevent VALUE  'DELETE',
               gc_event_cancel TYPE  sibfevent VALUE  'CANCEL',
               gc_external_id  TYPE  if_xco_cp_bal_log_header=>tv_external_id VALUE 'RAP_MATDOC'.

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

  METHOD on_canceled.

    DATA(lv_event) = gc_event_cancel.

    go_log = log( ).
*If not configure in Oneconnect return
    IF zoncl_rapevent_factory=>rap_event_entities( gc_typeid_bo ) EQ abap_false.
      add_message( log = go_log message = |RAP EVENT: { gc_typeid_bo } not configurated| ).
      RETURN.
    ENDIF.

    LOOP AT change ASSIGNING FIELD-SYMBOL(<fs_event>).
      "Note: The event is specified with a parameter in the BDEF.
      DATA(lv_key) = CONV sibfboriid( |{ <fs_event>-%key-MaterialDocument }{ <fs_event>-%key-MaterialDocumentYear }| ).

      add_message( log = go_log message = |Key: "{ lv_key }" - { gc_external_id } Event { lv_event } handled RAP EVENT| ).

*      CREATE OBJECT go_json_automatic.
      DATA(lo_json_automatic) = NEW zoncl_fetch_data( ).

      DATA(ls_sender) = VALUE sibflporb( typeid = gc_typeid_bo    catid  = gc_catid_bo    instid = lv_key ).

*      lv_event = gc_event_create.
      lo_json_automatic->send_event_automatic( is_sender = ls_sender
                                               i_event   = lv_event ).

    ENDLOOP.

  ENDMETHOD.

  METHOD on_created.

    DATA(lv_event) = gc_event_create.

    go_log = log( ).
*If not configure in Oneconnect return
    IF zoncl_rapevent_factory=>rap_event_entities( gc_typeid_bo ) EQ abap_false.
      add_message( log = go_log message = |RAP EVENT: { gc_typeid_bo } not configurated| ).
      RETURN.
    ENDIF.

    LOOP AT created ASSIGNING FIELD-SYMBOL(<fs_event>).
      "Note: The event is specified with a parameter in the BDEF.
      DATA(lv_key) = CONV sibfboriid( |{ <fs_event>-%key-MaterialDocument }{ <fs_event>-%key-MaterialDocumentYear }| ).

      add_message( log = go_log message = |Key: "{ lv_key }" - { gc_external_id } Event { lv_event } handled RAP EVENT| ).

*      CREATE OBJECT go_json_automatic.
      DATA(lo_json_automatic) = NEW zoncl_fetch_data( ).

      DATA(ls_sender) = VALUE sibflporb( typeid = gc_typeid_bo    catid  = gc_catid_bo    instid = lv_key ).

*      lv_event = gc_event_create.
      lo_json_automatic->send_event_automatic( is_sender = ls_sender
                                               i_event   = lv_event ).

    ENDLOOP.

  ENDMETHOD.

ENDCLASS.
