class ZONCL_EXT_JSON_DOC definition
  public
  create public .

public section.
  type-pools ABAP .

  types TY_ALIAS_TABLE type ZONTA_TT_ALIAS .

  data DATA type ZJSON_KEY_VALUE_T .
  data DATA_T type STRING_TABLE .
  data ALIAS type ZONTA_DL_COLUMNS .

  class-methods CREATE
    returning
      value(JSON_DOCUMENT) type ref to ZONCL_EXT_JSON_DOC .
  class-methods CREATE_WITH_JSON
    importing
      !JSON type STRING
      !DATE_FORMAT type CHAR10 optional
    returning
      value(JSON_DOCUMENT) type ref to ZONCL_EXT_JSON_DOC.
  class-methods CREATE_WITH_DATA_ALIAS
    importing
      !DATA type ANY
      !SUPPRESS_ITAB type BOOLEAN optional
      !DATE_FORMAT type CHAR10 optional
      !ALIAS type TY_ALIAS_TABLE
      !TABLE type TABNAME optional
    returning
      value(JSON_DOCUMENT) type ref to ZONCL_EXT_JSON_DOC .
  class-methods CREATE_WITH_DATA
    importing
      !DATA type ANY
      !SUPPRESS_ITAB type BOOLEAN optional
      !DATE_FORMAT type CHAR10 optional
    returning
      value(JSON_DOCUMENT) type ref to ZONCL_EXT_JSON_DOC .
  class-methods GET_VERSION
    returning
      value(VERSION) type STRING .
  methods SET_JSON
    importing
      !JSON type STRING
      !DATE_FORMAT type CHAR10 optional .
  methods GET_JSON
    returning
      value(JSON) type STRING .
  methods GET_JSON_LARGE
    exporting
      !JSON type STRING .
  methods SET_DATA_ALIAS
    importing
      !DATA type ANY
      !SUPPRESS_ITAB type BOOLEAN optional
      !DATE_FORMAT type CHAR10 optional
      !ALIAS type TY_ALIAS_TABLE optional .
  methods SET_DATA
    importing
      !DATA type ANY
      !SUPPRESS_ITAB type BOOLEAN optional
      !DATE_FORMAT type CHAR10 optional .
  methods GET_DATA
    importing
      !JSON type STRING optional
    exporting
      !DATA type ANY .
  methods APPEND_DATA
    importing
      !DATA type ANY
      !IV_NAME type STRING .
  methods GET_NEXT
    returning
      value(DATA_FOUND) type BOOLEAN .
  methods RESET_CURSOR .
  methods GET_VALUE
    importing
      !KEY type STRING
    returning
      value(VALUE) type STRING .
  methods GET_VALUE_INT
    importing
      !KEY type STRING
    returning
      value(VALUE) type I .
  methods DUMPS
    importing
      !JSON type STRING optional
      !CURRENT_INTEND type I optional
    exporting
      !RESULT type STRING_TABLE .
  methods SET_SUPPRESS_ITAB
    importing
      !SUPPRESS_ITAB type BOOLEAN .
  methods SET_DATE_FORMAT
    importing
      !DATE_FORMAT type CHAR10 .
  methods SET_NAMESPACE_CONVERSION
    importing
      !NAMESPACE_1_SLASH_REPLACE type C
      !NAMESPACE_2_SLASH_REPLACE type C .
  methods SEND_JSON_HTTP_CON
    importing
      !I_DEST type RFCDEST
    exporting
      !E_RETURN type STRING
      !E_SIZE type ZONDE_NUM30
      !E_RECORDS type ZONDE_NUM30
    returning
      value(E_RESPONSE) type STRING .
  methods SEND_JSON
    exporting
      !E_RETURN type STRING
    returning
      value(E_RESPONSE) type STRING .
  methods GET_JSON_SIZE
    returning
      value(SIZE) type INTEGER .
  methods REFORMAT_DATA
    importing
      !I_CHANGE type BOOLEAN optional
      !I_DELETION type BOOLEAN optional
    changing
      !I_METADATA type ZONTT_METADATA
      !I_DATA type ZONTT_METADATA .
  methods CHECK_CONNECTION
    importing
      !I_DEST type RFCDEST optional
    exporting
      !E_RETURN type STRING
      !E_MESSAGE type STRING .
protected section.
private section.

  constants CO_VERSION type STRING value '0.2.13' ##NO_TEXT.
  data JSON type STRING .
  data ARRAY_CURSOR type I .
  data SUPPRESS_ITAB type BOOLEAN .
  data DATE_FORMAT type CHAR10 .
  data NAMESPACE_REPLACE_PATTERN type STRING .
  data GV_JSON type STRING .
  class-data TABLE_NAME type TABNAME .

  class-methods COPYRIGHT  ##RELAX.
  methods PARSE
    importing
      !JSON type STRING optional .
  methods PARSE_OBJECT .
  methods PARSE_ARRAY .
  methods GET_OFFSET_CLOSE
    importing
      !JSON type STRING
      !OFFSET_OPEN type I default 0
    returning
      value(OFFSET_CLOSE) type I .
  methods ESCAPECHAR
    importing
      !JSON type STRING
      !OFFSET type I
    changing
      !MATCH_RESULT type MATCH_RESULT_TAB .
  methods ADD_DATA_ALIAS
    importing
      !DATA type ANY
      !ALIAS type TY_ALIAS_TABLE .
  methods ADD_DATA
    importing
      !DATA type ANY .
  methods ADD_TABLE_ALIAS
    importing
      !TABLE type ANY TABLE
      value(ALIAS) type TY_ALIAS_TABLE .
  methods ADD_TABLE
    importing
      !TABLE type ANY TABLE .
  methods ADD_STRU_ALIAS
    importing
      !LINE type ANY
      value(ALIAS) type TY_ALIAS_TABLE .
  methods ADD_STRU
    importing
      !LINE type ANY .
  methods ADD_STRING
    importing
      !STRING type ANY .
  methods ADD_XSTRING
    importing
      !XSTRING type ANY .
  methods ADD_NUMBER
    importing
      !NUMBER type ANY .
  methods ADD_DATE
    importing
      !DATE type D .
  methods ADD_TIME
    importing
      !TIME type T .
  methods GET_STRU
    changing
      !LINE type ANY .
  methods GET_TABLE
    changing
      !TABLE type ANY TABLE .
  methods FORMAT_DATE
    importing
      !DATE type D
    returning
      value(DATE_FORMATTED) type CHAR10 .
  methods REPLACE_NAMESPACE
    changing
      !KEY type ABAP_COMPNAME .
ENDCLASS.



CLASS ZONCL_EXT_JSON_DOC IMPLEMENTATION.


method ADD_DATA.

    DATA: data_descr TYPE REF TO cl_abap_datadescr.

    data_descr ?= cl_abap_typedescr=>describe_by_data( data ).

    CASE data_descr->type_kind.
      WHEN data_descr->typekind_table.       "table

        add_table( data ).

      WHEN data_descr->typekind_struct1     "flat strcuture
      OR   data_descr->typekind_struct2.     "deep strcuture

        add_stru( data ).

      WHEN data_descr->typekind_char
      OR   data_descr->typekind_string
      OR   data_descr->typekind_clike
      OR   data_descr->typekind_csequence
      OR   'F'
      OR   'X'
      OR   'e'.

        add_string( data ).

      WHEN data_descr->typekind_int
      OR   data_descr->typekind_int1
      OR   data_descr->typekind_int2
      OR   data_descr->typekind_packed
      OR   data_descr->typekind_int8          "INT8
      OR   data_descr->typekind_num .         "charlike incl. NUMC.
                "Flotante

        add_number( data ).

      WHEN data_descr->typekind_date.

        add_date( data ).

      WHEN data_descr->typekind_time.

        add_time( data ).

      WHEN data_descr->typekind_xstring.

        add_xstring( data ).

      WHEN data_descr->typekind_dref.
        FIELD-SYMBOLS <any> TYPE data.
        ASSIGN data->* TO <any>.
        add_data( <any> ).

