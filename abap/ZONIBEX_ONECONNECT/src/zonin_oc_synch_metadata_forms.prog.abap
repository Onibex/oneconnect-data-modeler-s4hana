* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
**----------------------------------------------------------------------*
****INCLUDE ZONIN_OC_SYNCH_METADATA_FORMS.
**----------------------------------------------------------------------*
**&---------------------------------------------------------------------*
**& Form download_json
**&---------------------------------------------------------------------*
**& text
**&---------------------------------------------------------------------*
**&      --> LV_JSON
**&---------------------------------------------------------------------*
FORM download_json  USING    p_json.
  DATA: lv_filename TYPE string VALUE 'metadata.json',
        lv_path     TYPE string,
        lv_fullpath TYPE string,
        lt_data     TYPE STANDARD TABLE OF string.


  " 1. Convert the string into a table of lines
  SPLIT p_json AT cl_abap_char_utilities=>newline INTO TABLE lt_data.

  " 2. Save file dialog
  CALL METHOD cl_gui_frontend_services=>file_save_dialog
    EXPORTING
      default_extension = 'json'
      default_file_name = lv_filename
    CHANGING
      filename          = lv_filename
      path              = lv_path
      fullpath          = lv_fullpath.

  IF lv_fullpath IS NOT INITIAL.

    " 3. Download the file
    CALL METHOD cl_gui_frontend_services=>gui_download
      EXPORTING
        filename = lv_fullpath
        filetype = 'ASC'
      CHANGING
        data_tab = lt_data.

  ENDIF.
ENDFORM.
*-----------------------------------------------------------*
*& Form f4_domain
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM f4_domain USING p_val.
  TYPES: BEGIN OF st_domain,
           domainv     TYPE zonde_domain,
           description TYPE zonde_description,
         END OF st_domain.

  DATA: lt_ret  TYPE TABLE OF ddshretval,
        lt_data TYPE TABLE OF st_domain,
        ls_data TYPE st_domain,
        lv_dynp TYPE help_info-dynprofld.

  SELECT domainv description
    INTO TABLE lt_data
    FROM zonta_domains
     WHERE spras = sy-langu.

  CONCATENATE 'S_DOM_' p_val INTO lv_dynp.


  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield    = 'DOMAIN'
      dynpprog    = sy-repid
      dynpnr      = sy-dynnr
      dynprofield = lv_dynp
      value_org   = 'S'
    TABLES
      value_tab   = lt_data
      return_tab  = lt_ret.



ENDFORM.
*&---------------------------------------------------------------------*
*& Form do_selection_process
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM do_selection_process .

  SELECT *
     INTO TABLE gt_entities
     FROM zonta_obj_oc
     WHERE domainv IN s_dom
       AND business_proc IN s_ent.
  IF sy-subrc NE 0.
    MESSAGE e125(zon_cl_oc).
  ELSE.
    LOOP AT gt_entities INTO gs_entities.
      CLEAR gv_json.

      CREATE OBJECT go_cust
        EXPORTING
          iv_domainv       = gs_entities-domainv
          iv_business_proc = gs_entities-business_proc.

      CALL METHOD go_cust->send_json_metadata
        EXPORTING
          iv_entity = gs_entities-business_proc
          iv_domain = gs_entities-domainv
        IMPORTING
          ev_json   = gv_json.

      IF p_prev = abap_false.
        PERFORM download_json USING gv_json.
      ELSE.
        cl_demo_output=>display_json( json = gv_json ).
      ENDIF.
      FREE go_cust.
    ENDLOOP.
  ENDIF.

ENDFORM.

*&---------------------------------------------------------------------*
*& Form f4_entity
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM f4_entity USING p_val.

  TYPES: BEGIN OF st_entity,
           domainv TYPE zonde_domain,
           entity  TYPE zonde_process,
         END OF st_entity.

  DATA: lt_ret  TYPE TABLE OF ddshretval,
        lt_data TYPE TABLE OF st_entity,
        ls_data TYPE st_entity,
        lv_dynp TYPE help_info-dynprofld.

  SELECT domainv business_proc AS entity
    INTO TABLE lt_data
    FROM zonta_obj_oc
     WHERE domainv IN s_dom.

  CONCATENATE 'S_ENT_' p_val INTO lv_dynp.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield    = 'BUSINESS_PROC'
      dynpprog    = sy-repid
      dynpnr      = sy-dynnr
      dynprofield = lv_dynp
      value_org   = 'S'
    TABLES
      value_tab   = lt_data
      return_tab  = lt_ret.


ENDFORM.

*&---------------------------------------------------------------------*
*& Form open_file
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM open_file .

  CALL FUNCTION 'F4_FILENAME'
    EXPORTING
      field_name = 'P_FILE'
    IMPORTING
      file_name  = gv_file.
ENDFORM.
