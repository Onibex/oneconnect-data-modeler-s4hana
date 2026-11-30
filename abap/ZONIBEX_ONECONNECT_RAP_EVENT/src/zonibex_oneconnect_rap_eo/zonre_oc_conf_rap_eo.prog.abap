* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
*&---------------------------------------------------------------------*
*& Report zonre_oc_conf_rap_eo
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zonre_oc_conf_rap_eo.

CLASS lcl_rap_eo DEFINITION.

  PUBLIC SECTION.

    TYPES: BEGIN OF ty_values,
             rap_event TYPE RANGE OF  zonta_oc_rap_r-behavior,
           END OF tY_VALUES.

    METHODS get_data IMPORTING is_values TYPE ty_values.
    " Events
    CLASS-METHODS: handle_double_click FOR EVENT double_click
    OF cl_gui_alv_grid IMPORTING e_row e_column es_row_no sender.

    CLASS-METHODS: handle_toolbar FOR EVENT toolbar OF cl_gui_alv_grid
      IMPORTING e_object e_interactive sender.

    CLASS-METHODS: handle_user_command FOR EVENT user_command
        OF cl_gui_alv_grid IMPORTING e_ucomm sender.

  PRIVATE SECTION.

    DATA: go_cc TYPE REF TO cl_gui_custom_container.

    CLASS-DATA: gt_rap_oe_hd TYPE STANDARD TABLE OF zonta_oc_rap_r.

    CLASS-DATA gt_rap_oe_pos TYPE STANDARD TABLE OF zonta_oc_rap_rs.
    CLASS-DATA: gt_rap_oe_pos_sel TYPE STANDARD TABLE OF zonta_oc_rap_rs.
    CLASS-DATA go_alv2 TYPE REF TO cl_gui_alv_grid.

    CLASS-DATA: gv_rap_rule_id TYPE zonta_oc_rap_r-rap_rule_id.

    METHODS create_alv.
    METHODS create_fcat IMPORTING iv_tabname     TYPE string
                        RETURNING VALUE(rt_fcat) TYPE lvc_t_fcat.

ENDCLASS.


CLASS lcl_rap_eo IMPLEMENTATION.

  METHOD get_data.

    SELECT *
    INTO TABLE @gt_rap_oe_hd
    FROM zonta_oc_rap_r
    WHERE behavior IN @is_values-rap_event.

    IF sy-subrc NE 0.
      RETURN.
    ENDIF.

    SELECT *
    INTO TABLE @gt_rap_oe_pos
    FROM zonta_oc_rap_rs
    FOR ALL ENTRIES IN @gt_rap_oe_hd
    WHERE rap_rule_id = @gt_rap_oe_hd-rap_rule_id.

    create_alv(  ).

  ENDMETHOD.

  METHOD create_alv.

    IF go_cc IS NOT BOUND.

      CREATE OBJECT go_cc
        EXPORTING
          parent         = cl_gui_container=>default_screen
          container_name = 'CC_1'.

      DATA(lo_splitter) = NEW cl_gui_splitter_container(
        parent                  = cl_gui_container=>default_screen
        rows                    = 2
        columns                 = 1
*  no_autodef_progid_dynnr =
*  name                    =
      ).

      DATA(lo_alv1) = NEW cl_gui_alv_grid( i_parent = lo_splitter->get_container( row    = 1  column = 1 ) ).

      go_alv2 = NEW cl_gui_alv_grid( i_parent = lo_splitter->get_container( row    = 2  column = 1 ) ).

      DATA(ls_layout) = VALUE lvc_s_layo( col_opt = abap_true sel_mode = 'A'  ).


      DATA(lt_fcat) = create_fcat( EXPORTING iv_tabname = 'ZONTA_OC_RAP_R' ).

      SET HANDLER: lcl_rap_eo=>handle_double_click   FOR lo_alv1,
                   lcl_rap_eo=>handle_user_command   FOR lo_alv1,
                   lcl_rap_eo=>handle_toolbar        FOR lo_alv1.

      lo_alv1->set_table_for_first_display(
        EXPORTING
    is_layout                     = ls_layout
        CHANGING
          it_outtab                     = gt_rap_oe_hd
    it_fieldcatalog               = lt_fcat
        EXCEPTIONS
          invalid_parameter_combination = 1
          program_error                 = 2
          too_many_lines                = 3
          OTHERS                        = 4
      ).
      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE 'I' NUMBER sy-msgno
          WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
      ENDIF.

      CLEAR lt_fcat.
      lt_fcat = create_fcat( EXPORTING iv_tabname = 'ZONTA_OC_RAP_RS' ).

      SET HANDLER: lcl_rap_eo=>handle_user_command   FOR go_alv2,
                   lcl_rap_eo=>handle_toolbar        FOR go_alv2.

      go_alv2->set_table_for_first_display(
      EXPORTING
        is_layout   = VALUE #( sel_mode = 'A' )
        CHANGING
          it_outtab                     = gt_rap_oe_pos_sel
    it_fieldcatalog               = lt_fcat
        EXCEPTIONS
          invalid_parameter_combination = 1
          program_error                 = 2
          too_many_lines                = 3
          OTHERS                        = 4
      ).
      IF sy-subrc <> 0.
        MESSAGE ID sy-msgid TYPE 'I' NUMBER sy-msgno
          WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
      ENDIF.

    ENDIF.

  ENDMETHOD.

  METHOD handle_double_click.

    FIELD-SYMBOLS: <fs_table> TYPE STANDARD TABLE.

    READ TABLE gt_rap_oe_hd ASSIGNING FIELD-SYMBOL(<fs_line>) INDEX es_row_no-row_id.
    IF sy-subrc NE 0.
      RETURN.
    ENDIF.

    IF <fs_line>-rap_rule_id IS INITIAL.
      RETURN.
    ENDIF.

    CLEAR gt_rap_oe_pos_sel.

    LOOP AT gt_rap_oe_pos INTO DATA(ls_pos) WHERE rap_rule_id = <fs_line>-rap_rule_id .

      APPEND ls_pos TO gt_rap_oe_pos_sel.

    ENDLOOP.

    DATA: ls_layout TYPE lvc_s_layo.

    go_alv2->get_frontend_layout(  IMPORTING es_layout = ls_layout ).

    ls_layout-grid_title = |{ <fs_line>-behavior } - { <fs_line>-event }|.

    go_alv2->set_frontend_layout( is_layout = ls_layout ).

    gv_rap_rule_id = <fs_line>-rap_rule_id.

    go_alv2->refresh_table_display(
*      EXPORTING
*        is_stable      =
*        i_soft_refresh =
*      EXCEPTIONS
*        finished       = 1
*        others         = 2
    ).
    IF sy-subrc <> 0.