*    WHEN data_descr->typekind_hex.
*    WHEN data_descr->typekind_float.
*    WHEN data_descr->typekind_w.
*    WHEN data_descr->typekind_oref.
*    WHEN data_descr->typekind_class.
*    WHEN data_descr->typekind_intf.
*    WHEN data_descr->typekind_any.
*    WHEN data_descr->typekind_data.
*    WHEN data_descr->typekind_simple.
*    WHEN data_descr->typekind_xsequence.
*    WHEN data_descr->typekind_numeric.
*    WHEN data_descr->typekind_table.
*    WHEN data_descr->typekind_iref.

*    WHEN OTHERS.

    ENDCASE.

endmethod.


METHOD ADD_DATA_ALIAS.

  DATA: data_descr TYPE REF TO cl_abap_datadescr.

  data_descr ?= cl_abap_typedescr=>describe_by_data( data ).

  CASE data_descr->type_kind.
    WHEN data_descr->typekind_table.       "table

*      add_table( data ).
      CALL METHOD me->add_table_alias
        EXPORTING
          table = data
          alias = alias[].


    WHEN data_descr->typekind_struct1     "flat strcuture
    OR   data_descr->typekind_struct2.     "deep strcuture

*        add_stru( data ).
      CALL METHOD me->add_stru_alias
        EXPORTING
          line  = data
          alias = alias[].


    WHEN data_descr->typekind_char
    OR   data_descr->typekind_string
    OR   data_descr->typekind_clike
    OR   data_descr->typekind_csequence
    OR   'F'
    OR   'X'
    OR   'e'.

      add_string( data ).

    WHEN data_descr->typekind_int
    OR   data_descr->typekind_int1
    OR   data_descr->typekind_int2
    OR   data_descr->typekind_packed
    OR   data_descr->typekind_int8          "INT8
    OR   data_descr->typekind_num .         "charlike incl. NUMC.
      "Flotante

      add_number( data ).

    WHEN data_descr->typekind_date.

      add_date( data ).

    WHEN data_descr->typekind_time.

      add_time( data ).

    WHEN data_descr->typekind_xstring.

      add_xstring( data ).

    WHEN data_descr->typekind_dref.
      FIELD-SYMBOLS <any> TYPE data.
      ASSIGN data->* TO <any>.
      add_data( <any> ).

*    WHEN data_descr->typekind_hex.
*    WHEN data_descr->typekind_float.
*    WHEN data_descr->typekind_w.
*    WHEN data_descr->typekind_oref.
*    WHEN data_descr->typekind_class.
*    WHEN data_descr->typekind_intf.
*    WHEN data_descr->typekind_any.
*    WHEN data_descr->typekind_data.
*    WHEN data_descr->typekind_simple.
*    WHEN data_descr->typekind_xsequence.
*    WHEN data_descr->typekind_numeric.
*    WHEN data_descr->typekind_table.
*    WHEN data_descr->typekind_iref.

*    WHEN OTHERS.

  ENDCASE.

ENDMETHOD.


method ADD_DATE.

    DATA: lv_date_c TYPE c LENGTH 10.

    lv_date_c = format_date( date ).

    CONCATENATE
      json
      '"'
      lv_date_c
      '"'
    INTO json.

endmethod.


method ADD_NUMBER.

  data: lv_num_c type c length 40.
  data: lv_num_s type c length 40.

  lv_num_c = number.

  "*--- sign on the left ---*
  if lv_num_c cs '-'.
    shift lv_num_c right up to '-'.
    shift lv_num_c circular right.
  endif.

  "*--- store NUMC without leading zero (sapcodexch #issue 17) ---*
  shift lv_num_c left deleting leading '0'.

  "*--- if all numbers are deleted, set lv_num_c to zero
  if lv_num_c is initial.
    lv_num_c = '0'.
  endif.


  condense lv_num_c no-gaps.

  if lv_num_c+0(1) eq '*'.
    replace '*' with space into lv_num_c.
    condense lv_num_c no-gaps.
    clear:lv_num_s.
    lv_num_s = lv_num_c+0(16).
    CLEAR:lv_num_c.
    concatenate  '"' lv_num_s '"' into lv_num_c.
  endif.


  concatenate
    json
    lv_num_c
  into json.

endmethod.


method ADD_STRING.

    DATA: lv_string TYPE string.

    "*--- JSON conform conversion ---*
    "*--- sapcodexch issue #4 ---*
    lv_string = string.   "convert to string
