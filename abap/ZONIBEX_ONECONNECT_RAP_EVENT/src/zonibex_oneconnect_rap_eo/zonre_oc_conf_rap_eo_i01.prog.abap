* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
*----------------------------------------------------------------------*
***INCLUDE ZONRE_OC_CONF_RAP_EO_I01.
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_9001_EC  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_9001_ec INPUT.

  gv_okcode = sy-ucomm.
  CASE gv_okcode.
    WHEN 'BACK' OR 'EXIT'.
      LEAVE PROGRAM.
  ENDCASE.

ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_9001  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_9001 INPUT.

  gv_okcode = sy-ucomm.
  CASE gv_okcode.
    WHEN 'BACK' OR 'EXIT'.
      LEAVE PROGRAM.
  ENDCASE.

ENDMODULE.
