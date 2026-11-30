* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
*----------------------------------------------------------------------*
***INCLUDE ZONRE_OC_CONF_RAP_EO_SPLIT_O01.
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Module SPLIT_CONTAINER OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE split_container OUTPUT.

  IF go_rap_eo IS NOT BOUND.
    CREATE OBJECT go_rap_eo.

  ENDIF.

  go_rap_eo->get_data( exporting is_values = value #( rap_event = so_rap[] ) ).


ENDMODULE.