*    lv_string = cl_http_utility=>if_http_utility~escape_javascript( lv_string ).

    "*--- don't escape single quotes ---*
    "*--- sapcodexch issue #11 ---*
    REPLACE ALL OCCURRENCES OF '\''' IN lv_string WITH ''''.
    REPLACE ALL OCCURRENCES OF '\'   IN lv_string WITH '\\'.
    REPLACE ALL OCCURRENCES OF '/'   IN lv_string WITH '\/'.
    REPLACE ALL OCCURRENCES OF '"'   IN lv_string WITH '\"'.

    REPLACE ALL OCCURRENCES OF '['  IN  lv_string WITH '\['.
    REPLACE ALL OCCURRENCES OF ']'  IN  lv_string WITH '\]'.
    REPLACE ALL OCCURRENCES OF '{'  IN  lv_string WITH '\{'.
    REPLACE ALL OCCURRENCES OF '}'  IN  lv_string WITH '\}'.


    CONCATENATE
      json
      '"'
      lv_string
      '"'
    INTO json.

endmethod.


method ADD_STRU.

    DATA: stru_descr   TYPE REF TO cl_abap_structdescr
        , lv_tabix     TYPE sy-tabix
        , comp_name    TYPE abap_compname
        .

    FIELD-SYMBOLS: <value> TYPE any
                 , <component> TYPE abap_compdescr
                 .

    DATA lv_parameter_id TYPE string.

    stru_descr ?= cl_abap_typedescr=>describe_by_data( line ).

    CONCATENATE
      json
      '{'
    INTO json.

    LOOP AT stru_descr->components
      ASSIGNING <component>.

      lv_tabix = sy-tabix.

      ASSIGN COMPONENT <component>-name OF STRUCTURE line TO <value>.

      comp_name = <component>-name.
      TRANSLATE comp_name TO LOWER CASE.

      replace_namespace( CHANGING key = comp_name ).

      IF comp_name = 'parameter_id'.
*      lv_parameter_id = |{ <value> }|.   ">= 7.02
        lv_parameter_id = <value>.                            "<= 7.01
      ELSEIF comp_name = 'data'.
        comp_name = lv_parameter_id.
      ENDIF.

      CONCATENATE
        json
        '"'
        comp_name
        '" :'
      INTO json.

      add_data( <value> ).

      IF lv_tabix <> lines( stru_descr->components ).
        CONCATENATE
          json
          ','
        INTO json.
      ENDIF.

    ENDLOOP.

    CONCATENATE
      json
      '}'
    INTO json.

endmethod.


METHOD ADD_STRU_ALIAS.

  DATA: stru_descr   TYPE REF TO cl_abap_structdescr
      , lv_tabix     TYPE sy-tabix
      , comp_name    TYPE abap_compname
      , comp_name_up TYPE abap_compname
      .

  FIELD-SYMBOLS: <value> TYPE any
               , <component> TYPE abap_compdescr
               .

  DATA lv_parameter_id TYPE string.

  stru_descr ?= cl_abap_typedescr=>describe_by_data( line ).

  CONCATENATE
    json
    '{'
  INTO json.

  SORT alias BY tabname fldname alias_fldname.
  LOOP AT stru_descr->components
    ASSIGNING <component>.

    lv_tabix = sy-tabix.

    ASSIGN COMPONENT <component>-name OF STRUCTURE line TO <value>.

    comp_name = <component>-name.
    TRANSLATE comp_name TO LOWER CASE.

    replace_namespace( CHANGING key = comp_name ).

    IF comp_name = 'parameter_id'.
*      lv_parameter_id = |{ <value> }|.   ">= 7.02
      lv_parameter_id = <value>.                            "<= 7.01
    ELSEIF comp_name = 'data'.
      comp_name = lv_parameter_id.
    ENDIF.

    comp_name_up = comp_name.
    TRANSLATE comp_name_up TO UPPER CASE.
    READ TABLE alias INTO DATA(ls_alias) WITH KEY tabname = table_name
                                                  fldname = comp_name_up BINARY SEARCH.
    IF sy-subrc = 0 AND ls_alias-alias_fldname IS NOT INITIAL.
      comp_name = ls_alias-alias_fldname.
      TRANSLATE comp_name TO LOWER CASE.
    ELSE.
      comp_name = ls_alias-fldname.
      TRANSLATE comp_name TO LOWER CASE.
    ENDIF.

    CONCATENATE
      json
      '"'
      comp_name
      '" :'
    INTO json.

    add_data( <value> ).

    IF lv_tabix <> lines( stru_descr->components ).
      CONCATENATE
        json
        ','
      INTO json.
    ENDIF.

  ENDLOOP.

  CONCATENATE
    json
    '}'
  INTO json.

ENDMETHOD.


method ADD_TABLE.

    DATA: lv_tabix TYPE sytabix.
    FIELD-SYMBOLS: <line> TYPE any.

    DATA lv_end TYPE boolean.

    IF strlen( json ) > 3
    OR suppress_itab = abap_true. "sapcodexch issue #13
      CONCATENATE
        json
        ' ['
      INTO json.
    ELSE.
      lv_end = abap_true.
      CONCATENATE
        json
        '{ "itab" : ['
*        '{ "oneconnect" : ['
      INTO json ##NO_TEXT.
    ENDIF.

    LOOP AT table
      ASSIGNING <line>.

      lv_tabix = sy-tabix.

      add_data( <line> ).

      IF lv_tabix <> lines( table ).
        CONCATENATE
          json
          ','
        INTO json.
      ENDIF.

    ENDLOOP.

    IF lv_end = abap_true.
      CONCATENATE
        json
        '] }'
      INTO json.
    ELSE.
      CONCATENATE
        json
        ']'
      INTO json.
    ENDIF.
endmethod.


METHOD ADD_TABLE_ALIAS.

  DATA: lv_tabix TYPE sytabix.
  FIELD-SYMBOLS: <line> TYPE any.

  DATA lv_end TYPE boolean.

  IF strlen( json ) > 3
  OR suppress_itab = abap_true. "sapcodexch issue #13
    CONCATENATE
      json
      ' ['
    INTO json.
  ELSE.
    lv_end = abap_true.
    CONCATENATE
      json
      '{ "itab" : ['
    INTO json ##NO_TEXT.
  ENDIF.

  LOOP AT table
    ASSIGNING <line>.

    lv_tabix = sy-tabix.

*      add_data( <line> ).
    CALL METHOD me->add_data_alias
      EXPORTING
        data  = <line>
        alias = alias[].


    IF lv_tabix <> lines( table ).
      CONCATENATE
        json
        ','
      INTO json.
    ENDIF.

  ENDLOOP.

  IF lv_end = abap_true.
    CONCATENATE
      json
      '] }'
    INTO json.
  ELSE.
    CONCATENATE
      json
      ']'
    INTO json.
  ENDIF.
ENDMETHOD.


method ADD_TIME.

    DATA: lv_time_c TYPE c LENGTH 8.

    CONCATENATE
      time(2)
      ':'
      time+2(2)
      ':'
      time+4(2)
    INTO lv_time_c.

    CONCATENATE
      json
      '"'
      lv_time_c
      '"'
    INTO json.

endmethod.


method ADD_XSTRING.

    DATA: lv_string TYPE string.

*  lv_string = cl_http_utility=>encode_x_base64( xstring ) .  ">= 7.02

    "*--- <= 7.01 ---*
    DATA: c_last_error TYPE i.
    DATA: ihttp_scid_base64_escape_x TYPE i VALUE 86.

    SYSTEM-CALL ict
      DID
        ihttp_scid_base64_escape_x
      PARAMETERS
        xstring                            " >
        lv_string                          " <
        c_last_error.                      " < return code

    CONCATENATE
      json
      '"'
      lv_string
      '"'
    INTO json.

endmethod.


method APPEND_DATA.

    IF json IS INITIAL.
*    json =  | "{ iv_name }":|.                             ">= 7.02

      CONCATENATE                                             "<= 7.01
        '"'
        iv_name
        '":'
      INTO json.

    ELSE.
*    json = json && |, "{ iv_name }":|.                     ">= 7.02

      CONCATENATE                                             "<= 7.01
        json
        ', "'
        iv_name
        '":'
      INTO json.

    ENDIF.

    add_data( data ).

endmethod.


  METHOD CHECK_CONNECTION.

    CONSTANTS: c_error TYPE string VALUE 'ERROR'.
    SET EXTENDED CHECK OFF.
    DATA: client TYPE REF TO if_http_client.
    DATA: cclient TYPE REF TO if_http_client.
    DATA: dummy TYPE string,
          subrc TYPE sysubrc.
    DATA: dest TYPE rfcdest.
    DATA:
      protocol(8)   TYPE c VALUE 'HTTP/1.0',
      path(128)     TYPE c,
      mandant       TYPE symandt,      " default sy-mandt,
      username      TYPE syuname,     " default sy-uname,
      password(128) TYPE c,
      langu         TYPE sylangu,
      listen        TYPE c VALUE space,
      scheme        TYPE i VALUE 1.

    DATA: host_str    TYPE string,
          service_str TYPE string.
    DATA:  ncolor TYPE i VALUE 4.
    DATA : tx TYPE f, ta TYPE i, te TYPE i.
    DATA : mintime TYPE f VALUE 1000000000.
    DATA : t(10) TYPE p.
    DATA : l_is_ws_dest TYPE abap_bool VALUE abap_false.

    IF NOT i_dest IS INITIAL.
      dest = i_dest.
    ELSE.
      SELECT SINGLE low INTO @DATA(lv_low) ##WARN_OK
        FROM zonta_dl_param
        WHERE name = 'RFC_DESTINATION'.

      dest = lv_low.
    ENDIF.

    GET RUN TIME FIELD ta.
    CALL METHOD cl_http_client=>create_by_destination
      EXPORTING
        destination              = dest
      IMPORTING
        client                   = client
      EXCEPTIONS
        destination_not_found    = 1
        internal_error           = 2
        argument_not_found       = 3
        destination_no_authority = 4
        plugin_not_active        = 5
        OTHERS                   = 6.
    IF sy-subrc <> 0.
      CASE sy-subrc.
        WHEN 3.
          e_return  = c_error.
          e_message = 'Create failed: Argument not found'(e01).
        WHEN 4.
          e_return  = c_error.
          e_message = 'Create failed: destination no authority'(e02).
        WHEN 5.
          e_return  = c_error.
          e_message = 'Create failed: plugin not active'(e03).
        WHEN OTHERS.
          e_return  = c_error.
          e_message = 'Create failed'(e05).
      ENDCASE.
      RETURN.
    ENDIF.

    IF NOT username IS INITIAL AND
       NOT password IS INITIAL.

      DATA: password_str TYPE string.
      password_str = password.
      DATA: lclient TYPE REF TO cl_http_client,
            user    TYPE string.
      user = username.
      lclient ?= client.
      CALL METHOD client->authenticate
        EXPORTING
          client   = mandant
          username = user
          password = password_str
          language = langu.
    ENDIF.

    DATA: l_rfccat  TYPE rfcdisplay-rfccategory,
          l_rfctype TYPE rfctype.

    l_is_ws_dest = abap_false.

    CALL FUNCTION 'RFC_READ_HTTP_DESTINATION'
      EXPORTING
        destination             = dest
        authority_check         = space
        bypass_buf              = space
      IMPORTING
        rfctype                 = l_rfctype
        category                = l_rfccat
      EXCEPTIONS
        authority_not_available = 1
        destination_not_exist   = 2
        information_failure     = 3
        internal_failure        = 4
        no_http_destination     = 5
        OTHERS                  = 6.
    IF sy-subrc <> 0.
      e_return  = c_error.
      e_message = 'Read destination'(e06).

    ELSE.
      IF l_rfctype EQ 'G' AND
         l_rfccat  EQ 'SAP_BC_SOAP'.
        l_is_ws_dest = abap_true.
      ELSE.
        l_is_ws_dest = abap_false.
      ENDIF.
    ENDIF.

    IF l_is_ws_dest EQ abap_true.
      CALL METHOD client->request->set_method
        EXPORTING
          method = 'HEAD'.
    ELSE.
      CALL METHOD client->request->set_header_field
        EXPORTING
          name  = '~request_method'
          value = 'GET'.
    ENDIF.

    dummy = path.
    cl_http_utility=>set_request_uri( request = client->request
                                      uri     = dummy ).
    CALL METHOD client->send
      EXCEPTIONS
        http_communication_failure = 1
        http_invalid_state         = 2
        http_processing_failed     = 3
        OTHERS                     = 4.
    IF sy-subrc <> 0.
      CALL METHOD client->get_last_error
        IMPORTING
          code    = subrc
          message = dummy.

      e_return  = c_error.
      e_message = 'Send error'(e07).

      RETURN.
    ENDIF.

    IF listen IS INITIAL.
      CALL METHOD client->receive
        EXCEPTIONS
          http_communication_failure = 1
          http_invalid_state         = 2
          http_processing_failed     = 3
          OTHERS                     = 4.
      IF sy-subrc <> 0.
        CALL METHOD client->get_last_error
          IMPORTING
            code    = subrc
            message = dummy.
        client->close( ).
        MESSAGE dummy TYPE 'I'.
        RETURN.
      ENDIF.
    ELSE.
      CALL METHOD client->listen
        RECEIVING
          client                     = cclient
        EXCEPTIONS
          http_communication_failure = 1
          http_no_open_connection    = 2.
      IF sy-subrc = 0.
        CALL METHOD client->receive
          EXCEPTIONS
            http_communication_failure = 1
            http_invalid_state         = 2.
        IF sy-subrc <> 0.
          CALL METHOD client->get_last_error
            IMPORTING
              code    = subrc
              message = dummy.
*          MESSAGE s000(sr) WITH dummy.
          e_return  = c_error.
          e_message = 'Send error'(e07).

          RETURN.
        ENDIF.
      ELSE.
        IF sy-subrc <> 0.
*          MESSAGE s000(sr) WITH 'communication error'.
          e_return  = c_error.
          e_message = 'Communication error'(e08).

          RETURN.
        ENDIF.
      ENDIF.
    ENDIF.


  ENDMETHOD.


method COPYRIGHT.

*--------------------------------------------------------------------*
*
* The JSON document class
* Copyright (C) 2010 Uwe Fetzer + SAP Developer Network members
*
* Project home: https://cw.sdn.sap.com/cw/groups/zjson
*
* Published under the Terms of use of SAP Code Exchange:
* http://www.sdn.sap.com/irj/sdn/code-exchange
*
*--------------------------------------------------------------------*
*
* Current project home: https://github.com/se38/zJSON
* (zJSON 0.2.13: branches/NUGG_JSON-0.2.13.nugg), Apache License 2.0
*
* Modified by Onibex, LLC: class renamed from ZCL_JSON_DOCUMENT to
* ZONCL_EXT_JSON_DOC, and 10 methods added: ADD_DATA_ALIAS,
* ADD_STRU_ALIAS, ADD_TABLE_ALIAS, CHECK_CONNECTION,
* CREATE_WITH_DATA_ALIAS, GET_JSON_SIZE, REFORMAT_DATA, SEND_JSON,
* SEND_JSON_HTTP_CON and SET_DATA_ALIAS. These modifications are
* licensed by Onibex, LLC under LICENSE.
*
*--------------------------------------------------------------------*

endmethod.


method CREATE.

    CREATE OBJECT json_document.

endmethod.


method CREATE_WITH_DATA.

    CREATE OBJECT json_document.
    json_document->set_data(
      data          = data
      suppress_itab = suppress_itab
      date_format   = date_format
      ).

endmethod.


method CREATE_WITH_DATA_ALIAS.

    CREATE OBJECT json_document.

    table_name = table.

    json_document->set_data_alias(
      data          = data
      suppress_itab = suppress_itab
      date_format   = date_format
      alias         = alias[]
      ).

endmethod.


method CREATE_WITH_JSON.

    CREATE OBJECT json_document.
    json_document->set_json(
      EXPORTING
        json        = json
        date_format = date_format
    ).

endmethod.


METHOD dumps.

  DATA: json_doc   TYPE REF TO zoncl_ext_json_doc
      , json_tmp   TYPE string
      , data_tmp   TYPE zjson_key_value_t
      , data_t_tmp TYPE string_table
      , intend     TYPE i
      , tabix      TYPE sytabix
      , dump       TYPE string_table
      , lines      TYPE i.

  FIELD-SYMBOLS: <data_line>   TYPE zjson_key_value
               , <data_t_line> TYPE string
               , <result_line> TYPE string
               .

  IF json IS NOT INITIAL.
    json_tmp = json.
  ELSE.
    json_tmp = me->json.
  ENDIF.

  SHIFT json_tmp LEFT DELETING LEADING space.
  me->json = json_tmp.

  intend = current_intend.

  CASE json_tmp(1).
    WHEN '{'.
      parse_object( ).

      INSERT INITIAL LINE INTO TABLE result ASSIGNING <result_line>.
      DO intend TIMES.
        CONCATENATE <result_line>
                    ` `
               INTO <result_line>  RESPECTING BLANKS.
      ENDDO.
      CONCATENATE <result_line>
                  `{`
             INTO <result_line>.
      intend = intend + 4.

      CLEAR tabix.

      data_tmp = me->data.

      LOOP AT data_tmp
        ASSIGNING <data_line>.

        "sy-tabix doesn't work here
        tabix = tabix + 1.

        INSERT INITIAL LINE INTO TABLE result ASSIGNING <result_line>.
        DO intend TIMES.
          CONCATENATE <result_line>
                      ` `
                 INTO <result_line>  RESPECTING BLANKS.
        ENDDO.
        CONCATENATE <result_line>
                    '"'
                    <data_line>-keyf
                    '"'
               INTO <result_line>.

        IF <data_line>-value IS INITIAL.

          CONCATENATE <result_line>
                      `""`
                 INTO <result_line>  RESPECTING BLANKS.

        ELSEIF <data_line>-value(1) CN '{['.

          IF <data_line>-value CO '0123456789.'
          AND <data_line>-value(1) <> '0'.        "no leading zero (else asume a string)
            CONCATENATE <result_line>
                        <data_line>-value
                   INTO <result_line>.
          ELSE.
            CONCATENATE <result_line>
                      `""`
                        <data_line>-value
                      `""`
                   INTO <result_line>.

          ENDIF.

        ELSE.
          CLEAR dump.
          json_doc = zoncl_ext_json_doc=>create_with_json( <data_line>-value ).
          json_doc->dumps( EXPORTING current_intend = intend
                           IMPORTING result = dump ).
          INSERT LINES OF dump INTO TABLE result.
          lines = lines( result ).
          READ TABLE result INDEX lines ASSIGNING <result_line>.

        ENDIF.

        IF tabix < lines( data_tmp ).
          CONCATENATE <result_line>
                      ','
                 INTO <result_line>.
        ENDIF.

      ENDLOOP.

      intend = intend - 4.
      INSERT INITIAL LINE INTO TABLE result ASSIGNING <result_line>.
      DO intend TIMES.
        CONCATENATE <result_line>
                    ` `
               INTO <result_line> RESPECTING BLANKS.
      ENDDO.
      CONCATENATE <result_line>
                  `}`
             INTO <result_line>.
    WHEN '['.
      parse_array( ).

      INSERT INITIAL LINE INTO TABLE result ASSIGNING <result_line>.
      DO intend TIMES.
        CONCATENATE <result_line>
                    ` `
               INTO <result_line> RESPECTING BLANKS.
      ENDDO.
      CONCATENATE <result_line>
                  `[`
             INTO <result_line>.
      intend = intend + 4.

      CLEAR tabix.

      data_t_tmp = me->data_t.

      LOOP AT data_t_tmp
        ASSIGNING <data_t_line>.

        "sy-tabix doesn't work here
        tabix = tabix + 1.

        IF <data_t_line>(1) CN '{['.
          INSERT INITIAL LINE INTO TABLE result ASSIGNING <result_line>.
          DO intend TIMES.
            CONCATENATE <result_line>
                        ` `
                   INTO <result_line> RESPECTING BLANKS.
          ENDDO.

          CONCATENATE  <result_line>
                       '"'
                       <data_t_line>
                       '"'
                 INTO <result_line>.
        ELSE.
          CLEAR dump.
          json_doc = zoncl_ext_json_doc=>create_with_json( <data_t_line> ).
          json_doc->dumps( EXPORTING current_intend = intend
                           IMPORTING result = dump ).
          INSERT LINES OF dump INTO TABLE result.
          lines = lines( result ).
          READ TABLE result INDEX lines ASSIGNING <result_line>.
        ENDIF.
        IF tabix < lines( data_t_tmp ).
          CONCATENATE <result_line>
                      ','
                 INTO <result_line>.
        ENDIF.

      ENDLOOP.

      intend = intend - 4.
      INSERT INITIAL LINE INTO TABLE result ASSIGNING <result_line>.
      DO intend TIMES.
        CONCATENATE <result_line>
                    ' '
               INTO <result_line> RESPECTING BLANKS.
      ENDDO.
      CONCATENATE <result_line>
                ']'
             INTO <result_line>.

  ENDCASE.

ENDMETHOD.


method ESCAPECHAR.

    DATA lv_tab TYPE LINE OF match_result_tab.
    DATA lv_len TYPE i.
    DATA lt_result_tabguillemet TYPE match_result_tab.
    DATA lv_result_tabguillemet TYPE LINE OF match_result_tab.
    DATA lv_pos_echap TYPE i.
    DATA lv_count TYPE i.
    DATA lv_parite TYPE p DECIMALS 1.

    CONSTANTS : c_echap TYPE c VALUE '\'.

    CHECK json CS c_echap.      "codexch issue #21

    LOOP AT match_result INTO lv_tab.
      FIND ALL OCCURRENCES OF '"' IN json+offset(lv_tab-offset) RESULTS lt_result_tabguillemet.
      CLEAR lv_count.
      LOOP AT lt_result_tabguillemet INTO lv_result_tabguillemet WHERE offset LT lv_tab-offset.
        lv_pos_echap = offset + lv_result_tabguillemet-offset - 1.
        CHECK json+lv_pos_echap(1) NE c_echap.
        lv_count = lv_count + 1.
      ENDLOOP.
      lv_parite = frac( lv_count / 2 ).
      CHECK lv_parite IS NOT INITIAL.
      DELETE match_result.
    ENDLOOP.

endmethod.


method FORMAT_DATE.

    DATA: i   TYPE i,
          fmt TYPE c LENGTH 10.

    IF date_format IS INITIAL.
      date_formatted = date.

    ELSE.

      fmt = date_format.

      IF fmt CS 'YYYY'.
        WRITE date(4) TO date_formatted+sy-fdpos(4).
      ELSEIF fmt CS 'YY'.
        WRITE date+2(2) TO date_formatted+sy-fdpos(2).
      ENDIF.
      IF fmt CS 'MM'.
        WRITE date+4(2) TO date_formatted+sy-fdpos(2).
      ENDIF.
      IF fmt CS 'DD'.
        WRITE date+6(2) TO date_formatted+sy-fdpos(2).
      ENDIF.

* delimiter
      i = 0.
      WHILE NOT fmt IS INITIAL.
        IF fmt(1) NA 'YMD'.
          WRITE fmt(1) TO date_formatted+i(1).
        ENDIF.
        SHIFT fmt LEFT.
        i = i + 1.
      ENDWHILE.

    ENDIF.

endmethod.


METHOD get_data.

  DATA: data_descr  TYPE REF TO cl_abap_datadescr.
  DATA: lr_json_doc TYPE REF TO zoncl_ext_json_doc.
  DATA: lv_json     TYPE string.
  DATA: tmp         TYPE c LENGTH 10.
  DATA: tmp_s       TYPE string.
  DATA: lv_submatch TYPE string.

  IF json IS NOT INITIAL.
    lv_json = json.
  ELSE.
    lv_json = me->json.
  ENDIF.

  CLEAR data.

  "*--- create new JSON document (recursive!) ---*
  lr_json_doc = zoncl_ext_json_doc=>create_with_json(
      json          = lv_json
      date_format   = me->date_format
  ).

  lr_json_doc->parse( ).

  data_descr ?= cl_abap_typedescr=>describe_by_data( data ).

  CASE data_descr->type_kind.

    WHEN data_descr->typekind_char         "charlike
    OR   data_descr->typekind_string
    OR   data_descr->typekind_clike
    OR   data_descr->typekind_csequence.

      lr_json_doc->get_json_large(
        IMPORTING
          json = tmp_s
      ).

      data = tmp_s.

      "*--- eliminate surrounding " ---*
      FIND REGEX '^"(.{1,})"' IN data     "get 1-n chars surrounded by quot.marks (sapcodexch issue #22)
        SUBMATCHES lv_submatch ##REGEX_POSIX.

      IF sy-subrc = 0.
        data = lv_submatch.
      ENDIF.

    WHEN data_descr->typekind_num          "NUM + integer + packed (auto conversion)
    OR   data_descr->typekind_int
    OR   data_descr->typekind_int1
    OR   data_descr->typekind_int2
    OR   data_descr->typekind_packed
    OR   data_descr->typekind_xstring.     "(should work, not tested yet) #uf

      lr_json_doc->get_json_large(
        IMPORTING
          json = tmp_s
      ).

      data = tmp_s.

    WHEN data_descr->typekind_time.

      lr_json_doc->get_json_large(
        IMPORTING
          json = tmp_s
      ).

      REPLACE ALL OCCURRENCES OF ':' IN tmp_s WITH ``.
      data = tmp_s.

    WHEN data_descr->typekind_struct1     "flat strcuture
    OR   data_descr->typekind_struct2.     "deep strcuture

      lr_json_doc->get_stru( CHANGING line = data ).

    WHEN data_descr->typekind_table.       "table

      lr_json_doc->get_table( CHANGING table = data ).

    WHEN data_descr->typekind_date.

      lr_json_doc->get_json_large(
        IMPORTING
          json = tmp_s
      ).

      tmp = tmp_s.

      IF date_format IS INITIAL.
        data = tmp.
      ELSE.
        IF date_format CS 'YYYY'.
          DATA(4) = tmp+sy-fdpos(4).
        ELSE.
          FIND 'YY' IN date_format.
          CONCATENATE
            '20'
            tmp+sy-fdpos(2)
          INTO DATA(4).
        ENDIF.

        IF date_format CS 'MM'.
          data+4(2) = tmp+sy-fdpos(2).
        ENDIF.

        IF date_format CS 'DD'.
          data+6(2) = tmp+sy-fdpos(2).
        ENDIF.

      ENDIF.
*    WHEN data_descr->typekind_dref.
*    WHEN data_descr->typekind_hex.
*    WHEN data_descr->typekind_float.
*    WHEN data_descr->typekind_w.
*    WHEN data_descr->typekind_oref.
*    WHEN data_descr->typekind_class.
*    WHEN data_descr->typekind_intf.
*    WHEN data_descr->typekind_any.
*    WHEN data_descr->typekind_data.
*    WHEN data_descr->typekind_simple.
*    WHEN data_descr->typekind_xsequence.
*    WHEN data_descr->typekind_numeric.
*    WHEN data_descr->typekind_iref.

*    WHEN OTHERS.

  ENDCASE.

ENDMETHOD.


method GET_JSON.

    get_json_large(
      IMPORTING
        json = json
    ).

endmethod.


method GET_JSON_LARGE.

    IF me->json IS NOT INITIAL.

      IF  me->json+0(1) NE `{`
      AND me->json+0(1) NE `[`.    "sapcodexch issue #7

        "*--- key/value pair only (sapcodexch issue #3) ---*
        FIND REGEX '"*":' IN me->json ##REGEX_POSIX.
        IF sy-subrc = 0.
          CONCATENATE '{' me->json '}' INTO me->json.             "<= 7.01
        ENDIF.
      ENDIF.

    ENDIF.

    json = me->json.

    SHIFT json LEFT DELETING LEADING space.

endmethod.


  method GET_JSON_SIZE.
    DATA lv_payload_x TYPE xstring.

    CALL FUNCTION 'SCMS_STRING_TO_XSTRING'
      EXPORTING
        text   = me->gv_json
      IMPORTING
        buffer = lv_payload_x.


     size = xstrlen( lv_payload_x ).

  endmethod.


method GET_NEXT.

    DATA lv_json   TYPE string.
    DATA lt_data   LIKE me->data_t.
    DATA lv_cursor LIKE me->array_cursor.

    me->array_cursor = me->array_cursor  + 1.

    "*--- get next entry ---*
    READ TABLE me->data_t INDEX me->array_cursor INTO lv_json.

    IF sy-subrc = 0.
      lt_data = me->data_t.    "save data_t (nasted for tables)    codexch issue #20
      lv_cursor = me->array_cursor.

      set_json( lv_json ).

      me->data_t = lt_data.    "restore data_t (nasted for tables) codexch issue #20
      me->array_cursor = lv_cursor.

      data_found = abap_true.
    ENDIF.

endmethod.


METHOD GET_OFFSET_CLOSE.

  DATA: lv_offset          TYPE i
      , lv_copen           TYPE c
      , lv_cclose          TYPE c
      , lv_pos_echap       TYPE i
      , lt_result_tabopen  TYPE match_result_tab
      , lv_result_tabopen  TYPE LINE OF match_result_tab
      , lt_result_tabclose TYPE match_result_tab
      , lv_result_tabclose TYPE LINE OF match_result_tab
      , lv_offsetclose_old TYPE i
      .

  CONSTANTS : c_echap TYPE c VALUE '\'.

  lv_copen = json+offset_open(1).
  CASE lv_copen.
    WHEN '"'. lv_cclose = '"'.
    WHEN '{'. lv_cclose = '}'.
    WHEN '['. lv_cclose = ']'.
  ENDCASE.
  lv_offset = offset_open + 1.

  IF lv_cclose IS NOT INITIAL.
    IF lv_copen EQ '"'.
      FIND ALL OCCURRENCES OF lv_cclose IN json+lv_offset RESULTS lt_result_tabclose.
      LOOP AT lt_result_tabclose INTO lv_result_tabclose.
        lv_pos_echap = lv_offset + lv_result_tabclose-offset - 1.
        CHECK json+lv_pos_echap(1) NE c_echap.
        EXIT.
      ENDLOOP.
      offset_close = lv_offset + lv_result_tabclose-offset + 1. "CBO due to change in the else statement
    ELSE.
      FIND ALL OCCURRENCES OF lv_copen IN json+lv_offset RESULTS lt_result_tabopen.
      escapechar(
        EXPORTING
          json = json
          offset = lv_offset
        CHANGING
          match_result = lt_result_tabopen
        ).

      FIND ALL OCCURRENCES OF lv_cclose IN json+lv_offset RESULTS lt_result_tabclose.
      escapechar(
        EXPORTING
          json = json
          offset = lv_offset
        CHANGING
          match_result = lt_result_tabclose
        ).

*   CHANGING CBO : We look to the first close where no open is set before
*                by removing each open corresponding of each close
      DATA lv_last_idx LIKE sy-tabix.
      LOOP AT lt_result_tabclose INTO lv_result_tabclose.
        CLEAR: lv_result_tabopen.
        lv_last_idx = -1.
        LOOP AT lt_result_tabopen INTO lv_result_tabopen WHERE offset BETWEEN 0 AND lv_result_tabclose-offset.
          lv_last_idx = sy-tabix.
        ENDLOOP.
        IF NOT lv_last_idx = -1 .
          DELETE lt_result_tabopen INDEX lv_last_idx.
        ELSE.
          offset_close = lv_offset + lv_result_tabclose-offset + 1.
          EXIT.
        ENDIF.
      ENDLOOP.

    ENDIF.
  ENDIF.

ENDMETHOD.


method GET_STRU.

    DATA: stru_descr   TYPE REF TO cl_abap_structdescr
        , comp_name    TYPE string
        , lv_json      TYPE string
        .

    FIELD-SYMBOLS: <value> TYPE any
                 , <component> TYPE abap_compdescr
                 .

    stru_descr ?= cl_abap_typedescr=>describe_by_data( line ).

    LOOP AT stru_descr->components
      ASSIGNING <component>.

      ASSIGN COMPONENT <component>-name OF STRUCTURE line TO <value>.

      comp_name = <component>-name.
      TRANSLATE comp_name TO LOWER CASE.
      lv_json = me->get_value( comp_name ).

      CHECK lv_json IS NOT INITIAL.    "value found?  "sapcodexch issue #6

      "*--- and again -> recursive! ---*
      me->get_data(
        EXPORTING json = lv_json
        IMPORTING data = <value>
        ).

    ENDLOOP.

endmethod.


method GET_TABLE.

    DATA: table_descr  TYPE REF TO cl_abap_tabledescr
        , data_descr   TYPE REF TO cl_abap_datadescr
        , stru_descr   TYPE REF TO cl_abap_structdescr
        , comp_name    TYPE string
        , lv_json      TYPE string
        .

    FIELD-SYMBOLS: <value> TYPE any
                 , <line>  TYPE any
                 , <component> TYPE abap_compdescr
                 .

    table_descr ?= cl_abap_typedescr=>describe_by_data( table ).

    "*--- currently only standard tables possible (no hashed/sorted) ---*
    CHECK table_descr->table_kind = table_descr->tablekind_std.

    data_descr = table_descr->get_table_line_type( ).

    "*--- check structure or simple ---*
    IF data_descr->type_kind = data_descr->typekind_struct1     "flat strcuture
    OR data_descr->type_kind = data_descr->typekind_struct2.    "deep strcuture
      stru_descr ?= data_descr.
    ENDIF.

    WHILE me->get_next( ) IS NOT INITIAL.

      INSERT INITIAL LINE INTO TABLE table ASSIGNING <line>.

      IF stru_descr IS NOT BOUND.    "table line is not a structure

        me->get_data(
          EXPORTING json = lv_json
          IMPORTING data = <line>
          ).

      ELSE.

        LOOP AT stru_descr->components
          ASSIGNING <component>.

          ASSIGN COMPONENT <component>-name OF STRUCTURE <line> TO <value>.

          comp_name = <component>-name.
          TRANSLATE comp_name TO LOWER CASE.
          lv_json = me->get_value( comp_name ).

          CHECK lv_json IS NOT INITIAL.    "value found?  "sapcodexch issue #6

          "*--- and again -> recursive! ---*
          me->get_data(
            EXPORTING json = lv_json
            IMPORTING data = <value>
            ).

        ENDLOOP.

      ENDIF.

    ENDWHILE.

endmethod.


method GET_VALUE.

    DATA W_DATA TYPE zjson_key_value.
    FIELD-SYMBOLS: <data> TYPE zjson_key_value.

    READ TABLE me->data
       ASSIGNING <data>
      WITH KEY
        KEYF = key.

    IF sy-subrc = 0.
      value = <data>-value.
    ENDIF.


endmethod.


method GET_VALUE_INT.

    DATA: lv_value_string TYPE string.
    FIELD-SYMBOLS: <data> TYPE zjson_key_value.

    READ TABLE me->data
      ASSIGNING <data>
      WITH  KEY
      keyf = key.

    IF sy-subrc = 0.
      lv_value_string = <data>-value.
    ENDIF.

    IF lv_value_string CO ' 1234567890-'.
      value = lv_value_string.
    ENDIF.

endmethod.


method GET_VERSION.

    version = co_version.

endmethod.


method PARSE.

    "*--- new data given ---*
    IF json IS NOT INITIAL.

      set_json( json ).

    ELSE.

      CHECK me->json IS NOT INITIAL.  "Codexch issue #1 CX_SY_RANGE_OUT_OF_BOUNDS

      CASE me->json(1).
        WHEN '['.
          parse_array( ).
        WHEN '{'.
          parse_object( ).
        WHEN OTHERS.
          RETURN.
      ENDCASE.

    ENDIF.

endmethod.


method PARSE_ARRAY.

    DATA: lv_json      TYPE string
        , lv_json_part TYPE string
        , lv_close     TYPE i
        , data         TYPE zjson_key_value_t
        .

    lv_json = me->json.
    CLEAR me->data_t.
    CLEAR me->array_cursor.

    REPLACE REGEX '^\[' IN lv_json WITH `` ##REGEX_POSIX.   "codexch issue #20
    REPLACE REGEX '\]$' IN lv_json WITH `` ##REGEX_POSIX.   "codexch issue #20

    WHILE NOT lv_json CO space.

      CASE lv_json(1).

        WHEN '{' OR '['.          "object or array

          lv_close = get_offset_close( lv_json ).

          "*--- get object ---*
          lv_json_part = lv_json(lv_close).
          INSERT lv_json_part INTO TABLE me->data_t.

          lv_json = lv_json+lv_close.

        WHEN '"'.          "string

          lv_close = get_offset_close( lv_json ) - 2.  "w/o "

          "*--- get object ---*
          IF lv_close > 0.
            lv_json_part = lv_json+1(lv_close).
          ELSE.
            CLEAR lv_json_part.
          ENDIF.

          INSERT lv_json_part INTO TABLE me->data_t.

          lv_close = lv_close + 2.
          lv_json = lv_json+lv_close.

        WHEN OTHERS.       "numbers, boolean, NULL

          SPLIT lv_json AT ',' INTO lv_json_part lv_json.
          SHIFT lv_json_part LEFT DELETING LEADING space.
          INSERT lv_json_part INTO TABLE me->data_t.

      ENDCASE.

      SHIFT lv_json LEFT DELETING LEADING space.
      SHIFT lv_json LEFT DELETING LEADING ','.
      SHIFT lv_json LEFT DELETING LEADING space.

    ENDWHILE.

endmethod.


method PARSE_OBJECT.

    DATA: lv_json TYPE string
        , lv_close TYPE i
        , ls_key_value TYPE zjson_key_value
        .

    lv_json = me->json.
    CLEAR me->data.

    WHILE NOT lv_json CO '{} '.

      "*--- get key ---*
      SHIFT lv_json LEFT UP TO '"'.
      lv_close = get_offset_close( lv_json ).

      lv_close = lv_close - 2.
      ls_key_value-keyf = lv_json+1(lv_close).
      TRANSLATE ls_key_value-keyf TO LOWER CASE.   "sapcodexch ticket #5

      "*--- get value ---*
      SHIFT lv_json LEFT UP TO ':'.
      SHIFT lv_json LEFT.
      SHIFT lv_json LEFT DELETING LEADING space.

      CASE lv_json(1).
        WHEN '"'.
          lv_close = get_offset_close( lv_json ).
          lv_close = lv_close - 2.
          ls_key_value-value = lv_json+1(lv_close).
          lv_close = lv_close + 2.
          lv_json = lv_json+lv_close.
        WHEN '{' OR '['.
          lv_close = get_offset_close( lv_json ).
          ls_key_value-value = lv_json+0(lv_close).
          lv_close = lv_close + 1.
          lv_json = lv_json+lv_close.
        WHEN OTHERS.     "boolean, numbers
          SPLIT lv_json AT ',' INTO ls_key_value-value lv_json.
          REPLACE '}' WITH `` INTO ls_key_value-value.   "last one of the list
      ENDCASE.

      INSERT ls_key_value INTO TABLE me->data.
    ENDWHILE.

endmethod.


  METHOD REFORMAT_DATA.
    DATA:
      ls_metadata    TYPE  zonst_metadata,
      ls_data        TYPE  zonst_metadata,
      i_metadata_aux TYPE zontt_metadata,
      vl_str1        TYPE string,
      vl_str2        TYPE string,
      vl_str3        TYPE string,
      vl_str4        TYPE string,
      vl_str4n       TYPE string,
      vl_lines       TYPE sy-tabix,
      vl_tabix       TYPE sy-tabix.

    i_metadata_aux = i_data.

    IF lines( i_metadata ) > 0.
* This JSON is the metadata JSON
      DATA(v_json)   = me->get_json( ).

      REPLACE ALL OCCURRENCES OF '\' IN v_json WITH space.

*      REPLACE  '"[' IN v_json WITH space.
*      REPLACE  ']"' IN v_json WITH space.

      CLEAR:vl_str1, vl_str2,  vl_str3,vl_tabix,vl_lines.

      vl_lines = lines( i_metadata_aux ).

      DO  vl_lines TIMES.
        CLEAR:vl_str1, vl_str2.
        vl_tabix = vl_tabix + 1.
        IF vl_tabix EQ 1.
          SPLIT v_json AT ',"" : []' INTO: vl_str1 vl_str2.
        ELSE.
          SPLIT vl_str4 AT ',"" : []' INTO: vl_str1 vl_str2.
        ENDIF.

        CLEAR:ls_metadata,vl_str3,vl_str4.
        READ TABLE  i_metadata_aux INTO ls_metadata INDEX vl_tabix.
        IF sy-subrc EQ 0.
          CLEAR:vl_str3.
          READ TABLE ls_metadata-data INTO vl_str3 INDEX 1.
          IF sy-subrc EQ 0.
            REPLACE   '{ "itab"' IN  vl_str3 WITH space.
            REPLACE   '}] }' IN  vl_str3 WITH '}]'.
            CONCATENATE :vl_str1 ', "data"' vl_str3  vl_str2 INTO vl_str4.
          ENDIF.
        ENDIF.
      ENDDO.

      REPLACE ALL OCCURRENCES OF '\[' IN vl_str4 WITH '['.
      REPLACE ALL OCCURRENCES OF '\]' IN vl_str4 WITH ']'.
      REPLACE ALL OCCURRENCES OF '\{' IN vl_str4 WITH '{'.
      REPLACE ALL OCCURRENCES OF '\}' IN vl_str4 WITH '}'.

* Adding the variable to indicate if there was a change on the metadata or not
      DATA(vl_length) = strlen( vl_str4 ).
      vl_length = vl_length - 4.
      vl_str4n = vl_str4+0(vl_length).
      CLEAR vl_str4.

      CONCATENATE vl_str4n ', "change": "' i_change '", "delete": "' i_deletion '"}] }' INTO vl_str4.

* This will be the final JSON to be sent
      me->gv_json = vl_str4 .
    ENDIF.

  ENDMETHOD.


method REPLACE_NAMESPACE.

    DATA namespace TYPE string.

    CHECK namespace_replace_pattern IS NOT INITIAL.

    FIND REGEX `/(\w+)/` IN key SUBMATCHES namespace ##REGEX_POSIX.

    IF namespace IS NOT INITIAL.
      REPLACE REGEX `/(\w+)/` IN key WITH namespace_replace_pattern ##REGEX_POSIX.
      REPLACE '&1' IN key WITH namespace.
      CONDENSE key.
    ENDIF.

endmethod.


method RESET_CURSOR.

    CLEAR me->array_cursor.

endmethod.


  METHOD send_json.
    DATA:
      lv_response    TYPE string,
      lv_string      TYPE string,
      lv_stini       TYPE timestamp,
      lv_stfin       TYPE timestamp,
      lv_ret_code    TYPE sy-subrc,
      lv_err_string  TYPE string,
      lo_http_client TYPE REF TO if_http_client.

    CLEAR:lv_string.
    DATA : json_doc TYPE REF TO zoncl_ext_json_doc,
           lv_table TYPE char20.

    GET TIME STAMP FIELD lv_stini.
    DATA lv_tmp TYPE char50.

    IF lv_string IS NOT INITIAL.
      cl_http_client=>create_by_url(
    EXPORTING
    url = lv_string
    IMPORTING
    client = lo_http_client
    EXCEPTIONS
    argument_not_found = 1
    plugin_not_active = 2
    internal_error = 3
    OTHERS = 4 ).

      DATA lv_payload_x TYPE xstring.
      CALL FUNCTION 'SCMS_STRING_TO_XSTRING'
        EXPORTING
          text   = me->gv_json
        IMPORTING
          buffer = lv_payload_x.


      lo_http_client->request->set_method( 'POST' ).
      lo_http_client->request->set_content_type( 'text/plain' ). "'application/json' ).
      lo_http_client->request->set_data( lv_payload_x ).

* Sending the request
      lo_http_client->send(
      EXCEPTIONS
      http_communication_failure = 1
      http_invalid_state = 2 ).

* Receiving the response
      lo_http_client->receive(
      EXCEPTIONS
      http_communication_failure = 1
      http_invalid_state = 2
      http_processing_failed = 3 ).
      COMMIT WORK .

      lo_http_client->response->get_status( IMPORTING  code   = lv_ret_code
                                                       reason = lv_err_string ).


* Check the response. Hopefully you get back a JSON response.
      DATA: r_str       TYPE string.
      DATA: result_tab TYPE TABLE OF string.

      CLEAR lv_response .
      lv_response = lo_http_client->response->get_cdata( ).
      CLEAR result_tab .

      SPLIT lv_response AT cl_abap_char_utilities=>cr_lf INTO TABLE result_tab .

      CALL METHOD lo_http_client->close.
      DATA(lv_size) = xstrlen( lv_payload_x ).

      GET TIME STAMP FIELD lv_stfin.
      FORMAT COLOR 3.
      WRITE: / 'Size: ', lv_size, ' Time: ', lv_stini TIME ZONE sy-zonlo, ' - ', lv_stfin TIME ZONE sy-zonlo.

      FORMAT COLOR OFF.
      LOOP AT result_tab INTO r_str.
        WRITE:/ r_str .
      ENDLOOP .

    ENDIF.

    e_response = lv_response.
    e_return   = lv_ret_code.
*COMMIT WORK .

*ENDIF.
  ENDMETHOD.


     METHOD send_json_http_con.
       DATA:
         lv_response    TYPE string,
         lv_return      TYPE string,
         lv_string      TYPE string,
         lv_stini       TYPE timestamp,
         lv_stfin       TYPE timestamp,
         lo_http_client TYPE REF TO if_http_client,
         lv_destination TYPE rfcdes-rfcdest,
         lv_servicenr   TYPE rfcdisplay-rfcsysid,
         lv_server      TYPE rfcdisplay-rfchost,
         lv_path_prefix TYPE string,
         lv_err_string  TYPE string,
         lv_ret_code    TYPE sy-subrc,
         r_str          TYPE string,
         result_tab     TYPE TABLE OF string,
         lv_dest        TYPE rfcdest.


       CLEAR:lv_string.
       DATA : json_doc TYPE REF TO zoncl_ext_json_doc,
              lv_table TYPE char20.

       GET TIME STAMP FIELD lv_stini.

       DATA: lv_low TYPE zonta_dl_param-low.
       IF i_dest IS INITIAL.
         SELECT SINGLE low INTO lv_low ##WARN_OK
           FROM zonta_dl_param
           WHERE name = 'RFC_DESTINATION'.
       ELSE.
         lv_low = i_dest.
       ENDIF.

       IF lv_low IS NOT INITIAL.
         lv_dest = lv_low.

         CALL METHOD cl_http_client=>create_by_destination
           EXPORTING
             destination              = lv_dest
           IMPORTING
             client                   = lo_http_client
           EXCEPTIONS
             destination_not_found    = 1
             internal_error           = 2
             argument_not_found       = 3
             destination_no_authority = 4
             plugin_not_active        = 5
             OTHERS                   = 6.

         DATA lv_payload_x TYPE xstring.
         CALL FUNCTION 'SCMS_STRING_TO_XSTRING'
           EXPORTING
             text   = me->gv_json
           IMPORTING
             buffer = lv_payload_x.


         lo_http_client->request->set_method( 'POST' ).
         lo_http_client->request->set_content_type( 'text/plain' ). "'application/json' ).
         lo_http_client->request->set_data( lv_payload_x ).

* Sending the request
         lo_http_client->send(
                               EXCEPTIONS http_communication_failure = 1
                                          http_invalid_state         = 2 ).

* Receiving the response
         lo_http_client->receive( EXCEPTIONS  http_communication_failure = 1
                                              http_invalid_state         = 2
                                              http_processing_failed     = 3 ).
         COMMIT WORK .

         lo_http_client->response->get_status( IMPORTING  code   = lv_ret_code
                                                          reason = lv_err_string ).

         CLEAR lv_response .
         lv_response = lo_http_client->response->get_cdata( ).
         CLEAR result_tab .

         SPLIT lv_response AT cl_abap_char_utilities=>cr_lf INTO TABLE result_tab .

         CALL METHOD lo_http_client->close.
         DATA(lv_size) = xstrlen( lv_payload_x ).

         GET TIME STAMP FIELD lv_stfin.
         FORMAT COLOR 3.

         FORMAT COLOR OFF.
       ENDIF.

       e_response = lv_response.
       e_return   = lv_ret_code.
       e_size     = lv_size.

     ENDMETHOD.


method SET_DATA.

    IF suppress_itab IS SUPPLIED.
      set_suppress_itab( suppress_itab ).
    ENDIF.

    IF date_format IS SUPPLIED.
      set_date_format( date_format ).
    ENDIF.

    CLEAR json.
    add_data( data ).

    parse( ).

endmethod.


method SET_DATA_ALIAS.

    IF suppress_itab IS SUPPLIED.
      set_suppress_itab( suppress_itab ).
    ENDIF.

    IF date_format IS SUPPLIED.
      set_date_format( date_format ).
    ENDIF.

    CLEAR json.
*    add_data( data ).
    CALL METHOD me->add_data_alias
      EXPORTING
        data   = data
        alias  = alias[].
        .


    parse( ).

endmethod.


method SET_DATE_FORMAT.

    me->date_format = date_format.

endmethod.


method SET_JSON.

  IF date_format IS SUPPLIED.
    set_date_format( date_format ).
  ENDIF.

  me->json = json.

  "*--- esp. for CouchDB ---*
  REPLACE ALL OCCURRENCES OF cl_abap_char_utilities=>cr_lf IN me->json WITH ``.
  REPLACE ALL OCCURRENCES OF cl_abap_char_utilities=>newline IN me->json WITH ``.
  REPLACE ALL OCCURRENCES OF cl_abap_char_utilities=>horizontal_tab IN me->json WITH ``.
  SHIFT me->json LEFT DELETING LEADING space.

*  parse( ).

endmethod.


method SET_NAMESPACE_CONVERSION.

    IF  namespace_1_slash_replace IS INITIAL
    AND namespace_2_slash_replace IS INITIAL.
      CLEAR namespace_replace_pattern.
    ELSE.
      CONCATENATE
        namespace_1_slash_replace
        '&1'
        namespace_2_slash_replace
      INTO namespace_replace_pattern.
    ENDIF.

endmethod.


method SET_SUPPRESS_ITAB.

    me->suppress_itab = suppress_itab.

endmethod.
ENDCLASS.
