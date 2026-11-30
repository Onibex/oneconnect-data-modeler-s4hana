**English** · [Español](../../../es/04-reference/06-object-list/zonibex-bw.md) | [↑ Object list](README.md) | [Documentation index](../../README.md) | [Repository README](../../../../README.md)

# Object list: `ZONIBEX_BW`

The development objects of the package, grouped by type. *Description in SAP* is the short text maintained in the system, with the product name written as OneConnect; *Purpose* says what the object is for. Objects marked † are third-party components; see [THIRD-PARTY-NOTICES.md](../../../../THIRD-PARTY-NOTICES.md).

| Object type | Count |
|---|---:|
| [Programs](#prog) | 1 |
| [Classes](#clas) | 2 |
| [Function groups](#fugr) | 2 |
| [Tables and structures](#tabl) | 19 |
| [Table types](#ttyp) | 12 |
| [Data elements](#dtel) | 24 |
| [Domains](#doma) | 6 |
| [Type groups](#type) | 1 |
| [Message classes](#msag) | 1 |
| [Table maintenance objects](#tobj) | 8 |

<a id="prog"></a>

## Programs

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONRE_ONE_EXT_FILTERS` | Add standard filters to BW extractor | Executable | Marks a DataSource field as selectable so it can be used as a filter. |

<a id="clas"></a>

## Classes

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONCL_EXT_JSON_DOC` † | JSON Document |  | Converts the extractor data to JSON, optionally with field aliases, and posts it to the SM59 destination. |
| `ZONCL_OC_EXT_PROCESS` | Class to handle Extractor Process |  | Prepares and sends the extractor data packets and writes the results to the application log (ZONE_CONNECT). |

<a id="fugr"></a>

## Function groups

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONFG_DATA_LAKE` | Extended Table Maintenance (Generated) | 2 function modules | SM30 maintenance of the extractor and Data Lake customizing tables. |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_DATA_LAKE` | Upper-level extended table maintenance | function module | Generated entry function of the SM30 maintenance dialogs of ZONFG_DATA_LAKE. |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_DATA_LAKE` | Lower-level extended table maintenance | function module | Generated processing function of the SM30 maintenance dialogs of ZONFG_DATA_LAKE. |
| `ZONFG_DL_PARAM` | Extended Table Maintenance (Generated) | 2 function modules | SM30 maintenance of the extractor parameter table ZONTA_DL_PARAM. |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_DL_PARAM` | Actualiz.ampliada tabla, niv.superior | function module | Generated entry function of the SM30 maintenance dialog of ZONTA_DL_PARAM. |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_DL_PARAM` | Actualiz.ampliada tabla, niv.inferior | function module | Generated processing function of the SM30 maintenance dialog of ZONTA_DL_PARAM. |

<a id="tabl"></a>

## Tables and structures

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZJSON_KEY_VALUE` † | Estructura para JSON | Structure | Key-value pair used by the JSON class ZONCL_EXT_JSON_DOC. |
| `ZONST_BAPIRET2` | OneConnect return message | Structure | Return message structure of the extractor log. |
| `ZONST_DATA` | JSON data string of a packet | Structure | Holds one JSON data string of a packet being prepared. |
| `ZONST_DELETION` | Deleted rows in change pointers | Structure |  |
| `ZONST_LOG_EXT` | Structure for Log extension | Structure | Log line of the extractor sending (process, table, key and message). |
| `ZONST_LOG_EXT_ALV` | Structure for Log in ALV | Structure |  |
| `ZONST_LOG_EXTU` | Structure for Log | Structure | Context saved with each application log message (process, table, key and comments). |
| `ZONST_METADATA` | Table Metadata | Structure | Unit of the JSON sent to OneConnect: table or extractor name, field metadata and data. |
| `ZONST_PARAMETERS` | Parameters for OneConnect | Structure | Run parameters of the sending: destination, alias use, process, object class and document type flags. |
| `ZONST_RFC_DB_FLD` | OneConnect field metadata for extracted data | Structure | Field metadata (name, length, type, text, key flag, decimals) sent with the extractor data. |
| `ZONST_RSAOT_S_OSFIELD` | Structure for Extractor background mode | Structure | DataSource field list. |
| `ZONTA_CUST_DL` | General Customizing for OneConnect | Table, delivery class A | Data Lake settings per process: records per send, lock check retries and wait, and log retention days. |
| `ZONTA_CUST_DLEXT` | Customizing for OneConnect Extractor | Table, delivery class A | Number of records per JSON packet for each BW extractor (100 if not maintained). |
| `ZONTA_DATA_LAKE` | Module Customization for OneConnect | Table, delivery class A | Tables and fields per change document object and message type, with table role and synchronization status. |
| `ZONTA_DL_ALIAS` | Column Definition for OneConnect | Table, delivery class A | Alias of a table or extractor, sent as entity name when aliases are active. |
| `ZONTA_DL_COLUMNS` | Column Definition for OneConnect | Table, delivery class A | Field aliases per table or extractor, applied when aliases are active. |
| `ZONTA_DL_EXTFILT` | Filters for OneConnect Extractor | Table, delivery class A | Filter field and filter type (date or fiscal period) per extractor. |
| `ZONTA_DL_EXTKEY` | Extractor Key for OneConnect | Table, delivery class A | Key fields per extractor, flagged as key in the data sent. |
| `ZONTA_DL_PARAM` | Parameter Customizing for OneConnect | Table, delivery class A | Parameters of the extractor sending, such as RFC_DESTINATION and USE_ALIAS. |

<a id="ttyp"></a>

## Table types

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZJSON_KEY_VALUE_T` † |  | row type ZJSON_KEY_VALUE | Table of key-value pairs used by the JSON class ZONCL_EXT_JSON_DOC. |
| `ZON_TRSDSSELOPT` | Select options for OneConnect | row type RSDSSELOPT |  |
| `ZONTA_TT_ALIAS` | Alias for OneConnect | row type ZONTA_DL_COLUMNS |  |
| `ZONTA_TT_DATA_LAKE` | Table type for DATA LAKE | row type ZONTA_DATA_LAKE |  |
| `ZONTA_TT_DL_COLUMNS` | Table type for DL_COLUMNS | row type ZONTA_DL_COLUMNS |  |
| `ZONTT_BAPIRET2_T` | OneConnect return messages | row type ZONST_BAPIRET2 |  |
| `ZONTT_DATA` |  | row type  | Table of JSON data strings of a payload. |
| `ZONTT_LOG_EXT` |  | row type ZONST_LOG_EXT | Table of extractor sending log lines. |
| `ZONTT_MARD` | Table type MARD | row type MARD |  |
| `ZONTT_METADATA` | Table metadata List | row type ZONST_METADATA |  |
| `ZONTT_RFC_DB_FLD` | field list table type | row type ZONST_RFC_DB_FLD |  |
| `ZONTT_VTTK` | Table type VTTK | row type VTTK |  |

<a id="dtel"></a>

## Data elements

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZON_EXTR` | Extractor name | domain ROOSOURCED |  |
| `ZON_TYPE` | Parameter type | domain ZONDO_TIPOP | Filter type (date or fiscal period) of an extractor filter field. |
| `ZONDE_ALIASF` | Field Alias |  |  |
| `ZONDE_ALIAST` | Table Alias |  |  |
| `ZONDE_CHECKT` | Number of times to verify locked object | domain NUMC4 |  |
| `ZONDE_COMMENTS` | Comments | domain CHAR120 |  |
| `ZONDE_DESC_OBJECT` | Data lake object type |  |  |
| `ZONDE_DESCRIP` | Description | domain CHAR150 |  |
| `ZONDE_EXPLOG` | Number of days for log Expiration | domain NUMC4 |  |
| `ZONDE_KEY` | Key | domain CHAR20 |  |
| `ZONDE_LABST_TOT` | Total Unrestricted value by Plant | domain MENG13V |  |
| `ZONDE_LASTSYNCH` | Last sync date | domain DATS |  |
| `ZONDE_LGORT` | Storloc_key | domain LGORT |  |
| `ZONDE_MATNR` | Material_key | domain MATNR |  |
| `ZONDE_NUM30` | Num30 | domain ZONDO_NUM30 |  |
| `ZONDE_PRIORITY` | Priority. | domain ZONDO_PRIORITY |  |
| `ZONDE_PROCESO` | Business Process | domain CHAR40 |  |
| `ZONDE_QUERY` | Query | domain CHAR300 |  |
| `ZONDE_REGISTROS` | Number of Records | domain NUMC4 |  |
| `ZONDE_SWO_PARENT` | Supertype | domain ZOND_OJ_NAME |  |
| `ZONDE_SYNCH` | Sync | domain BOOLEAN |  |
| `ZONDE_TIPO` | Type of data | domain ZONDO_TIPO |  |
| `ZONDE_WAIT` | Waiting seconds before checking the lock | domain NUMC4 |  |
| `ZONDE_WERKS` | Plant_key | domain WERKS |  |

<a id="doma"></a>

## Domains

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZOND_OJ_NAME` | Object Type | CHAR 10 |  |
| `ZONDO_NUM30` | Number30 | NUMC 30 |  |
| `ZONDO_PRIORITY` | Priority | NUMC 2 | Role of a table in a Data Lake object: main, secondary, or linked data such as pricing, customer or material. |
| `ZONDO_RAW5` | Raw5 | RAW 5 |  |
| `ZONDO_TIPO` | Tipo de Datos | CHAR 1 | Type of data (values D and T) of a Data Lake object and of the Data Modeler entity list. |
| `ZONDO_TIPOP` | Parameter type | CHAR 1 | Filter type of an extractor filter field: date or fiscal period. |

<a id="type"></a>

## Type groups

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONEC` | OneConnect type pool |  | Constants and types of the extractor sending and log (log object, message class, table roles). |

<a id="msag"></a>

## Message classes

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZON_CL_DL` |  | 17 messages | Messages of the BW extractor sending: send results, job creation, missing filter customizing and alias updates. |

<a id="tobj"></a>

## Table maintenance objects

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONTA_CUST_DLEXTS` | Customizing for OneConnect Extractor | function group ZONFG_DATA_LAKE | SM30 maintenance dialog for table ZONTA_CUST_DLEXT. |
| `ZONTA_CUST_DLS` | General Customizing for OneConnect | function group ZONFG_DATA_LAKE | SM30 maintenance dialog for table ZONTA_CUST_DL. |
| `ZONTA_DATA_LAKES` | Module Customization for OneConnect | function group ZONFG_DATA_LAKE | SM30 maintenance dialog for table ZONTA_DATA_LAKE. |
| `ZONTA_DL_ALIASS` | Column Definition for OneConnect | function group ZONFG_DATA_LAKE | SM30 maintenance dialog for table ZONTA_DL_ALIAS. |
| `ZONTA_DL_COLUMNSS` | Column Definition for OneConnect | function group ZONFG_DATA_LAKE | SM30 maintenance dialog for table ZONTA_DL_COLUMNS. |
| `ZONTA_DL_EXTFILTS` | Filters for OneConnect Extractor | function group ZONFG_DATA_LAKE | SM30 maintenance dialog for table ZONTA_DL_EXTFILT. |
| `ZONTA_DL_EXTKEYS` | Extractor Key for OneConnect | function group ZONFG_DATA_LAKE | SM30 maintenance dialog for table ZONTA_DL_EXTKEY. |
| `ZONTA_DL_PARAMS` | Parameter Customizing for OneConnect | function group ZONFG_DL_PARAM | SM30 maintenance dialog for table ZONTA_DL_PARAM. |

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP and the SAP logo are trademarks of SAP SE or an SAP affiliate company in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE.
