* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP S/4HANA.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com — see LICENSE.
CLASS zoncl_amdp_cdhdr_lastdoc DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_amdp_marker_hdb.
    CLASS-METHODS: get_last_chnagedoc FOR TABLE FUNCTION zc_changedocument.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZONCL_AMDP_CDHDR_LASTDOC IMPLEMENTATION.


  METHOD get_last_chnagedoc
  BY DATABASE FUNCTION FOR HDB
        LANGUAGE SQLSCRIPT
        OPTIONS READ-ONLY
        USING cdhdr.

tab_rank = select mandant as client,
               objectclas as changedocclass,
               objectid   as changedocobjects,
               changenr   as changedocuments,
       ROW_NUMBER ( ) OVER (PARTITION BY mandant, objectclas, objectid ORDER BY changenr desc ) AS rank_no
FROM cdhdr
where mandant = :clnt
      and objectclas = :changedocobjectclass
      and objectid   = objectid
      and changenr   = changenr
      GROUP BY mandant, objectclas, objectid, changenr;

RETURN select client, changedocclass, changedocobjects,
       changedocuments
  FROM :tab_rank WHERE rank_no = 1;

  ENDMETHOD.
ENDCLASS.
