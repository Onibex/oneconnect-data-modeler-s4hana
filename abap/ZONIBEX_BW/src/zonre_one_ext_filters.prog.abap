* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
*&---------------------------------------------------------------------*
*& Report ZONRE_ONE_EXT_FILTERS
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zonre_one_ext_filters.

TABLES: roosfield.

CONSTANTS: lc_x TYPE c VALUE 'X'.
PARAMETERS: p_vers  TYPE roosfield-objvers    OBLIGATORY DEFAULT 'A',
            p_extr  TYPE roosfield-oltpsource OBLIGATORY,
            p_field TYPE roosfield-field      OBLIGATORY.



AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_field.
  PERFORM get_objects CHANGING p_field.

START-OF-SELECTION.

  UPDATE: roosfield SET selection = lc_x
          WHERE oltpsource = p_extr
            AND    objvers = p_vers
             AND     field = p_field.

  IF sy-subrc = 0.
    COMMIT WORK.
    MESSAGE i001(000) WITH 'Tabla actualizada exitosamente'(s01).
  ENDIF.



*&---------------------------------------------------------------------*
*&      Form  GET_OBJECTS
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM get_objects CHANGING p_field TYPE fieldname.

  TYPES: BEGIN OF st_fields,
           field TYPE fieldname,
         END OF st_fields.

  DATA:
    lt_values TYPE STANDARD TABLE OF st_fields,
    lt_return TYPE STANDARD TABLE OF ddshretval,
    lt_dynfld TYPE STANDARD TABLE OF dynpread,
    ls_dynfld TYPE dynpread.

  ls_dynfld-fieldname = 'P_EXTR'.
  APPEND ls_dynfld TO lt_dynfld.

  CALL FUNCTION 'DYNP_VALUES_READ'
    EXPORTING
      dyname               = sy-repid
      dynumb               = sy-dynnr
    TABLES
      dynpfields           = lt_dynfld
    EXCEPTIONS
      invalid_abapworkarea = 1
      invalid_dynprofield  = 2
      invalid_dynproname   = 3
      invalid_dynpronummer = 4
      invalid_request      = 5
      no_fielddescription  = 6
      invalid_parameter    = 7
      undefind_error       = 8
      double_conversion    = 9
      stepl_not_found      = 10
      OTHERS               = 11.

  READ TABLE lt_dynfld INTO ls_dynfld WITH KEY fieldname = 'P_EXTR'.
  IF sy-subrc EQ 0.
    p_extr = ls_dynfld-fieldvalue.
  ENDIF.

  SELECT field
   FROM roosfield
   INTO TABLE @lt_values
   WHERE  oltpsource    = @p_extr
      AND objvers       = @p_vers.

  IF sy-subrc NE 0.
    RETURN.
  ENDIF.

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'CDOBJCL'
      value_org       = 'S'
    TABLES
      value_tab       = lt_values
      return_tab      = lt_return
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.

  IF sy-subrc NE 0.
    RETURN.
  ENDIF.

  READ TABLE lt_return INTO DATA(ls_return) INDEX 1.
  p_field = ls_return-fieldval.
ENDFORM.
