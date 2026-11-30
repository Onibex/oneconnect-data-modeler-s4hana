INTERFACE zonif_oc_rap_events
  PUBLIC .
* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.

  TYPES: BEGIN OF ty_rap_events,
           Behavior TYPE SOBJ_NAME,
           Event    TYPE CHAR40,
           OCEvent  TYPE string,
           Active   TYPE char01,
         END OF ty_rap_events.

  TYPES: BEGIN OF ty_rap_events_s,
           Behavior     TYPE SOBJ_NAME,
           EventRoot    TYPE CHAR40,
           EventSupress TYPE CHAR40,
           Active       TYPE string,
         END OF ty_rap_events_s.

  TYPES: tt_rap_events TYPE STANDARD TABLE OF ty_rap_events.
  TYPES: tt_rap_events_s TYPE STANDARD TABLE OF ty_rap_events_s.

  TYPES: tt_msg_log TYPE STANDARD TABLE OF bapiret2.

ENDINTERFACE.
