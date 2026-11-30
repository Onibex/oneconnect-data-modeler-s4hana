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
       created FOR projectnetwork~created.

    METHODS on_change FOR ENTITY EVENT
       change FOR projectnetwork~changed.

    METHODS on_deleted FOR ENTITY EVENT
       deleted FOR projectnetwork~deleted.

    METHODS on_activitycreated FOR ENTITY EVENT
       activitycreated FOR projectnetwork~activitycreated.

    METHODS on_activitychanged FOR ENTITY EVENT
       activitychanged FOR projectnetwork~activitychanged.

    METHODS on_activitydeleted FOR ENTITY EVENT
       activitydeleted FOR projectnetwork~activitydeleted.

    "Methods to add messages to the business application log
    METHODS log RETURNING VALUE(log) TYPE REF TO if_xco_cp_bal_log.

    METHODS add_message IMPORTING log     TYPE REF TO if_xco_cp_bal_log
                                  message TYPE string.

    CONSTANTS: gc_typeid_bo    TYPE  sibflporb-typeid VALUE 'R_PROJECTNETWORKTP',
               gc_catid_bo     TYPE  sibflporb-catid VALUE 'CL',
               gc_event_create TYPE  sibfevent VALUE  'CREATE',
               gc_event_change TYPE  sibfevent VALUE  'CHANGE',
               gc_event_delete TYPE  sibfevent VALUE  'DELETE'.

    DATA: go_log            TYPE REF TO if_xco_cp_bal_log,
          go_json_automatic TYPE REF TO zoncl_fetch_data. "zoncl_fetch_data_v2

ENDCLASS.

CLASS lcl_he_event IMPLEMENTATION.

  METHOD add_message.
    log->add_text( xco_cp=>string( message ) ).
  ENDMETHOD.

  METHOD log.
    log =  xco_cp_bal=>for->database( )->log->create(
          iv_object      = zoncl_rapevent_factory=>gc_log_object
          iv_subobject   = zoncl_rapevent_factory=>gc_log_subobject
          iv_external_id = 'PROJECT_NETW'
        ).
  ENDMETHOD.

  METHOD on_created.

    DATA:
      lt_attr_names TYPE swfdnamtab,
      ls_sender     TYPE sibflporb,
      lv_event      TYPE sibfevent.

*If not configure in Oneconnect return
    IF zoncl_rapevent_factory=>rap_event_entities( gc_typeid_bo ) EQ abap_false.
      RETURN.
    ENDIF.

    go_log = log( ).
    LOOP AT created ASSIGNING FIELD-SYMBOL(<fs_created>).
      "Note: The event is specified with a parameter in the BDEF.
      add_message(
        log     = go_log
        message = |Key: "{ <fs_created>-%key-projectnetwork }" / PROJECT_NETW Event CREATED handled RAP EVENT|
      ).

*      CREATE OBJECT go_json_automatic.
      go_json_automatic = NEW #( ).

      ls_sender-typeid = gc_typeid_bo.
      ls_sender-catid  = gc_catid_bo.
      ls_sender-instid = <fs_created>-%key-projectnetwork.

      lv_event = gc_event_create.
      go_json_automatic->send_event_automatic( is_sender = ls_sender
                                               i_event   = lv_event ).

    ENDLOOP.

  ENDMETHOD.

  METHOD on_change.

    DATA:
      lt_attr_names TYPE swfdnamtab,
      ls_sender     TYPE sibflporb,
      lv_event      TYPE sibfevent.

*If not configure in Oneconnect return
    IF zoncl_rapevent_factory=>rap_event_entities( gc_typeid_bo ) EQ abap_false.
      RETURN.
    ENDIF.

    go_log = log( ).
    LOOP AT change ASSIGNING FIELD-SYMBOL(<fs_change>).
      "Note: The event is specified with a parameter in the BDEF.
      add_message(
        log     = go_log
        message = |Key: "{ <fs_change>-%key-projectnetwork }" / PROJECT_NETW Event Change handled RAP EVENT|
      ).

*      CREATE OBJECT go_json_automatic.
      go_json_automatic = NEW #( ).

      ls_sender-typeid = gc_typeid_bo.
      ls_sender-catid  = gc_catid_bo.
      ls_sender-instid = <fs_change>-%key-projectnetwork.

      lv_event = gc_event_change.
      go_json_automatic->send_event_automatic( is_sender = ls_sender
                                               i_event   = lv_event ).

    ENDLOOP.
  ENDMETHOD.

  METHOD on_deleted.

    DATA:
      lt_attr_names TYPE swfdnamtab,
      ls_sender     TYPE sibflporb,
      lv_event      TYPE sibfevent.

