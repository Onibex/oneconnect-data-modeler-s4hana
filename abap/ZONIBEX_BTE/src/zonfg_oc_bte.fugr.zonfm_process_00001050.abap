FUNCTION zonfm_process_00001050.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     VALUE(I_XVBUP) LIKE  OFIWA-XVBUP OPTIONAL
*"  TABLES
*"      T_BKP1 STRUCTURE  BKP1
*"      T_BKPF STRUCTURE  BKPF
*"      T_BSEC STRUCTURE  BSEC
*"      T_BSED STRUCTURE  BSED
*"      T_BSEG STRUCTURE  BSEG
*"      T_BSET STRUCTURE  BSET
*"      T_BSEU STRUCTURE  BSEU
*"----------------------------------------------------------------------
* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
  CONSTANTS: c_btep    TYPE zonta_obj_oc-cdobjectcl VALUE 'BTE_PROCESS',
             c_process TYPE zonta_obj_oc-objtype    VALUE '00001030'.

  DATA: ls_obj_oc TYPE zonta_obj_oc.

  SELECT SINGLE *
    INTO ls_obj_oc
    FROM zonta_obj_oc
    WHERE cdobjectcl = c_btep
      AND objtype    = c_process.
  IF sy-subrc = 0.
    CALL FUNCTION 'ZONFM_BTE_PROCESS_ACCTDOC' IN UPDATE TASK
      EXPORTING
        iv_process = c_process
      TABLES
        t_bkpf     = t_bkpf[].

  ENDIF.

ENDFUNCTION.
