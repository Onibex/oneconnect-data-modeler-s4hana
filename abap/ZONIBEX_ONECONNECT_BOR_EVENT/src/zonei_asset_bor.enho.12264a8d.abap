"Name: \FU:RA_ASSET_MODIFIKATION\SE:END\EI
ENHANCEMENT 0 ZONEI_ASSET_BOR.
* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
DATA: ls_ranla TYPE ranla,
      ls_anla  TYPE anla.

DATA(lo_bor_event) = NEW zoncl_central_bor_event( ).

LOOP AT t_anla INTO ls_ranla.

  MOVE-CORRESPONDING ls_ranla TO ls_anla.

  lo_bor_event->set_asset(
    is_anla   = ls_anla
    iv_action = SWITCH #( ls_ranla-kz WHEN 'I' THEN zoncl_central_bor_event=>co_create
                                      WHEN 'U' THEN zoncl_central_bor_event=>co_update ) ).

ENDLOOP.

ENDENHANCEMENT.
