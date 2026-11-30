* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
class ZONCL_OC_EXT_PROCESS definition
  public
  final
  create public .

public section.

  methods ADD_METADATA
    importing
      !IV_METADATA type ZONST_METADATA optional .
  methods ADD_DATA
    importing
      !IV_DATA type ZONST_METADATA optional .
  methods ADD_JSON_DATA
    importing
      !IV_JSON_DATA type ref to ZONCL_EXT_JSON_DOC optional .
  methods ADD_EXTRADATA
    importing
      !IV_DATA_LAKE type ZONTA_DATA_LAKE optional
      !I_KEY type ZONEC_TT_KEY optional .
  methods PREPARE_AND_SEND_JSON
    importing
      !I_PARAMETERS type ZONST_PARAMETERS
      !I_CONF type ZONTA_CUST_DL .
  methods SEND_JSON_WITH_LOG
    importing
      !I_CONF type ZONTA_CUST_DL
      !I_DEST type RFCDEST
      !I_ALIAS type BOOLEAN
    changing
      !E_SIZE type ZONDE_NUM30
      !E_RECORDS type ZONDE_NUM30 .
  methods GET_SIZE
    exporting
      !E_SIZE type ZONDE_NUM30
      !E_RECORDS type ZONDE_NUM30 .
  methods GET_RETURN
    returning
      value(E_RETURN) type ZONTT_BAPIRET2_T .
  methods SAVE_LOG
    importing
      value(I_CONF) type ZONTA_CUST_DL optional
      !I_LOG type CHAR1 optional
    changing
      value(E_RETURN) type ZONTT_BAPIRET2_T .
  methods UPDATE_SLG1_LOG
    importing
      !IT_RET type ZONTT_BAPIRET2_T optional
      !IT_LOG_EXT type ZONTT_LOG_EXT optional
      !IS_LOG type BAL_S_LOG optional .
protected section.
private section.

  data GS_DATA type ZONST_METADATA .
  data GS_DATA_LAKE type ZONTA_DATA_LAKE .
  data GS_KEY type ZONEC_TY_KEY .
  data GS_METADATA type ZONST_METADATA .
  data GT_DATA type ZONTT_METADATA .
  data GT_KEY type ZONEC_TT_KEY .
  data GT_LOG_EXT type ZONTT_LOG_EXT .
  data GT_METADATA type ZONTT_METADATA .
  data GT_RETURN type ZONTT_BAPIRET2_T .
  data GV_CHANGE type BOOLEAN .
  data GV_DELETION type BOOLEAN .
  data GV_RECORDS type ZONDE_NUM30 .
  data GV_SIZE type ZONDE_NUM30 .
  data JSON_DATA type ref to ZONCL_EXT_JSON_DOC .
  data JSON_DOC type ref to ZONCL_EXT_JSON_DOC .
ENDCLASS.



CLASS ZONCL_OC_EXT_PROCESS IMPLEMENTATION.


  method ADD_DATA.
        gs_data = iv_data.
  endmethod.


  METHOD add_extradata.
    gt_key = i_key[].
    gs_data_lake = iv_data_lake.
  ENDMETHOD.


  METHOD add_json_data.
    CREATE OBJECT json_data.
    json_data = iv_json_data.
  ENDMETHOD.


  method ADD_METADATA.
        gs_metadata = iv_metadata.
  endmethod.


  METHOD get_return.
    e_return = gt_return[].
  ENDMETHOD.


  METHOD get_size.
    e_size = gv_size.
    e_records = gv_records.

    CLEAR gv_size.
    CLEAR gv_records.
  ENDMETHOD.


  METHOD prepare_and_send_json.
    DATA: ls_data    TYPE string,
          ls_datas   TYPE zonst_data,
          lv_size    TYPE zonde_num30,
          lv_records TYPE zonde_num30.

    ls_datas-data   = json_data->get_json( ).
    IF gs_metadata-metadata IS NOT INITIAL AND ls_datas-data IS NOT INITIAL.
      APPEND gs_metadata TO gt_metadata.
      CLEAR  gs_data.
      APPEND ls_datas-data TO gs_data-data[].
      APPEND gs_data TO gt_data.
    ENDIF.

* Send the json
    CLEAR: lv_size, lv_records.
    CALL METHOD me->send_json_with_log
      EXPORTING
        i_conf    = i_conf
        i_dest    = i_parameters-p_dest
        i_alias   = i_parameters-p_alias
      CHANGING
        e_size    = lv_size
        e_records = lv_records.

    gv_size    = gv_size + lv_size.
    gv_records = gv_records + lv_records.

    CLEAR gs_metadata-data.
    CLEAR gt_metadata[].
    CLEAR gt_data[].
    FREE json_data.
    FREE json_doc.
  ENDMETHOD.


  METHOD save_log.
    DATA:  ls_log     TYPE  bal_s_log.

    ls_log-object     = zonec_onec.
    ls_log-subobject  = i_conf-proceso.
    ls_log-aluser     = sy-uname.
    ls_log-alprog     = sy-cprog.