*     MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*       WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.


  ENDMETHOD.


  METHOD create_fcat.

    DATA: lt_fcat     TYPE lvc_t_fcat.
    DATA: lr_tabdescr TYPE REF TO cl_abap_structdescr.
    DATA lv_name TYPE string.

    lr_tabdescr ?= cl_abap_structdescr=>describe_by_name( |{ iv_tabname CASE = UPPER }| ).

    DATA(lt_dfies) = cl_salv_data_descr=>read_structdescr( lr_tabdescr ).

    LOOP AT cl_salv_data_descr=>read_structdescr( lr_tabdescr ) INTO DATA(ls_dfies).

      APPEND INITIAL LINE TO lt_fcat ASSIGNING FIELD-SYMBOL(<fs_fcat>).
      MOVE-CORRESPONDING ls_dfies TO <fs_fcat>.
      <fs_fcat>-col_opt = abap_true.

      IF <fs_fcat>-datatype = 'RAW' OR <fs_fcat>-datatype = 'CLNT'.
        <fs_fcat>-tech = abap_true.
        CONTINUE.
      ENDIF.

      lv_name = SWITCH string( <fs_fcat>-fieldname
                                    WHEN 'BEHAVIOR' THEN 'Behavior RAP - Event'
                                    WHEN 'EVENT' THEN 'Event'
                                    WHEN 'OBJTYPE' THEN 'OC - Event'
                                    WHEN 'ACTIVE' THEN 'Active'
                                    WHEN 'EVENT_S' THEN 'Event to Supress'
                                    ELSE '' ).

      <fs_fcat>-coltext = CONV lvc_s_fcat-coltext( lv_name ).
      <fs_fcat>-reptext = CONV lvc_s_fcat-reptext( lv_name ).
      <fs_fcat>-scrtext_s = CONV lvc_s_fcat-scrtext_s( lv_name ).
      <fs_fcat>-scrtext_m = CONV lvc_s_fcat-scrtext_m( lv_name ).
      <fs_fcat>-scrtext_l = CONV lvc_s_fcat-scrtext_l( lv_name ).