*If not configure in Oneconnect return
    IF zoncl_rapevent_factory=>rap_event_entities( gc_typeid_bo ) EQ abap_false.
      RETURN.
    ENDIF.

    go_log = log( ).
    LOOP AT deleted ASSIGNING FIELD-SYMBOL(<fs_deleted>).
      "Note: The event is specified with a parameter in the BDEF.
      add_message(
        log     = go_log
        message = |Key: "{ <fs_deleted>-%key-projectnetwork }" / PROJECT_NETW Event Deleted handled RAP EVENT|
      ).

*      CREATE OBJECT go_json_automatic.
      go_json_automatic = NEW #( ).

      ls_sender-typeid = gc_typeid_bo.
      ls_sender-catid  = gc_catid_bo.
      ls_sender-instid = <fs_deleted>-%key-projectnetwork.

      lv_event = gc_event_delete.
      go_json_automatic->send_event_automatic( is_sender = ls_sender
                                               i_event   = lv_event ).

    ENDLOOP.
  ENDMETHOD.

  METHOD on_activitycreated.

    DATA:
      lt_attr_names TYPE swfdnamtab,
      ls_sender     TYPE sibflporb,
      lv_event      TYPE sibfevent.

*If not configure in Oneconnect return
    IF zoncl_rapevent_factory=>rap_event_entities( gc_typeid_bo ) EQ abap_false..
      RETURN.
    ENDIF.

    go_log = log( ).
    LOOP AT activitycreated ASSIGNING FIELD-SYMBOL(<fs_created>).
      "Note: The event is specified with a parameter in the BDEF.
      add_message(
        log     = go_log
        message = |Key: "{ <fs_created>-%key-projectnetwork }" / ACTIVITIES Event CREATED handled RAP EVENT|
      ).

*      CREATE OBJECT go_json_automatic.
      go_json_automatic = NEW #( ).

      ls_sender-typeid = gc_typeid_bo.
      ls_sender-catid  = gc_catid_bo.
      ls_sender-instid = <fs_created>-%key-projectnetwork.

      lv_event = gc_event_create.
      go_json_automatic->send_event_automatic( is_sender = ls_sender
                                               i_event   = lv_event ).

    ENDLOOP.

  ENDMETHOD.

  METHOD on_activitychanged.

    DATA:
      lt_attr_names TYPE swfdnamtab,
      ls_sender     TYPE sibflporb,
      lv_event      TYPE sibfevent.

*If not configure in Oneconnect return
    IF zoncl_rapevent_factory=>rap_event_entities( gc_typeid_bo ) EQ abap_false.
      RETURN.
    ENDIF.

    go_log = log( ).
    LOOP AT activitychanged ASSIGNING FIELD-SYMBOL(<fs_change>).
      "Note: The event is specified with a parameter in the BDEF.
      add_message(
        log     = go_log
        message = |Key: "{ <fs_change>-%key-projectnetwork }" / ACTIVITIES Event Change handled RAP EVENT|
      ).

*      CREATE OBJECT go_json_automatic.
      go_json_automatic = NEW #( ).

      ls_sender-typeid = gc_typeid_bo.
      ls_sender-catid  = gc_catid_bo.
      ls_sender-instid = <fs_change>-%key-projectnetwork.

      lv_event = gc_event_change.
      go_json_automatic->send_event_automatic( is_sender = ls_sender
                                               i_event   = lv_event ).

    ENDLOOP.
  ENDMETHOD.

  METHOD on_activitydeleted.

    DATA:
      lt_attr_names TYPE swfdnamtab,
      ls_sender     TYPE sibflporb,
      lv_event      TYPE sibfevent.

*If not configure in Oneconnect return
    IF zoncl_rapevent_factory=>rap_event_entities( gc_typeid_bo ) EQ abap_false.
      RETURN.
    ENDIF.

    go_log = log( ).
    LOOP AT activitydeleted ASSIGNING FIELD-SYMBOL(<fs_deleted>).
      "Note: The event is specified with a parameter in the BDEF.
      add_message(
        log     = go_log
        message = |Key: "{ <fs_deleted>-%key-projectnetwork }" / ACTIVITIES Event Deleted handled RAP EVENT|
      ).

*      CREATE OBJECT go_json_automatic.
      go_json_automatic = NEW #( ).

      ls_sender-typeid = gc_typeid_bo.
      ls_sender-catid  = gc_catid_bo.
      ls_sender-instid = <fs_deleted>-%key-projectnetwork.

      lv_event = gc_event_delete.
      go_json_automatic->send_event_automatic( is_sender = ls_sender
                                               i_event   = lv_event ).

    ENDLOOP.
  ENDMETHOD.
ENDCLASS.
