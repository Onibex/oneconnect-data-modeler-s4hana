* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
TYPE-POOL zonec .

CONSTANTS: zonec_x         TYPE c LENGTH 1 VALUE 'X',
           zonec_a         TYPE c LENGTH 1 VALUE 'A',
           zonec_e         TYPE c LENGTH 1 VALUE 'E',
           zonec_el        TYPE c LENGTH 1 VALUE 'e',
           zonec_s         TYPE c LENGTH 1 VALUE 'S',
           zonec_ctype     TYPE c LENGTH 1 VALUE 'C',
           zonec_n         TYPE c LENGTH 1 VALUE 'N',
           zonec_t         TYPE c LENGTH 1 VALUE 'T',
           zonec_warning   TYPE c LENGTH 1 VALUE 'W',
           zonec_zon_cl_dl TYPE c LENGTH 9 VALUE 'ZON_CL_DL',
           zonec_error     TYPE c LENGTH 1 VALUE 'E',
           zonec_succ      TYPE c LENGTH 1 VALUE 'S',
           zonec_deletion  TYPE c LENGTH 1 VALUE 'D',
           zonec_main      TYPE c LENGTH 2 VALUE '01',
           zonec_secondary TYPE c LENGTH 2 VALUE '02',
           zonec_pricing   TYPE c LENGTH 2 VALUE '03', "pricing
           zonec_customer  TYPE c LENGTH 2 VALUE '04', "customer
           zonec_address   TYPE c LENGTH 2 VALUE '05', "Address
           zonec_vendor    TYPE c LENGTH 2 VALUE '06', "Vendor
           zonec_flow      TYPE c LENGTH 2 VALUE '07', "Document flow
           zonec_oorder    TYPE c LENGTH 2 VALUE '08', "Operative order
           zonec_workc     TYPE c LENGTH 2 VALUE '09', "Work Center
           zonec_special   TYPE c LENGTH 2 VALUE '12', "ZVBAK
           zonec_material  TYPE c LENGTH 2 VALUE '13', "Material
           zonec_201       TYPE c LENGTH 3 VALUE '201',
           zonec_onec      TYPE string     VALUE 'ZONE_CONNECT',
           zonec_send      TYPE string     VALUE 'SEND_',
           zonec_coma      TYPE c LENGTH 1 VALUE ',',
           zonec_guion     TYPE c LENGTH 1 VALUE '-',
           zonec_comilla   TYPE c LENGTH 1 VALUE '"',
           zonec_sign1     TYPE c LENGTH 1 VALUE '¿',
           zonec_sign2     TYPE c LENGTH 1 VALUE '?',
           zonec_optioneq  TYPE option     VALUE 'EQ',
           zonec_optionne  TYPE option     VALUE 'NE',
           zonec_signi     TYPE sign       VALUE 'I',
           zonec_borradof  TYPE sign       VALUE 'E',
           zonec_borrado   TYPE sign       VALUE 'D',
           zonec_objsales  TYPE CDOBJECTCL value 'VERKBELEG'.



TYPES:BEGIN OF zonec_ty_ifc,
        tabname TYPE tabname,
        table   TYPE lvc_t_fcat,
      END OF zonec_ty_ifc.

TYPES: BEGIN OF zonec_ty_components,
         tabname TYPE tabname,
         table   TYPE abap_component_tab,
       END OF zonec_ty_components.

TYPES: BEGIN OF zonec_ty_key,
         key TYPE zonde_key,
       END OF zonec_ty_key.

TYPES:BEGIN OF zonec_ty_clause,
        line(72) TYPE c,
      END OF zonec_ty_clause.

TYPES: zonec_tt_ifc        TYPE STANDARD TABLE OF zonec_ty_ifc.
TYPES: zonec_tt_components TYPE STANDARD TABLE OF zonec_ty_components.
TYPES: zonec_tt_clause     TYPE STANDARD TABLE OF zonec_ty_clause.
TYPES: zonec_tt_key        TYPE STANDARD TABLE OF zonec_ty_key.
