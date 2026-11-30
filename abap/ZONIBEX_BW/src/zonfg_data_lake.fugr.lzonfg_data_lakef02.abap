* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
*----------------------------------------------------------------------*
***INCLUDE LZONFG_DATA_LAKEF02.
*----------------------------------------------------------------------*

FORM actualiza_fecha.

  TYPES: BEGIN OF ty_update,
           tabname TYPE zonta_dl_columns-tabname,
         END OF ty_update.

  TYPES: BEGIN OF ty_onta_dl_columns.
           INCLUDE STRUCTURE zonta_dl_columns.
           TYPES: action TYPE c.

  TYPES: END OF  ty_onta_dl_columns.

  DATA: lt_update TYPE STANDARD TABLE OF ty_update,
        ls_update TYPE ty_update,
        lt_nueva  TYPE STANDARD TABLE OF ty_onta_dl_columns.

  SELECT *
  INTO TABLE @DATA(lt_actual)
  FROM zonta_dl_columns.

  lt_nueva[] = total[].


  SORT lt_actual BY tabname fldname.
  SORT lt_nueva BY tabname fldname.
  LOOP AT lt_nueva ASSIGNING FIELD-SYMBOL(<fs_new>) WHERE action NE space.
    APPEND INITIAL LINE TO lt_update ASSIGNING FIELD-SYMBOL(<fs_update>).
    <fs_update>-tabname = <fs_new>-tabname.
  ENDLOOP.

  SORT lt_update BY tabname.
  DELETE ADJACENT DUPLICATES FROM lt_update COMPARING ALL FIELDS.
  LOOP AT lt_update INTO ls_update.
    UPDATE zonta_data_lake SET last_update = sy-datum
                               synch       = '-'
                         WHERE tabname     = ls_update-tabname.
    COMMIT WORK.
  ENDLOOP.
ENDFORM.
