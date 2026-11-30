* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
CLASS zoncl_oc_rap_eo_mgmt DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES zonif_oc_rap_events .

    METHODS add_event IMPORTING it_event   TYPE zonif_oc_rap_events=>tt_rap_events
                      EXPORTING et_msg_log TYPE zonif_oc_rap_events=>tt_msg_log.

    METHODS add_event_supress IMPORTING it_event   TYPE zonif_oc_rap_events=>tt_rap_events_s
                              EXPORTING et_msg_log TYPE zonif_oc_rap_events=>tt_msg_log.

    METHODS delete_log IMPORTING iv_time_sec TYPE int4.

    METHODS save EXPORTING et_msg_log TYPE zonif_oc_rap_events=>tt_msg_log.

  PROTECTED SECTION.
  PRIVATE SECTION.

    TYPES: tt_RAP_events TYPE STANDARD TABLE OF zonta_oc_rap_r.
    TYPES: tt_RAP_events_s TYPE STANDARD TABLE OF ZONTA_OC_RAP_Rs.

    DATA rap_events_tab TYPE tt_RAP_events.
    DATA rap_events_s_tab TYPE tt_RAP_events_s.

ENDCLASS.



CLASS ZONCL_OC_RAP_EO_MGMT IMPLEMENTATION.


  METHOD add_event.

    DATA lv_tabix TYPE sy-tabix.

    SELECT *
    INTO TABLE @DATA(lt_events)
    FROM zonta_oc_rap_r
      FOR ALL ENTRIES IN @it_event
      WHERE behavior = @it_event-behavior.

    LOOP AT it_event INTO DATA(ls_event).

      APPEND INITIAL LINE TO rap_events_tab ASSIGNING FIELD-SYMBOL(<fs_event>).

      <fs_event>-behavior = ls_event-behavior.
      <fs_event>-event    = ls_event-event.
      <fs_event>-objtype  = ls_event-ocevent.
      <fs_event>-active   = ls_event-active.

      READ TABLE lt_events INTO DATA(ls_event_db) WITH KEY behavior = ls_event-behavior event = ls_event-event.
      IF sy-subrc EQ 0.
        <fs_event>-rap_rule_id = ls_event_db-rap_rule_id.
        CLEAR ls_event_db.
      ELSE.
        TRY.
            <fs_event>-rap_rule_id = cl_system_uuid=>create_uuid_x16_static( ).
          CATCH cx_uuid_error.
        ENDTRY.

      ENDIF.

    ENDLOOP.

  ENDMETHOD.


  METHOD add_event_supress.

    DATA lv_tabix TYPE sy-tabix.

    SELECT *
    INTO TABLE @DATA(lt_events)
    FROM zonta_oc_rap_r
      FOR ALL ENTRIES IN @it_event
      WHERE behavior = @it_event-behavior.

    SELECT *
    INTO TABLE @DATA(lt_events_S)
    FROM zonta_oc_rap_rs
      FOR ALL ENTRIES IN @it_event
      WHERE behavior = @it_event-behavior.

    LOOP AT it_event INTO DATA(ls_event).

      lv_tabix = sy-tabix.

      READ TABLE rap_events_tab INTO DATA(ls_event_db) WITH KEY behavior = ls_event-behavior event = ls_event-eventroot.
      IF sy-subrc NE 0.
        READ TABLE lt_events INTO ls_event_db WITH KEY behavior = ls_event-behavior event = ls_event-eventroot.
      ENDIF.

      IF ls_event_db-rap_rule_id IS INITIAL.
        APPEND INITIAL LINE TO et_msg_log ASSIGNING FIELD-SYMBOL(<fs_log>).
        <fs_log>-row = lv_tabix.
        <fs_log>-message = |Behavior Root { ls_event-behavior }, don't exists|.
        CONTINUE.
      ENDIF.

      APPEND INITIAL LINE TO rap_events_s_tab ASSIGNING FIELD-SYMBOL(<fs_event>).
      <fs_event>-behavior = ls_event-behavior.
      <fs_event>-event_s  = ls_event-eventsupress.
      <fs_event>-rap_rule_id = ls_event_db-rap_rule_id.

      READ TABLE lt_events_s INTO DATA(ls_event_s_db) WITH KEY behavior = ls_event-behavior event_s = ls_event-eventsupress.
      IF sy-subrc EQ 0.
        <fs_event>-rap_rule_id_s = ls_event_s_db-rap_rule_id_s.
      ELSE.
        TRY.
            <fs_event>-rap_rule_id_s = cl_system_uuid=>create_uuid_x16_static( ).
          CATCH cx_uuid_error.
        ENDTRY.
      ENDIF.

    ENDLOOP.

  ENDMETHOD.


  METHOD delete_log.

    DATA lv_timestampl TYPE timestampl. " or type timestamp for short form
    GET TIME STAMP FIELD lv_timestampl.

    lv_timestampl = lv_timestampl - iv_time_sec.

    DELETE FROM zonta_oc_rap_rl WHERE created_at < lv_timestampl.

  ENDMETHOD.


  METHOD save.

    IF rap_events_tab IS NOT INITIAL.

      MODIFY zonta_oc_rap_r FROM TABLE rap_events_tab.
      IF sy-subrc EQ 0.
        et_msg_log = VALUE #( (  type = 'I' message = 'Info save Events' ) ).
      ENDIF.

    ENDIF.

    IF rap_events_s_tab IS NOT INITIAL.

      MODIFY zonta_oc_rap_rs FROM TABLE rap_events_s_tab.
      IF sy-subrc EQ 0.
        et_msg_log = VALUE #( (  type = 'I' message = 'Info save Supress Events' ) ).
      ENDIF.

    ENDIF.

  ENDMETHOD.
ENDCLASS.