*      <fs_fcat>-just = 'C'.

    ENDLOOP.

    rt_fcat = lt_fcat.

  ENDMETHOD.

  METHOD handle_toolbar.

    IF go_alv2 = sender.

      APPEND VALUE stb_button(
      function = 'NEW_RAPS' " Define a unique function code
      icon     = icon_create " Use an SAP icon
      butn_type = 0
      text     = 'New Supress Event' " Button text
      ) TO e_object->mt_toolbar.

    ELSE.
      APPEND VALUE stb_button(
      function = 'NEW_RAPE' " Define a unique function code
      icon     = icon_create " Use an SAP icon
      butn_type = 0
      text     = 'New RAP Event' " Button text
      ) TO e_object->mt_toolbar.

    ENDIF.

    APPEND VALUE stb_button( function = 'ACT'   icon  = icon_active_inactive butn_type = 0 text     = 'Active/Inactive' ) TO e_object->mt_toolbar.

    APPEND VALUE stb_button( butn_type = 3 ) TO e_object->mt_toolbar. " Separator

    APPEND VALUE stb_button( function = 'SAVE'   icon     = icon_system_save butn_type = 0 text     = 'Save Event' ) TO e_object->mt_toolbar.

  ENDMETHOD.

  METHOD handle_user_command.

    DATA: lt_row_no TYPE lvc_t_roid.

    FIELD-SYMBOLS: <fs_pos> TYPE zonta_oc_rap_rs,
                   <fs_hd>  TYPE zonta_oc_rap_r.

    IF go_alv2 = sender. " Supress ALV

      CASE e_ucomm.
        WHEN 'ACT'.

          sender->get_selected_rows( IMPORTING et_row_no     = lt_row_no ).

          LOOP AT lt_row_no INTO DATA(ls_row_no).
            READ TABLE gt_rap_oe_pos_sel ASSIGNING <fs_pos> INDEX ls_row_no-row_id.
            IF sy-subrc EQ 0.
*            <fs_pos>-
            ENDIF.
          ENDLOOP.

        WHEN 'SAVE'.

          IF gt_rap_oe_pos_sel IS INITIAL.
            MESSAGE 'No event to save' TYPE 'I'.
            RETURN.
          ENDIF.

          MODIFY zonta_oc_rap_rs FROM TABLE gt_rap_oe_pos_sel.
          IF sy-subrc EQ 0.
            MESSAGE 'Info save' TYPE 'I'.
          ENDIF.

        WHEN 'NEW_RAPS'.

          IF gv_rap_rule_id IS INITIAL.
            MESSAGE 'No root event select' TYPE 'I'.
            RETURN.
          ENDIF.

          DATA: lt_field TYPE TABLE OF sval.

          APPEND VALUE sval( tabname = 'ZONTA_OC_RAP_RS' fieldname = 'BEHAVIOR' field_obl = abap_true ) TO lt_field.
          APPEND VALUE sval( tabname = 'ZONTA_OC_RAP_RS' fieldname = 'EVENT_S'  field_obl = abap_true ) TO lt_field.


          "Call the popup function module
          CALL FUNCTION 'POPUP_GET_VALUES'
            EXPORTING
              popup_title     = 'Enter Supress Message'
            TABLES
              fields          = lt_field
            EXCEPTIONS
              error_in_fields = 1
              OTHERS          = 2.

          IF sy-subrc = 0.
            APPEND INITIAL LINE TO gt_rap_oe_pos_sel ASSIGNING <fs_pos>.

            LOOP AT lt_field INTO DATA(ls_field).
              ASSIGN COMPONENT ls_field-fieldname OF STRUCTURE <fs_pos> TO FIELD-SYMBOL(<fs_fld>).
              IF sy-subrc EQ 0.
                <fs_fld> = ls_field-value.
              ENDIF.
            ENDLOOP.

            TRY.
                <fs_pos>-rap_rule_id_s = cl_system_uuid=>create_uuid_x16_static( ).
              CATCH cx_uuid_error.
            ENDTRY.

            <fs_pos>-rap_rule_id =  gv_rap_rule_id.

            sender->refresh_table_display( ).

