* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
CLASS zoncl_oc_rap_eo DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    TYPES: BEGIN OF ty_event,
             behavior     TYPE sobj_name,
             behavior_key TYPE string,
             behavior_lco TYPE vdm_lastchangedon,
             event        TYPE string,
             key          TYPE string,
           END OF ty_event.

    TYPES: BEGIN OF ty_event_tab,
             behavior TYPE sobj_name,
             event    TYPE string,
             key      TYPE string,
           END OF ty_event_tab.

    TYPES: tt_event TYPE STANDARD TABLE OF ty_event_tab.

    CLASS-METHODS process_event IMPORTING is_event       TYPE ty_event
                                EXPORTING ev_supress     TYPE boolean_flg
                                          ev_message     TYPE bapi_msg
                                RETURNING VALUE(rs_conf) TYPE zonta_oc_rap_r.

  PROTECTED SECTION.
  PRIVATE SECTION.

    CLASS-DATA: gt_processed TYPE tt_event.

ENDCLASS.



CLASS ZONCL_OC_RAP_EO IMPLEMENTATION.


  METHOD process_event.

    DATA: ls_key_event TYPE ty_event_tab,
          lv_key_db    TYPE indx-srtfd,
          lv_hash_str  TYPE string,
          lv_hash      TYPE xstring.

    CLEAR rs_conf.

    TRY.

        cl_abap_message_digest=>calculate_hash_for_char( EXPORTING if_data          = |{ is_event-behavior }{ '|' }{ is_event-behavior_key }{ '|' }{ is_event-behavior_lco }|
*                                                                   if_length        = 20
                                                         IMPORTING  ef_hashstring    = lv_hash_str
                                                                    ef_hashx         = lv_hash ).

        lv_key_db = lv_hash.

      CATCH cx_abap_message_digest.

    ENDTRY.

    MOVE-CORRESPONDING is_event TO ls_key_event.

    " Read configuration
    SELECT SINGLE *
      INTO @rs_conf
      FROM zonta_oc_rap_r
      WHERE behavior = @is_event-behavior
        AND event    = @is_event-event.
*        AND active   = @abap_true.

    IF sy-subrc <> 0 OR rs_conf-active EQ abap_false.
      IF rs_conf IS INITIAL.
        ev_message = |Behavior { is_event-behavior } not configured for event { is_event-event }.|.
        RETURN.
      ENDIF.

      IF rs_conf-active EQ abap_false.
        ev_message = |Behavior { is_event-behavior } not active for event { is_event-event }.|.
        RETURN.
      ENDIF.
    ENDIF.

    " Validate if coinfigure RAP Event in oneconnect
    SELECT SINGLE objtype
      INTO @DATA(lv_objtype)
      FROM zonta_obj_oc
           WHERE objtype EQ @rs_conf-objtype.

    IF sy-subrc NE 0.
      ev_message = |RAP EVENT: { rs_conf-objtype } not configured in the One Connect process.|.
      RETURN.
    ENDIF.

    " Suppresion Events
*    SELECT event_s
*    INTO TABLE @DATA(lt_event_s)
*    FROM zonta_oc_rap_rs
*    WHERE rap_rule_id = @rs_conf-rap_rule_id.
*
*    SELECT event_s
*    APPENDING TABLE @lt_event_s
*    FROM zonta_oc_rap_rs
*    WHERE behavior = @is_event-behavior
*      AND event_s  = @is_event-event.

    SELECT *
    INTO TABLE @DATA(lt_evt_s)
    FROM zonta_oc_rap_rs
    WHERE behavior = @is_event-behavior
      AND event_s  = @is_event-event.

    IF sy-subrc EQ 0.

      DATA rg_event_root TYPE RANGE OF zonta_oc_rap_r-event.

      SELECT 'I' AS sign, 'EQ' AS option, event AS low
      FROM zonta_oc_rap_r AS root INNER JOIN @lt_evt_s AS child ON root~rap_rule_id = child~rap_rule_id
      WHERE root~active = @abap_true
      INTO TABLE @rg_event_root.

    ENDIF.

    DATA lv_timestampl TYPE timestampl. " or type timestamp for short form
    GET TIME STAMP FIELD lv_timestampl.

    DATA(ls_rap_log) = VALUE zonta_oc_rap_rl(
        log_id = lv_hash_str
rap_event = is_event-event
behavior  = is_event-behavior
rap_key = is_event-behavior_key
rap_event_key = is_event-key
created_at = lv_timestampl
created_by = sy-uname ).

*    IF line_exists( lt_event_s[ event_s = is_event-event ] ).
    IF line_exists( lt_evt_s[ event_s = is_event-event ] ).

      WAIT UP TO 1 SECONDS.

      SELECT SINGLE *
      INTO @DATA(ls_rap_log_rev)
      FROM zonta_oc_rap_rl
      WHERE log_id    = @ls_rap_log-log_id
        AND rap_event IN @rg_event_root.

      IF sy-subrc EQ 0.
        ls_rap_log-status = 'S'.
        TRY.
            INSERT zonta_oc_rap_rl FROM ls_rap_log.
          CATCH cx_sy_itab_duplicate_key.
        ENDTRY.
        RETURN.
      ENDIF.

      ls_rap_log-status = 'E'.
*      IMPORT lt_data TO gt_processed FROM DATABASE indx(zr) ID lv_key_db.
*
*      " Review Event
*      IF line_exists( gt_processed[ behavior = ls_key_event-behavior event = ls_key_event-event key = ls_key_event-key ] ).
*        ev_message = |Behavior { is_event-behavior } event { is_event-event }, was eliminated by suppressions rule.|.
*        ev_supress = abap_true.
*        RETURN.
*      ENDIF.

    ELSE.

*      IMPORT lt_data TO gt_processed FROM DATABASE indx(zr) ID lv_key_db.
      ls_rap_log-status = 'E'.

    ENDIF.

*    LOOP AT lt_event_s INTO DATA(ls_event_s).
*
*      ls_key_event-event = ls_event_s-event_s.
*      APPEND ls_key_event TO gt_processed.
*
*    ENDLOOP.
*
*    " Insert Event
*    EXPORT lt_data FROM gt_processed TO DATABASE indx(zr) ID lv_key_db.

    TRY.
        INSERT zonta_oc_rap_rl FROM ls_rap_log.
      CATCH cx_sy_itab_duplicate_key.
    ENDTRY.

  ENDMETHOD.
ENDCLASS.
