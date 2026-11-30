* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
FORM json_send   USING rc
                       us_screen.                           "#EC CALLED

  CALL FUNCTION 'ZONFM_OC_EVENTSEND'
    EXPORTING
      object                        = nast
    EXCEPTIONS
      error_message_received        = 1
      data_not_relevant_for_sending = 2
      OTHERS                        = 3.
  IF sy-subrc =  0.
    rc = 0.
  ENDIF.


  PERFORM fill_nast_protocol.


ENDFORM.
