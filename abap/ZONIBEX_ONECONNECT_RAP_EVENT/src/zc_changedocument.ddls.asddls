// SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
// Copyright (c) 2026 Onibex, LLC. All rights reserved.
//
// Part of Onibex OneConnect Data Modeler for SAP S/4HANA.
// Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
// Commercial licenses: contact@onibex.com — see LICENSE.
@EndUserText.label: 'Table Function to get 1 register'
define table function ZC_ChangeDocument
  with parameters
    @Environment.systemField: #CLIENT
    clnt                 : abap.clnt,
    ChangeDocObjectClass : cdobjectcl
  //    ChangeDocObject      : cdobjectv,
  //    ChangeDocument       : cdchangenr
returns
{
  client           : abap.clnt;
  ChangeDocClass   : cdobjectcl;
  ChangeDocObjects : cdobjectv;
  ChangeDocuments  : cdchangenr;
}
implemented by method
  ZONCL_AMDP_CDHDR_LASTDOC=>GET_LAST_CHNAGEDOC;