* Set up the expiration date according with the customizing
    IF i_conf-expiration_log NE 0.
*      ls_log-aldate_del = cl_abap_context_info=>get_system_date( ) + i_conf-expiration_log.
      ls_log-aldate_del = sy-datum + i_conf-expiration_log.
      ls_log-del_before = zonec_x.
    ENDIF.

    CASE i_log.
      WHEN zonec_e.
* send just error log
        DELETE e_return  WHERE type NE zonec_error.
        DELETE gt_log_ext WHERE type NE zonec_error.
      WHEN zonec_a.
* send all logs
      WHEN zonec_n.
* Do not send any log
        CLEAR e_return[].
    ENDCASE.

    IF lines( e_return ) > 0.
      CALL METHOD me->update_slg1_log
        EXPORTING
          it_ret     = e_return[]
          is_log     = ls_log
          it_log_ext = gt_log_ext[].
      CLEAR e_return[].
    ENDIF.
    CLEAR gt_log_ext[].

  ENDMETHOD.                                             "#EC CI_VALPAR


  METHOD send_json_with_log.
    DATA: ls_return   TYPE zonst_bapiret2,
          lv_response TYPE string,
          lv_return   TYPE string,
          lv_ret      TYPE i,
          json_doc    TYPE REF TO zoncl_ext_json_doc,
          lv_size     TYPE i,
          ls_context  TYPE zonst_log_ext,
          lv_key      TYPE string,
          ls_log_ext  TYPE zonst_log_ext.


    IF lines( gt_data ) = 0.
      LOOP AT gt_key INTO gs_key.
        ls_return-type   = zonec_warning.
        ls_return-id     = zonec_zon_cl_dl.
        ls_return-number = '001'.
        ls_return-message_v1 = gs_data_lake-tabname.
        ls_return-message_v2 = gs_key-key.
        APPEND ls_return TO gt_return.

        ls_log_ext-process     = i_conf-proceso.
        ls_log_ext-cdobjcl     = i_conf-cdobjcl.
        ls_log_ext-mestyp      = i_conf-mestyp.
        ls_log_ext-tabname     = gs_data_lake-tabname.
        ls_log_ext-key         = gs_key-key.
        ls_log_ext-type        = ls_return-type.
        ls_log_ext-id          = ls_return-id.
        ls_log_ext-number      = ls_return-number.
        ls_log_ext-message     = ls_return-message.
        ls_log_ext-message_v1  = ls_return-message_v1.
        ls_log_ext-message_v2  = ls_return-message_v2.
        ls_log_ext-message_v3  = ls_return-message_v3.
        APPEND ls_log_ext TO gt_log_ext.

      ENDLOOP.
    ELSE.
      json_doc =  zoncl_ext_json_doc=>create_with_data( gt_metadata ).
      IF gs_data_lake-synch = zonec_guion OR
         gs_data_lake-last_update > gs_data_lake-last_synch.
        gv_change = zonec_x.
