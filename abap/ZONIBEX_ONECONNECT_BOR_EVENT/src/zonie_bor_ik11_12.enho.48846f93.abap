"Name: \FU:TABLE_IMRG_UPDATE\SE:END\EI
ENHANCEMENT 0 ZONIE_BOR_IK11_12.
* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.


  DATA ls_imrg TYPE imrg.

  DATA(lo_bor_event) = NEW zoncl_central_bor_event( ).

  LOOP AT imrg_ins INTO ls_imrg.

    lo_bor_event->set_meas_doc( is_imrg  = ls_imrg  iv_action = zoncl_central_bor_event=>co_create ).

  ENDLOOP.

  LOOP AT imrg_upd INTO ls_imrg.

    lo_bor_event->set_meas_doc( is_imrg  = ls_imrg  iv_action = zoncl_central_bor_event=>co_update ).

  ENDLOOP.


ENDENHANCEMENT.