*            sender->

          ELSE.
            MESSAGE 'Popup canceled' TYPE 'I'.
          ENDIF.

      ENDCASE.

    ELSE. " ALV Central

      CASE e_ucomm.
        WHEN 'ACT'.

          sender->get_selected_rows( IMPORTING et_row_no     = lt_row_no ).

          IF lt_row_no IS INITIAL.
            MESSAGE 'No items selected.' TYPE 'W' DISPLAY LIKE 'S'.
            RETURN.
          ENDIF.

          LOOP AT lt_row_no INTO ls_row_no.
            READ TABLE gt_rap_oe_hd ASSIGNING <fs_hd> INDEX ls_row_no-row_id.
            IF sy-subrc EQ 0.
              <fs_hd>-active = SWITCH #( <fs_hd>-active WHEN abap_true THEN abap_false ELSE abap_true ).
            ENDIF.
          ENDLOOP.

          sender->refresh_table_display( ).

        WHEN 'SAVE'.

          IF gt_rap_oe_hd IS INITIAL.
            MESSAGE 'No event to save' TYPE 'W' DISPLAY LIKE 'S'.
            RETURN.
          ENDIF.

          MODIFY zonta_oc_rap_r FROM TABLE gt_rap_oe_hd.
          IF sy-subrc EQ 0.
            MESSAGE 'Info save' TYPE 'I' DISPLAY LIKE 'S'.
          ENDIF.

      ENDCASE.

    ENDIF.

  ENDMETHOD.

ENDCLASS.

DATA: lv_obname TYPE tadir-obj_name.
DATA go_rap_eo TYPE REF TO lcl_rap_eo.
DATA: gv_okcode         TYPE sy-ucomm.

SELECTION-SCREEN BEGIN OF BLOCK blq0 WITH FRAME TITLE TEXT-b00.

  PARAMETERS: rb_repo RADIOBUTTON GROUP gr1.
  PARAMETERS: rb_excel RADIOBUTTON GROUP gr1.
  PARAMETERS: rb_dele RADIOBUTTON GROUP gr1.

SELECTION-SCREEN END OF BLOCK blq0.

SELECTION-SCREEN BEGIN OF BLOCK blq1 WITH FRAME TITLE TEXT-b01.

  SELECT-OPTIONS: so_rap FOR lv_obname.

SELECTION-SCREEN END OF BLOCK blq1.

SELECTION-SCREEN BEGIN OF BLOCK blq2 WITH FRAME TITLE TEXT-b02.

  PARAMETERS: pa_file  TYPE  localfile.

SELECTION-SCREEN END OF BLOCK blq2.

SELECTION-SCREEN BEGIN OF BLOCK blq3 WITH FRAME TITLE TEXT-b03.

  PARAMETERS: pa_time  TYPE int4.

SELECTION-SCREEN END OF BLOCK blq3.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR pa_file.

  zoncl_oc_utility=>file_f4( CHANGING cv_file = pa_file ).

  INCLUDE zonre_oc_conf_rap_eo_split_o01.

START-OF-SELECTION.

  CASE abap_true.

    WHEN rb_dele.

      DATA(lo_rap_eo_m) = NEW zoncl_oc_rap_eo_mgmt( ).
      lo_rap_eo_m->delete_log( iv_time_sec = pa_time ).

    WHEN rb_excel.

      DATA gt_excel TYPE zoncl_oc_utility=>tt_tab_excel.

      IF pa_file IS INITIAL.
        MESSAGE 'You must provide a file' TYPE 'W' DISPLAY LIKE 'S'.
        RETURN.
      ELSE.

        DATA gt_excel_events TYPE zonif_oc_rap_events=>tt_rap_events.
        DATA gt_excel_events_s TYPE zonif_oc_rap_events=>tt_rap_events_s.

        APPEND INITIAL LINE TO gt_excel ASSIGNING FIELD-SYMBOL(<fs_tab>).
        <fs_tab>-supress_header = abap_true.
        <fs_tab>-Sheet_name     = 'Events'.
        GET REFERENCE OF gt_excel_events INTO <fs_tab>-any_table.
        APPEND INITIAL LINE TO gt_excel ASSIGNING <fs_tab>.
        <fs_tab>-supress_header = abap_true.
        <fs_tab>-Sheet_name     = 'Supress Event'.
        GET REFERENCE OF gt_excel_events_s INTO <fs_tab>-any_table.

        CHECK pa_file IS NOT INITIAL.

        zoncl_oc_utility=>read_excel( EXPORTING iv_file = pa_file CHANGING ct_table = gt_excel ).

        lo_rap_eo_m = NEW zoncl_oc_rap_eo_mgmt( ).

        lo_rap_eo_m->add_event( EXPORTING it_event = gt_excel_events ).
        lo_rap_eo_m->add_event_supress( EXPORTING it_event = gt_excel_events_s ).

        lo_rap_eo_m->save( ).

      ENDIF.

    WHEN rb_repo.

      CALL SCREEN 9001.

  ENDCASE.

  INCLUDE zonre_oc_conf_rap_eo_i01.