*        gs_data_lake-last_synch = cl_abap_context_info=>get_system_date( ).
        gs_data_lake-last_synch = sy-datum.
        gs_data_lake-synch = zonec_x.
      ELSE.
        CLEAR gv_change.
      ENDIF.

      json_doc->reformat_data( EXPORTING i_change = gv_change i_deletion = gv_deletion CHANGING i_metadata = gt_metadata[] i_data = gt_data[] ).
      lv_size = json_doc->get_json_size( ).
      IF lv_size < 9000000.
        CLEAR lv_key.
        LOOP AT gt_key INTO gs_key.
          CONCATENATE lv_key gs_key-key INTO lv_key SEPARATED BY space.
        ENDLOOP.

        IF i_alias = abap_true.
          SELECT  SINGLE alias_name
            FROM  zonta_dl_alias
            WHERE tabname = @gs_data_lake-tabname
            INTO @DATA(lv_table).
          IF sy-subrc NE 0.
            lv_table = gs_data_lake-tabname.
          ENDIF.
        ELSE.
          lv_table = gs_data_lake-tabname.
        ENDIF.

        CALL METHOD json_doc->send_json_http_con
          EXPORTING
            i_dest     = i_dest
          IMPORTING
            e_return   = lv_return
            e_size     = e_size
            e_records  = e_records
          RECEIVING
            e_response = lv_response.

        lv_ret = lv_return.
        LOOP AT gt_key INTO gs_key.
          IF lv_response CS 'errorCode":0' OR lv_ret = 201.
            ls_return-type       = zonec_succ.
            ls_return-id         = zonec_zon_cl_dl.
            ls_return-number     = '002'.
            e_records            = 1.
          ELSE.
            ls_return-type       = zonec_error.
            ls_return-id         = zonec_zon_cl_dl.
            ls_return-number     = '000'.
            ls_return-message    = lv_response.
            ls_return-message_v3 = lv_response.
            CLEAR e_size.
            CLEAR e_records.
          ENDIF.
          ls_return-message_v1 = lv_table.
          ls_return-message_v2 = gs_key-key.
          APPEND ls_return TO gt_return.

          ls_log_ext-process     = i_conf-proceso.
          ls_log_ext-cdobjcl     = i_conf-cdobjcl.
          ls_log_ext-mestyp      = i_conf-mestyp.
          ls_log_ext-tabname     = gs_data_lake-tabname.
          ls_log_ext-key         = gs_key-key.
          ls_log_ext-type        = ls_return-type.
          ls_log_ext-id          = ls_return-id.
          ls_log_ext-number      = ls_return-number.
          ls_log_ext-message     = ls_return-message.
          ls_log_ext-message_v1  = ls_return-message_v1.
          ls_log_ext-message_v2  = ls_return-message_v2.
          ls_log_ext-message_v3  = ls_return-message_v3.
          APPEND ls_log_ext TO gt_log_ext.
        ENDLOOP.

        IF gv_change = zonec_x.
          UPDATE zonta_data_lake FROM @gs_data_lake.
          COMMIT WORK.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDMETHOD.


  METHOD update_slg1_log.
    DATA: li_log_handle TYPE  bal_t_logh,
          ls_log_handle TYPE  balloghndl,
          ls_msg        TYPE  bal_s_msg,
          lv_message    TYPE  string,
          lv_text       TYPE  char128,
          ls_log_extu   TYPE  zonst_log_extu.


***Open Log
    CALL FUNCTION 'BAL_LOG_CREATE'
      EXPORTING
        i_s_log                 = is_log
      IMPORTING
        e_log_handle            = ls_log_handle
      EXCEPTIONS
        log_header_inconsistent = 1
        OTHERS                  = 2.

    IF sy-subrc EQ 0.

***Create message
      LOOP AT it_log_ext INTO DATA(ls_log_ext).

        CALL FUNCTION 'FORMAT_MESSAGE' ##FM_SUBRC_OK
          EXPORTING
            id        = ls_log_ext-id
            lang      = sy-langu
            no        = ls_log_ext-number
            v1        = ls_log_ext-message_v1
            v2        = ls_log_ext-message_v2
            v3        = ls_log_ext-message_v3
          IMPORTING
            msg       = lv_message
          EXCEPTIONS
            not_found = 1
            OTHERS    = 2.

        lv_text = lv_message.
        CLEAR ls_msg.
        ls_msg-msgty     = ls_log_ext-type.
        ls_msg-msgid     = ls_log_ext-id.
        ls_msg-msgno     = ls_log_ext-number.
        ls_msg-msgv1     = ls_log_ext-message_v1.
        ls_msg-msgv2     = ls_log_ext-message_v2.
        ls_msg-probclass = 2.

* Add message context
        MOVE-CORRESPONDING ls_log_ext TO ls_log_extu.
        ls_log_extu-comments   = ls_log_ext-message.
        ls_msg-context-value   = ls_log_extu.
        ls_msg-context-tabname = 'ZONST_LOG_EXTU'.


        CALL FUNCTION 'BAL_LOG_MSG_ADD' ##FM_SUBRC_OK
          EXPORTING
            i_log_handle     = ls_log_handle
            i_s_msg          = ls_msg
          EXCEPTIONS
            log_not_found    = 1
            msg_inconsistent = 2
            log_is_full      = 3
            OTHERS           = 4.

        INSERT ls_log_handle INTO TABLE li_log_handle.
      ENDLOOP.


      CALL FUNCTION 'BAL_DB_SAVE'
        EXPORTING
          i_client         = sy-mandt
          i_save_all       = abap_true
          i_t_log_handle   = li_log_handle
        EXCEPTIONS
          log_not_found    = 1
          save_not_allowed = 2
          numbering_error  = 3
          OTHERS           = 4.

      IF sy-subrc EQ 0.
        CLEAR: li_log_handle[].
      ENDIF.
    ENDIF.

  ENDMETHOD.
ENDCLASS.
