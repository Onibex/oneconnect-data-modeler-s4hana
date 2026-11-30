**English** · [Español](../../../es/04-reference/06-object-list/zonibex-oneconnect.md) | [↑ Object list](README.md) | [Documentation index](../../README.md) | [Repository README](../../../../README.md)

# Object list: `ZONIBEX_ONECONNECT`

The development objects of the package, grouped by type. *Description in SAP* is the short text maintained in the system, with the product name written as OneConnect; *Purpose* says what the object is for. Objects marked † are third-party components; see [THIRD-PARTY-NOTICES.md](../../../../THIRD-PARTY-NOTICES.md).

| Object type | Count |
|---|---:|
| [Transactions](#tran) | 14 |
| [Programs](#prog) | 37 |
| [Classes](#clas) | 20 |
| [Interfaces](#intf) | 3 |
| [Function groups](#fugr) | 8 |
| [Tables and structures](#tabl) | 56 |
| [Table types](#ttyp) | 25 |
| [Data elements](#dtel) | 96 |
| [Domains](#doma) | 22 |
| [Search helps](#shlp) | 6 |
| [Message classes](#msag) | 1 |
| [Number range objects](#nrob) | 2 |
| [Table maintenance objects](#tobj) | 19 |
| [View clusters](#vcls) | 1 |
| [BOR object types](#sobj) | 2 |
| [Enhancement implementations](#enho) | 1 |
| [Classic BAdI implementations](#sxci) | 3 |
| [Authorization default values](#sush) | 3 |

<a id="tran"></a>

## Transactions

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONT_A_TABLE` | OneConnect Send A Tables | program ZONPG_ONECONNECT_A_TABLES | Uploads a list of condition tables (Axxx) to register them for the ANY entity or send them with KONH and KONP. |
| `ZONT_BATCH_ENTITY` | Send Entity in Batch | program ZONPG_OC_ANY_UI | Sends an entity in batch: asks for the selections and schedules a background job that splits the sending into parallel jobs. |
| `ZONT_DELETE` | Delete all entities | program ZONPG_ONECONNECT_DELALL | Deletes, after confirmation, all Data Modeler entities with their customizing and, optionally, their generated structures. |
| `ZONT_INTCUST` | Internal Customization | /*SM34 VCLDIR-VCLNAME=ZONT_INTCUST;SHOW=X; | Displays the internal customizing of entities, relations, columns, parameters and domains (view cluster, SM34). |
| `ZONT_OC_CONVERT` | Convert Columns to new Table | program ZONPG_CONVERT_COLUMNS | Migrates entity column definitions from the old table ZONTA_OC_COLUMNS to ZONTA_OC_COL_ALL. |
| `ZONT_OC_DELMEM` | Delete memory areas | program ZONPG_ONECONNECT_DELETE_MEM | Cleans up stored filters of batch jobs that are no longer active and old job control entries. |
| `ZONT_OC_LOG` | OneConnect Transactional Log | program ZONRE_OC_DISPLAY_LOG | Displays the OneConnect application log, filtered by domain, entity, table, key, date, user and message type. |
| `ZONT_OC_PARAM` | Parameter table | /*SM30 UPDATE=X;VIEWNAME=ZONTA_OC_PARAM; | Maintains the OneConnect global parameters (RFC destination, secondary endpoint, transmission medium, alias use, etc.). |
| `ZONT_OC_SYNCH_META` | Synch Metadata | program ZONRE_OC_SYNCH_METADATA | Builds the metadata JSON of the selected entities and downloads it as a file or shows a preview. |
| `ZONT_ONECM` | OneConnect Main transaction | program ZONPG_ONECONNECT_CUST_EXE | Main Data Modeler transaction: create, generate, run, transport, clone and download entities; access logs, jobs and parameters. |
| `ZONT_REGEN_ALL` | Regenerate all entities | program ZONPG_REGENERATE_ALL | Regenerates the DDIC structures of the selected entities and records them in a transport request. |
| `ZONT_REORG` | Reorganization of objects | program ZONPG_ONECONNECT_REORG | Changes the original system and person responsible (TADIR) of the repository objects listed in an uploaded file. |
| `ZONT_REPRO` | OneConnect Json Reprocess | program ZONRE_OC_FETCH_REPRO | Reviews recorded events with their JSON to preview, reprocess, redirect or delete them, mainly those in error. |
| `ZONT_VARIANT` | OneConnect Main transaction | program ZONPG_ONECONNECT_CUST_EXE | Opens the Data Modeler on the screen to select and save execution variants. |

<a id="prog"></a>

## Programs

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `Z_PROGRAM_CUD_ZTABLES` | send table to any | Executable | Sample program that creates, changes or deletes records in demo tables ZONTA_SO_H and ZONTA_SO_ITEM and sends them through an ANY entity. |
| `ZON_OC_NASTEDF0` |  | Include | Output processing routine (JSON_SEND) that sends the output record (NAST) to OneConnect in real time. |
| `ZONECONNECT_PRICE_CONDITIONS` | Program for object type ZBUSONEPR : Price Conditions | Subroutine pool | Program of BOR object type ZBUSONEPR (price conditions). |
| `ZONIN_OC_ANY_ENTITY_F01` | Include ZONPG_OC_ANY_EXECUTOR_F01 | Include | Part of the batch entity programs: selections, root keys, per-table reading and job creation. |
| `ZONIN_OC_ANY_ENTITY_TOP` | Include ZONPG_OC_ANY_EXECUTOR_TOP | Include | Selection screen (domain, entity, destination) and global data of the batch entity programs. |
| `ZONIN_OC_ANY_WORKER_F01` | Include ZONIN_OC_ANY_WORKER_F01 | Include | Part of the worker job program: reads one table for the received keys and sends it. |
| `ZONIN_OC_ANY_WORKER_TOP` | Include ZONIN_OC_ANY_WORKER_TOP | Include | Parameters and global data of the worker job program ZONPG_OC_ANY_WORKER. |
| `ZONIN_OC_SYNCH_METADATA_FORMS` |  | Include | Part of the metadata program: builds each entity's metadata JSON and downloads it or shows a preview. |
| `ZONIN_OC_SYNCH_METADATA_TOP` |  | Include | Selection screen (domain, entity, file or preview) and global data of the metadata program. |
| `ZONPG_CONVERT_COLUMNS` | Convert column Table | Executable | Copies entity column definitions from the old table ZONTA_OC_COLUMNS to ZONTA_OC_COL_ALL, by domain and entity. |
| `ZONPG_OC_ANY_ENTITY` | Entity send by ANY | Executable | Batch executor that reads an entity's main table and launches parallel jobs per table to send the data. |
| `ZONPG_OC_ANY_UI` | Send Entity in Batch mode | Executable | Program behind ZONT_BATCH_ENTITY: asks for the entity selections and schedules the batch sending as a background job. |
| `ZONPG_OC_ANY_WORKER` | Worker program to send Entity by Any | Executable | Worker job that sends the data of one entity table for the keys it receives. |
| `ZONPG_ONECONNECT_A_TABLES` | OneConnect A Tables (Pricing) | Executable | Uploads a list of condition tables (Axxx) and registers them for the ANY entity or sends them with KONH and KONP. |
| `ZONPG_ONECONNECT_BATCH` | OneConnect Execution in Batch | Executable | Background program of the OC_ jobs: sends an entity with its saved filters or variant and updates the job control. |
| `ZONPG_ONECONNECT_BATCH_F01` |  | Include | Part of the batch job program: resolves the filter values of a saved variant. |
| `ZONPG_ONECONNECT_CUS_EXE_CLS` |  | Include | Local classes of the Data Modeler program: ALV events, drag and drop, variants and output list. |
| `ZONPG_ONECONNECT_CUS_EXE_TOP` |  | Include | Global data and constants of the Data Modeler program, including the number range objects. |
| `ZONPG_ONECONNECT_CUST_EXE` |  | Module pool | Data Modeler program (ZONT_ONECM): user interface to model entities from tables and CDS views, generate and run them. |
| `ZONPG_ONECONNECT_CUST_EXE_F01` |  | Include | Data Modeler routines: save customizing, joins, columns, filters, structure generation, execution, transport, Excel download and cloning. |
| `ZONPG_ONECONNECT_CUST_EXE_PAI` |  | Include | Input processing (user commands and checks) of the Data Modeler screens. |
| `ZONPG_ONECONNECT_CUST_EXE_PBO` |  | Include | Output preparation (GUI status, ALV and screen setup) of the Data Modeler screens. |
| `ZONPG_ONECONNECT_DELALL` | Deletion of Entities | Executable | Deletes all entities with their customizing and, optionally, their generated structures. |
| `ZONPG_ONECONNECT_DELETE_MEM` | Delete Memory areas for Not active jobs | Executable | Deletes stored filters of batch jobs that are no longer active and purges old job control entries. |
| `ZONPG_ONECONNECT_DELSING` | Deletion of Entities | Executable | Program (no transaction) that deletes selected entities with their customizing and, optionally, their generated structures. |
| `ZONPG_ONECONNECT_REORG` | Reorganization of objects | Executable | Updates the original system and person responsible in TADIR for the objects listed in an uploaded file. |
| `ZONPG_REGENERATE_ALL` | Regenerate all Active Entities | Executable | Deletes and regenerates the DDIC structures of the selected entities and adds them to a transport request. |
| `ZONPG_REGENERATE_ALL_F01` |  | Include | Part of the regeneration program: regenerates each entity and handles the transport request. |
| `ZONRE_OC_CONFIG_EVENT_CHECK` | Monitor to Check OneConnect Events | Executable | Checks the setup of each real-time event (BOR, change documents, event linkage, BTE, RAP, entity) and can create missing linkages. |
| `ZONRE_OC_DISPLAY_LOG` | OneConnect Report Log | Executable | Program behind ZONT_OC_LOG: displays the OneConnect application log in an ALV with filters. |
| `ZONRE_OC_DISPLAY_LOG_CLASS` |  | Include | ALV user command handling of the log display program. |
| `ZONRE_OC_DISPLAY_LOG_F01` |  | Include | Part of the log display program: searches and reads the log, shows it in an ALV and provides value helps. |
| `ZONRE_OC_DISPLAY_LOG_SEL` | Include ZONRE_ONI_DISPLAY_LOG_SEL | Include | Selection screen of the log display program (log object, entity, date, table, key, user, message type). |
| `ZONRE_OC_DISPLAY_LOG_TOP` |  | Include | Global data of the log display program. |
| `ZONRE_OC_FETCH_REPRO` | Report - Repro Fetch Records | Executable | Program behind ZONT_REPRO: lists recorded events with their JSON to preview and reprocess them; in background it reprocesses errors. |
| `ZONRE_OC_SYNCH_METADATA` | Synch Metadata | Executable | Program behind ZONT_OC_SYNCH_META: builds the metadata JSON of the selected entities and downloads or previews it. |
| `ZRBUS2075` | Program for object type ZBUS2075 : Internal Order SUB | Subroutine pool | Program of BOR object type ZBUS2075 (internal order), whose events are raised by enhancement ZONEI_INTERNAL_ORDER. |

<a id="clas"></a>

## Classes

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZCL_IM_ON_COND_SAVE` | Imp. class for BAdI imp. ZON_COND_SAVE |  | Sends pricing condition records to OneConnect in real time when they are saved (BAdI SD_COND_SAVE_A). |
| `ZCL_IM_ONIM_HRBAS00INFTY` | Imp. class for BAdI imp. ZONIM_HRBAS00INFTY |  | Sends changed or deleted Personnel Planning (PD) infotype records to OneConnect in real time (BAdI HRBAS00INFTY). |
| `ZCL_IM_ONIM_HRPAD00INFTY` | Imp. class for BAdI imp. ZONIM_HRPAD00INFTY |  | Sends changed or deleted HR master data (PA) infotype records to OneConnect in real time (BAdI HRPAD00INFTY). |
| `ZONCL_DYNAMIC_INTERPRETER` | OneConnect Dynamic Interpreter |  | Resolves dynamic variant values (relative dates, selection variables, TVARVC variables) into the filters applied to an entity. |
| `ZONCL_FETCH_DATA` | Main class OneConnect |  | Main OneConnect engine: runs entities, handles real-time events and output messages, and generates the entity structures. |
| `ZONCL_FETCH_DATA_V2` | OneConnect |  | Standalone version of the extraction and sending engine, still used by the HR, price condition and custom table flows. |
| `ZONCL_GENERIC_LOG` | Generic Log |  | Writes free-text messages to the OneConnect application log (SLG1, object ZONI_OC); used by JSON reprocessing. |
| `ZONCL_JSON_SAVE_LOG` | Save json in log SAP |  | Writes each sent JSON to the application log (SLG1) when the JSON_TO_LOG parameter is active. |
| `ZONCL_OC_ANY_HANDLER` | KDOC Handler for OneConnect |  | Handler for ANY entities: sends any table, CDS view, condition or HR table without prior modeling, in packages or parallel jobs. |
| `ZONCL_OC_BASE_HANDLER` | Base Class for OneConnect procedure |  | Core engine: applies filters and variants, reads the data, builds and sends the JSON with failover, runs batch jobs and writes logs. |
| `ZONCL_OC_CUSTOMIZING` | Customizing objects for OneConnect |  | Supports the Data Modeler screens: fields and keys, joins, filters, alias checks and metadata export to JSON or Excel. |
| `ZONCL_OC_KDOC_HANDLER` | KDOC Handler for OneConnect |  | Handler for the KDOC transmission medium: sends or deletes one nested JSON document per business object with its related tables. |
| `ZONCL_OC_LOG_MSG` | Process message to Log |  | Saves sent JSON messages (when JSON_TO_DB is active) and failed ones, with their status, for reprocessing with ZONT_REPRO. |
| `ZONCL_OC_TABLE_HANDLER` | KDOC Handler for OneConnect |  | Handler for the Table transmission medium: sends the entity data as one flat JSON per table, including deletions. |
| `ZONCL_OC_UTILITY` | OC - Utility |  | Excel helper to select and upload .xlsx files; used by the RAP orchestration events setup program. |
| `ZONCL_QUEUE_MANAGER` | Event Queue Manager |  | Workflow event receiver that passes each linked SAP event to OneConnect for real-time sending. |
| `ZONCL_RAPEVENT_FACTORY` | Class Factory to get data form Rap event |  | Common settings and checks for RAP event and JSON logging, and for detecting object types configured as entities. |
| `ZONCL_SAMPLE_CODE` | OneConnect Sample Code |  | Template showing how an entity's own ABAP class selects and sends its data; copied when creating custom classes. |
| `ZONCL_UI2_CL_JSON` † | JSON converter |  | Converts ABAP data to and from JSON to build the OneConnect messages. |
| `ZONCL_VARIANTS` | Variants |  | Manages entity execution variants and filters, including selection variables and their value help. |

<a id="intf"></a>

## Interfaces

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONIF_CODE` | OneConnect |  | Interface that an entity's own ABAP class implements to select and send its data. |
| `ZONIF_OC_DATA_HANDLER` | Interface for OneConnect |  | Common interface of the data handlers (base, Table, KDOC, ANY) to read, send and delete entity data. |
| `ZONIF_OC_LOG_MSG` | Interface - Log Message |  | Constants and types of the JSON send log, such as the record statuses used for reprocessing. |

<a id="fugr"></a>

## Function groups

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZFG_OC_OTY_STR` | Extended Table Maintenance (Generated) | 2 function modules | Table maintenance (SM30) for ZONTA_OC_OTY_STR, the key structure per object type for class-based events. |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZFG_OC_OTY_STR` | Upper-level extended table maintenance | function module | Generated SM30 maintenance module (upper level) for ZONTA_OC_OTY_STR. |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZFG_OC_OTY_STR` | Lower-level extended table maintenance | function module | Generated SM30 maintenance module (lower level) for ZONTA_OC_OTY_STR. |
| `ZONFG_DOMAINS` | Function group for Domain View | 2 function modules | Table maintenance (SM30) for ZONTA_DATAPRODC (data product classification). |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_DOMAINS` | Upper-level extended table maintenance | function module | Generated SM30 maintenance module (upper level) for ZONTA_DATAPRODC. |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_DOMAINS` | Lower-level extended table maintenance | function module | Generated SM30 maintenance module (lower level) for ZONTA_DATAPRODC. |
| `ZONFG_OC_FETCH` | Extended Table Maintenance (Generated) | 2 function modules | Table maintenance (SM30) for ZONTA_OC_FETCH_R (received events and their status). |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_OC_FETCH` | Upper-level extended table maintenance | function module | Generated SM30 maintenance module (upper level) for ZONTA_OC_FETCH_R. |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_OC_FETCH` | Lower-level extended table maintenance | function module | Generated SM30 maintenance module (lower level) for ZONTA_OC_FETCH_R. |
| `ZONFG_OC_FUNCTIONS` | Function Group for OneConnect | 2 function modules, 1 RFC | Function modules for sending via output messages (NAST) and real-time price condition sending. |
| &nbsp;&nbsp;&#8627; `ZONFM_OC_EVENTSEND` | Envía JSON OneConnect | function module | Sends the entity related to an output message (NAST) to OneConnect; called from the output routine JSON_SEND. |
| &nbsp;&nbsp;&#8627; `ZONFM_OC_PRICE_EVENT` | PRICE CONDITION REAL TIME | function module, RFC | Sends a pricing condition table (Axxx) with its KONH and KONP records, when conditions are saved or uploaded. |
| `ZONFG_ONE_CONNECT_BATCH` | OneConnect Batch Process | 3 function modules, 2 RFC | Function modules for batch sending and for receiving the SAP events that start real-time sending. |
| &nbsp;&nbsp;&#8627; `ZONFM_COND_PRICE` | Send price condition records (event receiver) to OneConnect | function module, RFC | Receives price condition events and sends the related condition table (Axxx). |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_BATCH` | One Connec batch process | function module | Sends an entity or a single table with the given filters; called by the batch job program. |
| &nbsp;&nbsp;&#8627; `ZONFM_QUEUE_MANAGER` | Send business object events (event receiver) to OneConnect | function module, RFC | Receives SAP events through event linkage, detects deletions and starts real-time sending. |
| `ZONFG_ONE_CONNECT_HCM` | OneConnect HCM | 2 function modules | Function modules that send HR personnel (PA) and organizational management infotype records, called from the HR BAdIs. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_HCM` | OneConnect HCM | function module | Sends a changed personnel infotype record to OneConnect; called from BAdI HRPAD00INFTY. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_ORG` | OneConnect HCM | function module | Sends a changed organizational management record to OneConnect; called from BAdI HRBAS00INFTY. |
| `ZONFG_ONE_CONNECT_OPENCURS` | OneConnect OPEn Cursor | 3 function modules, 2 RFC | Sends each data package of an ANY entity when it is read in packages. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_CURSOR_UPDAT` | OneConnect open cursor in separate task | function module | Sends one JSON package while an ANY entity is being sent in packages. |
| `ZONFG_ONECONNECT` | Extended Table Maintenance (Generated) | 2 function modules | Table maintenance (SM30) for the Data Modeler customizing tables (entities, relations, columns, parameters, endpoints, events, variants and more). |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_ONECONNECT` | Upper-level extended table maintenance | function module | Generated SM30 maintenance module (upper level) for the Data Modeler customizing tables. |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_ONECONNECT` | Lower-level extended table maintenance | function module | Generated SM30 maintenance module (lower level) for the Data Modeler customizing tables. |

<a id="tabl"></a>

## Tables and structures

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONST_AUTH_ALV` | Structure for Authorizations in ALV | Structure |  |
| `ZONST_COLUMNS_ALV` | Structure for Columns in ALV | Structure |  |
| `ZONST_COLUMNS_ALV_EXT` | Structure for Columns in ALV | Structure |  |
| `ZONST_CRHD` | Structure for key of CL_PP_WORK_CENTER_EVENT | Structure | Key layout with object type and object ID. |
| `ZONST_FIELD50` | Structure Field 50 char | Structure |  |
| `ZONST_LOG_OTEL` | Structure - Log OTEL | Structure | Error log record in OpenTelemetry style (service, severity, message, details, context, metadata), sent as JSON to the RFC_OTEL destination. |
| `ZONST_LOG_OTEL_CONTEXT` | Structure - Log OTEL - Segment Context | Structure |  |
| `ZONST_LOG_OTEL_CORR` | Correlation IDs | Structure |  |
| `ZONST_LOG_OTEL_DETAILS` | Structure - Log OTEL - Segment Details | Structure |  |
| `ZONST_LOG_OTEL_METADATA` | Structure - Log OTEL - Segment Metadata | Structure |  |
| `ZONST_LOG_OTEL_SERVICE` | Structure - Log OTEL - Segment Service | Structure |  |
| `ZONST_MKPF` | Structure for key of CL_MMIM_MATDOC_EVENT | Structure | Key layout with fiscal year and material document. |
| `ZONST_OC_BTE` | BTE structure | Structure | Parameters passed to BTE event processing: domain, entity, KDOC or table mode, destination, endpoints and alias options. |
| `ZONST_OC_DATE` | Date from/to | Structure |  |
| `ZONST_OC_EVENTID` | Structure for Eventid | Structure | Event ID and tag fields (TAG1 to TAG5) added to the JSON records when the entity enables them. |
| `ZONST_OC_EXCEL_TABLELINE` | Excel table line | Structure | Cell (row, column, value, sheet) of an Excel file. |
| `ZONST_OC_FETCH` | for output alv send again json | Structure |  |
| `ZONST_OC_LOG_EXT` | Structure for Log extension | Structure | Extended log fields per send (entity, table, key, message, endpoint, JSON ID) for the OneConnect application log. |
| `ZONST_OC_LOG_EXT_ALV` | Structure for Log in ALV | Structure |  |
| `ZONST_OC_LOG_EXTU` | Structure for Log | Structure | Context attached to each OneConnect log message (entity, table, key, comments, endpoint) and shown in the log display. |
| `ZONST_OC_RSPARAMS` | OneConnect selection parameter | Structure | Selection parameter line with table name (based on SAP structure RSPARAMS) used to store and pass an entity's variant values. |
| `ZONST_OC_VAR` | OneConnect variant structure | Structure |  |
| `ZONST_OC_VARIANT` | Structure to show variant information | Structure |  |
| `ZONST_POSITIONS` | Structure to store positions in join | Structure |  |
| `ZONST_RESULT` | Execution Results | Structure |  |
| `ZONST_RSDS_WHERE` | Structure RSDS_WHERE | Structure |  |
| `ZONST_TABLES_ALV` | Structure to show table data in ALV | Structure |  |
| `ZONST_VARIANT_VTYPE` | Structure for VTYPE | Structure |  |
| `ZONST_WTABLE` | Structure for where | Structure |  |
| `ZONTA_DATAPRODC` | Data Product Classification | Table, delivery class A | Data product classification catalog (module, sub-module, E2E scenario, line of business, process group), offered as value help for entity tag TAG5. |
| `ZONTA_DOMAINS` | Domain | Table, delivery class A | Business domains (functional areas such as finance or order to cash) that group the entities; each one is also a log subobject. |
| `ZONTA_OBJ_OC` | Object Customizing for OneConnect. | Table, delivery class A | Entity header: domain, name, data type, trigger (object type, change document, output type or BTE event), own class, log type and tags. |
| `ZONTA_OC_ANYALIA` | Alias for Any Tables | Table, delivery class A | Aliases of the tables sent through ANY entities and through the pricing condition table (A table) sending. |
| `ZONTA_OC_AUTH` | Authorization object per Entity | Table, delivery class A | Authorization object and field values per entity, checked for the user when the entity is opened in the Data Modeler. |
| `ZONTA_OC_BATCH` | Batch information to create jobs for OneConnect | Table, delivery class A | Tracking of the background jobs that run entities: parent and child job, program, variant, periodicity and status. |
| `ZONTA_OC_COL_ALL` | Column Definition for OneConnect. | Table, delivery class A | Columns of each entity table (field, alias, key, selection and description flags, position); the current column model used to build the JSON. |
| `ZONTA_OC_COLUMNS` | Column Definition for OneConnect. | Table, delivery class A | Column configuration per domain and entity, read by ZONCL_FETCH_DATA_V2. See also ZONTA_OC_COL_ALL. |
| `ZONTA_OC_CONV` | Column Definition for OneConnect. | Table, delivery class A | Shorter technical names for entity field names longer than 27 characters, used in the generated structures and the JSON. |
| `ZONTA_OC_DDIC` | Table of  DDIC objects per Entity | Table, delivery class A | DDIC objects (structures and table types) generated for each entity, used to check, regenerate, transport and delete them. |
| `ZONTA_OC_ENDP` | EndPoint data for OneConnect | Table, delivery class A | Endpoints of each entity (SM59 destination, transmission medium, REST or [Apache Kafka®](https://kafka.apache.org/) type); the entity is sent to each one. |
| `ZONTA_OC_EVENTS` | Events for OneConnect | Table, delivery class A | Catalog of events that can trigger entities (BOR or class object types, RAP business objects, BTE events), checked by the event monitor. |
| `ZONTA_OC_FETCH_R` | Fetch Records for OneConnect | Table, delivery class A | Header record per event or send (sender object, event, domain, entity, destination, status), used for JSON reprocessing in ZONT_REPRO. |
| `ZONTA_OC_FETCHRP` | Items for Json | Table, delivery class A | Items of ZONTA_OC_FETCH_R: each JSON sent, with its result and status, stored when JSON_TO_DB is active or the send fails. |
| `ZONTA_OC_FILTERS` | Table of Variant Variables | Table, delivery class A | Fixed filters per entity variant and table, applied when the entity runs with that variant. |
| `ZONTA_OC_FRANGES` | Filters in ranges form for OneConnect | Table, delivery class A | Filter values as ranges (sign, option, low, high) per entity variant, table and field. |
| `ZONTA_OC_OTY_STR` | Structure definition to Object Type for OneConnect | Table, delivery class A | For each class-based event object type, the structure that maps the event key to the entity root table key. |
| `ZONTA_OC_PARAM` | Parameter Customizing for OneConnect | Table, delivery class A | Global OneConnect parameters: destinations, transmission medium, alias use, size and package limits, JSON storage, debugging and error handling. |
| `ZONTA_OC_RESERV` | Reserved words | Table, delivery class A | Reserved words (SQL keywords) that cannot be used as aliases; the Data Modeler adds a suffix to matching aliases. |
| `ZONTA_OC_VAR_IT` | OneConnect variant table | Table, delivery class A | Numeric values (sign, option, low, high) of dynamic variant lines, linked to ZONTA_OC_VARIANT. |
| `ZONTA_OC_VARDYN` | Dynamic Values for Dates OneConnect | Table, delivery class A | SAP dynamic date and time variables offered when defining dynamic variants, with their number of offset parameters. |
| `ZONTA_OC_VARIANT` | OneConnect variant table | Table, delivery class A | Variant definition per entity, table and field: fixed values or dynamic values (TVARVC variable or date and time calculation). |
| `ZONTA_RELATIONS` | Relation table for OneConnect | Table, delivery class C | Tables of each entity and their joins (parent table, join fields, join type, sequence, level, alias); sequence 1 is the root. |
| `ZONTA_SO_H` | header sales order | Table, delivery class A | Sample sales order header table used to show how custom tables are sent through an ANY entity. |
| `ZONTA_SO_ITEM` | sales order item | Table, delivery class A | Sample sales order item table, child of ZONTA_SO_H, used in the same custom table example. |
| `ZONTCONNECTBATCH` | INDX-Like Database Table | Table, delivery class A | Cluster table (INDX type) that stores the selection filters of background entity jobs. |
| `ZONTRSDSWHERE` | OneConnect long WHERE condition line | Structure | Long selection condition line (1,024 characters, based on SAP structure RSDSWHERE) used to pass dynamic selections within OneConnect. |

<a id="ttyp"></a>

## Table types

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZON_OC_TRSDSSELOPT` | Select options for OneConnect | row type RSDSSELOPT |  |
| `ZONTA_TT_VAR_IT` | Table type of zonta_oc_var_it | row type ZONTA_OC_VAR_IT |  |
| `ZONTA_TT_VARIANT` | Table type for zonta_oc_variant | row type ZONTA_OC_VARIANT |  |
| `ZONTT_COL_ALL` | Columns Table type | row type ZONTA_OC_COL_ALL |  |
| `ZONTT_COLUMNS` | Columns Table type | row type ZONTA_OC_COLUMNS |  |
| `ZONTT_COLUMNS_ALV_EXT` | Table type for ALV | row type ZONST_COLUMNS_ALV_EXT |  |
| `ZONTT_DD03P` | Table type dd03p  for OneConnect | row type DD03P |  |
| `ZONTT_E071` | Table type for E071 | row type E071 |  |
| `ZONTT_FILTERS` | Filters Table type | row type ZONTA_OC_FILTERS |  |
| `ZONTT_LOG_OTEL_CORR` | Correlation IDs | row type ZONST_LOG_OTEL_CORR |  |
| `ZONTT_OC_BTE` | Table type | row type ZONST_OC_BTE | Table of BTE event processing parameters. |
| `ZONTT_OC_COLUMNS` | Table type - ZONTA_OC_COLUMNS | row type ZONTA_OC_COLUMNS |  |
| `ZONTT_OC_DATE` | Date table | row type ZONST_OC_DATE |  |
| `ZONTT_OC_DDIC` | Table type for DDIC objects | row type ZONTA_OC_DDIC |  |
| `ZONTT_OC_ENDP` | Table type | row type ZONTA_OC_ENDP | Table of entity endpoints (rows of ZONTA_OC_ENDP). |
| `ZONTT_OC_LOG_EXT` | Table type | row type ZONST_OC_LOG_EXT | Table of extended log entries collected during a send for the OneConnect application log. |
| `ZONTT_OC_RSDS_SELOPT_T` | Table type for ranges | row type RSDSSELOPT |  |
| `ZONTT_OC_RSPARAMS_TT` | Table type for Variants | row type ZONST_OC_RSPARAMS |  |
| `ZONTT_POSITIONS` | Table to store positions | row type ZONST_POSITIONS |  |
| `ZONTT_RANGES` | Type table of ranges | row type ZONTA_OC_FRANGES |  |
| `ZONTT_RELATIONS` | Table type for Relations table | row type ZONTA_RELATIONS |  |
| `ZONTT_RESULT` | Execution Results | row type ZONST_RESULT |  |
| `ZONTT_RSDS_WHERE` | Table type RSDS_WHERE | row type ZONST_RSDS_WHERE |  |
| `ZONTT_WTABLE` | Table type for where | row type ZONST_WTABLE |  |
| `ZONTTRSDSWHERE` | Where Conditions | row type ZONTRSDSWHERE |  |

<a id="dtel"></a>

## Data elements

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZABAP_BOOLEAN` | Truth Value: True/False | domain ZABAP_BOOLEAN |  |
| `ZOND_STRING` | String |  |  |
| `ZOND_XSTRING` | XString | domain RAWSTRING |  |
| `ZONDE_ALIAS` | Use Alias | domain CHAR1 |  |
| `ZONDE_ALIASFLD` | Field Alias | domain ZONDO_ALIASFLD |  |
| `ZONDE_ALIASTAB` | Table Alias | domain CHAR54 |  |
| `ZONDE_COUNTER` | Counter. | domain INT3 |  |
| `ZONDE_CREATEAT` | Creation Time | domain TIMEST |  |
| `ZONDE_DE_RAW` | Raw value | domain ZONDO_RAW |  |
| `ZONDE_DESCFLD` | Field Description | domain CHAR120 |  |
| `ZONDE_DESCRIPTION` | Description | domain CHAR150 |  |
| `ZONDE_DESCRIPTIONS` | Description | domain ZONDO_DESCRIPTIONS |  |
| `ZONDE_DESCTAB` | Table Description | domain CHAR120 |  |
| `ZONDE_DOMAIN` | Domain | domain CHAR50 | Business domain (functional area such as finance) that groups entities; also the subobject of the OneConnect log. |
| `ZONDE_E2E` | E2E Solution Scenario | domain CHAR100 |  |
| `ZONDE_EVENTIDACTN` | Event ID Active | domain XFELD |  |
| `ZONDE_FIELD50` | Field 50 Char | domain CHAR50 |  |
| `ZONDE_FIELDM` | Field Main | domain CHAR120 | Join field of the parent table in an entity relation (ZONTA_RELATIONS). |
| `ZONDE_FIELDNAME_LONG` | Field Name | domain CHAR120 |  |
| `ZONDE_FIELDNAME1` | Field name part 1 | domain FDNAME | First 27 characters of a long field name, used to build a shorter technical name (ZONTA_OC_CONV). |
| `ZONDE_FIELDNAME2` | Field name part 2 | domain CHAR100 | Rest of a long field name after its first 27 characters (ZONTA_OC_CONV). |
| `ZONDE_FIELDS` | Field Secondary | domain CHAR120 | Join field of the child table in an entity relation (ZONTA_RELATIONS). |
| `ZONDE_ID` | ID | domain ZONDO_ID | Data Modeler ID of an entity or of its column set, taken from number ranges ZONR_ENTIT and ZONR_COL_A. |
| `ZONDE_IDJ` | ID Job | domain CHAR20 | Execution ID of a background entity run (date, time and suffix), key of the job tracking and of the stored filters. |
| `ZONDE_INDEX` | ID | domain NUM3 |  |
| `ZONDE_JOINTYP` | Join Type | domain ZONDO_JOINT |  |
| `ZONDE_JSON_ID` | JSON ID | domain NUMC10 |  |
| `ZONDE_KEYFLAG` | Key Flag | domain XFELD |  |
| `ZONDE_LEVEL` | Level | domain NUM2 |  |
| `ZONDE_LOB` | Line of Business(LoB) | domain CHAR100 |  |
| `ZONDE_MEMORY` | Memory Deleted | domain BOOLEAN |  |
| `ZONDE_MODULE` | Module | domain CHAR10 | Main SAP module code in the data product classification (ZONTA_DATAPRODC). |
| `ZONDE_OC_CDOBJECTCL` | Change doc. Object | domain OBJECTCL |  |
| `ZONDE_OC_COMMENTS` | Comments | domain CHAR88 |  |
| `ZONDE_OC_DESCRIPTION` | Description | domain CHAR250 |  |
| `ZONDE_OC_DURATION` | Duration in Secs | domain ZONDO_OC_NUM30 |  |
| `ZONDE_OC_ENDP_TYPE` | EndPoint Type | domain ZONDO_OC_ENDP_TYPE |  |
| `ZONDE_OC_EVENTID` | EventID | domain CHAR80 |  |
| `ZONDE_OC_KEY` | Key | domain CHAR20 |  |
| `ZONDE_OC_LEVEL` | Level | domain NUM3 | Nesting level of a table in the join hierarchy of an entity (ZONTA_RELATIONS). |
| `ZONDE_OC_LOG_TYPE` | Log Type | domain ZONDO_OC_LOG_TYPE |  |
| `ZONDE_OC_LOGID` | Execution ID | domain INT10 |  |
| `ZONDE_OC_MODE` | Execution mode | domain ZONDO_OC_MODE |  |
| `ZONDE_OC_NUM30` | Num30 | domain ZONDO_OC_NUM30 |  |
| `ZONDE_OC_REQ` | Number of Requests | domain ZONDO_OC_NUM30 |  |
| `ZONDE_OC_RSVARSVAR` | Variable type | domain ZONDO_OC_RSVARSVAR |  |
| `ZONDE_OC_RSVARSVARS` | Variable type | domain ZONDO_OC_RSVARSVARS |  |
| `ZONDE_OC_SAPVAR` | SAP Variable | domain CHAR50 |  |
| `ZONDE_OC_SIBFTYPEID` | Object Type | domain SIBFTYPEID |  |
| `ZONDE_OC_SIZE` | Size of JSON sent | domain ZONDO_OC_NUM30 |  |
| `ZONDE_OC_STATUS` | Status send json | domain ZOND_OC_STATUS |  |
| `ZONDE_OC_STATUS_HEADER` | Status send json | domain ZOND_OC_STATUS |  |
| `ZONDE_OC_TABNAME` | Table Name | domain AS4TAB |  |
| `ZONDE_OC_TABNAME_CONV` | Conversion Tablename | domain AS4TAB |  |
| `ZONDE_OC_TAG_DATA` | Tag Data | domain XFELD | Entity flag to add tags TAG1 to TAG5 to the properties section of the JSON. |
| `ZONDE_OC_TAG_METADATA` | Tag MetaData | domain XFELD | Entity flag to add tags TAG1 to TAG5 and the event ID fields to each data record of the JSON. |
| `ZONDE_OC_TAG1` | Tag1 | domain ZONDO_OC_TAG |  |
| `ZONDE_OC_TAG2` | Tag2 | domain ZONDO_OC_TAG | Free entity tag sent with its JSON. |
| `ZONDE_OC_TAG3` | Tag3 | domain ZONDO_OC_TAG | Free entity tag sent with its JSON. |
| `ZONDE_OC_TAG4` | Tag4 | domain ZONDO_OC_TAG | Free entity tag sent with its JSON. |
| `ZONDE_OC_TAG5` | Tag5 | domain ZONDO_OC_TAG | Entity tag sent with its JSON; the Data Modeler fills it with the data product classification prefix. |
| `ZONDE_OC_TRANSMEDIUM` | Transmission Medium | domain ZONDO_OC_TRANSMEDIUM |  |
| `ZONDE_OC_TRESENAME` | Reserved name | domain ZONDO_OC_OBJNAME |  |
| `ZONDE_OC_VERSION` | Object version | domain ZONDO_OC_DDPOSITION |  |
| `ZONDE_OFFSET1` | Offset 1 | domain ZONDO_OFFSET |  |
| `ZONDE_OFFSET2` | Offset 2 | domain ZONDO_OFFSET |  |
| `ZONDE_OPTIONF` | Option enabled? | domain XFELD |  |
| `ZONDE_PARENTREL` | Parent Relation | domain TABNAME |  |
| `ZONDE_PID` | Process ID | domain NUM3 |  |
| `ZONDE_POSITION` | Position | domain NUM2 |  |
| `ZONDE_POSNR` | Item Number | domain POSNR |  |
| `ZONDE_PROCESS` | Entity | domain CHAR40 |  |
| `ZONDE_PROCPREF` | ProcessID Prefix | domain CHAR12 | Process prefix (module and sub-module) that identifies a data product classification; stored in entity tag TAG5. |
| `ZONDE_REGISTROSN` | Number of Records | domain NUMC4 |  |
| `ZONDE_SELFLAG` | Selection Field | domain XFELD |  |
| `ZONDE_SEQUENCE` | Sequence | domain INT3 |  |
| `ZONDE_SIGN` | Sign | domain ZONDO_SIGN |  |
| `ZONDE_SKEYFLAG` | Secondary Key Flag | domain XFELD |  |
| `ZONDE_SMODULE` | Sub-Module | domain CHAR10 | SAP sub-module code in the data product classification (ZONTA_DATAPRODC). |
| `ZONDE_SOLPG` | Solution Process Group | domain CHAR100 |  |
| `ZONDE_STRING` | String | domain STRING |  |
| `ZONDE_SUBMNAME` | Submodule Name | domain CHAR100 |  |
| `ZONDE_SUBSEQUENCE` | Sub-Sequence | domain INT3 |  |
| `ZONDE_TAG1` | Tag1 | domain STRING |  |
| `ZONDE_TAG2` | Tag2 | domain STRING |  |
| `ZONDE_TAG3` | Tag3 | domain STRING |  |
| `ZONDE_TAG4` | Tag4 | domain STRING |  |
| `ZONDE_TAG5` | Tag5 | domain STRING |  |
| `ZONDE_TYPE` | Type of data | domain ZONDO_TIPE |  |
| `ZONDE_UPDATEAT` | Last Changed | domain TIMEST |  |
| `ZONDE_UPDATEDBY` | Updated By | domain USNAM |  |
| `ZONDE_UPDATEDON` | Updated on | domain DATS |  |
| `ZONDE_VDESC` | Variant Description | domain CHAR120 |  |
| `ZONDE_VTYPE` | Variant Type | domain ZONDO_VTYPE |  |
| `ZONDE_WHERE` | Where Clause |  |  |
| `ZONDE_WINDOW` | Window | domain ZONDO_WINDOW |  |

<a id="doma"></a>

## Domains

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZABAP_BOOLEAN` | Truth Value: True/False | CHAR 1 |  |
| `ZOND_OC_STATUS` | Status send json | CHAR 2 |  |
| `ZONDO_ALIASFLD` | Alias Fieldname | CHAR 60 |  |
| `ZONDO_DESCRIPTIONS` | Description | CHAR 60 |  |
| `ZONDO_ID` | ID for OneConnect | NUMC 6 |  |
| `ZONDO_JOINT` | Join Type | CHAR 10 |  |
| `ZONDO_OC_DDPOSITION` | Dictionary: Line item | NUMC 2 | Two-digit number used for the entity version. |
| `ZONDO_OC_ENDP_TYPE` | EndPoint Type | CHAR 1 |  |
| `ZONDO_OC_LOG_TYPE` | Log Type | CHAR 1 |  |
| `ZONDO_OC_MODE` | Execution Mode | CHAR 1 |  |
| `ZONDO_OC_NUM30` | Number30 | NUMC 30 |  |
| `ZONDO_OC_OBJNAME` | DD: Domain for SAP object name | CHAR 30 |  |
| `ZONDO_OC_RSVARSVAR` | Variable type | CHAR 1 |  |
| `ZONDO_OC_RSVARSVARS` | Variable type | CHAR 1 |  |
| `ZONDO_OC_TAG` | Tag | CHAR 200 |  |
| `ZONDO_OC_TRANSMEDIUM` | Transmission Medium | CHAR 1 |  |
| `ZONDO_OFFSET` | Offset | INT2 5 | Offset applied to a dynamic date or time variable in an entity variant. |
| `ZONDO_RAW` | RAW 3200 | RAW 3200 |  |
| `ZONDO_SIGN` | Sign | CHAR 1 | Plus or minus sign applied to an offset in a dynamic variant value. |
| `ZONDO_TIPE` | Type | CHAR 1 | Data category of an entity: master data, transactional data or configuration. |
| `ZONDO_VTYPE` | Variant type | CHAR 1 |  |
| `ZONDO_WINDOW` | Window | CHAR 1 | Number of offset parameters that a dynamic date or time variable takes: one or two. |

<a id="shlp"></a>

## Search helps

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONSH_BUS` | Search help for Change doc |  | Search help for event object types (ZONTA_OC_EVENTS), used in the event tables of the core and RAP packages. |
| `ZONSH_CHD` | Search help for Change doc |  | Search help for the change document object and object type of an entity, based on ZONTA_OC_EVENTS. |
| `ZONSH_DOMAIN` | Search help for domain |  | Search help for business domains (ZONTA_DOMAINS), used on the Data Modeler screens. |
| `ZONSH_FETCH_INSTID` | Search Help instid |  | Search help for object keys recorded in ZONTA_OC_FETCH_R, used in event reprocessing (ZONT_REPRO). |
| `ZONSH_FETCH_TYPEID` | Search Help typeid |  | Search help for object types recorded in ZONTA_OC_FETCH_R, used in event reprocessing (ZONT_REPRO). |
| `ZONSH_TABNAME` | Search help for Table name |  | Search help for table names, used on a Data Modeler screen. |

<a id="msag"></a>

## Message classes

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZON_CL_OC` |  | 130 messages | OneConnect message class: messages of the Data Modeler screens, entity generation and execution, sending, logs, Excel and variants. |

<a id="nrob"></a>

## Number range objects

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONR_COL_A` | ID for columns in ZONTA_OC_COL_ALL | number length from ZONDO_ID; intervals are not transported | Number range for column definition IDs; interval 01 must be created in SNUM. |
| `ZONR_ENTIT` | Entity for OneConnect | number length from ZONDO_ID; intervals are not transported | Number range for the IDs of entities created in the Data Modeler; interval 01 must be created in SNUM. |

<a id="tobj"></a>

## Table maintenance objects

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONT_INTCUSTC` | Internal customization | function group  | Maintenance object of the customizing view cluster ZONT_INTCUST (SM34). |
| `ZONTA_DATAPRODCS` | Data Product Classification | function group ZONFG_DOMAINS | SM30 maintenance of ZONTA_DATAPRODC: classification of SAP modules into end-to-end solution, line of business and process group. |
| `ZONTA_DOMAINSS` | Domain | function group ZONFG_ONECONNECT | SM30 maintenance of ZONTA_DOMAINS: business domains used as the first tag to group entities. |
| `ZONTA_OBJ_OCS` | Object Customizing for OneConnect. | function group ZONFG_ONECONNECT | SM30 maintenance of ZONTA_OBJ_OC, the entity header with its main settings. |
| `ZONTA_OC_ANYALIAS` | Alias for Any Tables | function group ZONFG_ONECONNECT | SM30 maintenance of ZONTA_OC_ANYALIA: table aliases for the ANY entity. |
| `ZONTA_OC_AUTHS` | Authorization object per Entity | function group ZONFG_ONECONNECT | SM30 maintenance of ZONTA_OC_AUTH: authorization object, fields and values per entity. |
| `ZONTA_OC_COL_ALLS` | Column Definition for OneConnect. | function group ZONFG_ONECONNECT | SM30 maintenance of ZONTA_OC_COL_ALL: columns, aliases and key or selection flags of the entity tables. |
| `ZONTA_OC_COLUMNSS` | Column Definition for OneConnect. | function group ZONFG_ONECONNECT | SM30 maintenance of ZONTA_OC_COLUMNS, the old column table replaced by ZONTA_OC_COL_ALL. |
| `ZONTA_OC_CONVS` | Column Definition for OneConnect. | function group ZONFG_ONECONNECT | SM30 maintenance of ZONTA_OC_CONV: additional column definitions per entity table, with source fields and alias. |
| `ZONTA_OC_DDICS` | Table of  DDIC objects per Entity | function group ZONFG_ONECONNECT | SM30 maintenance of ZONTA_OC_DDIC: DDIC objects generated for each entity. |
| `ZONTA_OC_ENDPS` | EndPoint data for OneConnect | function group ZONFG_ONECONNECT | SM30 maintenance of ZONTA_OC_ENDP: endpoints and transmission medium per domain and entity. |
| `ZONTA_OC_EVENTSS` | Events for OneConnect | function group ZONFG_ONECONNECT | SM30 maintenance of ZONTA_OC_EVENTS: catalog of supported events, checked by the event monitor. |
| `ZONTA_OC_FETCH_RS` | Fetch Records for OneConnect | function group ZONFG_OC_FETCH | SM30 maintenance of ZONTA_OC_FETCH_R: received events and their processing status. |
| `ZONTA_OC_OTY_STRS` | Structure definition to Object Type for OneConnect | function group ZFG_OC_OTY_STR | SM30 maintenance of ZONTA_OC_OTY_STR: key structure per object type for class-based events. |
| `ZONTA_OC_PARAMS` | Parameter Customizing for OneConnect | function group ZONFG_ONECONNECT | SM30 maintenance of ZONTA_OC_PARAM, the global parameters (also available through ZONT_OC_PARAM). |
| `ZONTA_OC_RESERVS` | Reserved words | function group ZONFG_ONECONNECT | SM30 maintenance of ZONTA_OC_RESERV: reserved words that cannot be used as names (for example AND, FROM). |
| `ZONTA_OC_VARDYNS` | Dynamic Values for Dates OneConnect | function group ZONFG_ONECONNECT | SM30 maintenance of ZONTA_OC_VARDYN: dynamic date variables available in variants. |
| `ZONTA_OC_VARIANTS` | OneConnect variant table | function group ZONFG_ONECONNECT | SM30 maintenance of ZONTA_OC_VARIANT: saved execution variants of entities. |
| `ZONTA_RELATIONSS` | Relation table for OneConnect | function group ZONFG_ONECONNECT | SM30 maintenance of ZONTA_RELATIONS: tables and joins of each entity. |

<a id="vcls"></a>

## View clusters

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONT_INTCUST` | Internal customization | objects: ZONTA_OBJ_OC, ZONTA_RELATIONS, ZONTA_OC_COL_ALL, ZONTA_OC_COLUMNS, ZONTA_OC_PARAM, ZONTA_OC_ANYALIA, ZONTA_DOMAINS, ZONTA_OC_RESERV, ZONTA_OC_AUTH, ZONTA_OC_CONV | View cluster with the Data Modeler customizing: entities, relations, columns, parameters, ANY aliases, domains, reserved words, authorizations and conversions. |

<a id="sobj"></a>

## BOR object types

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZBUS2075` | Internal Order SUB | events: CREATED_Z | Subtype of BUS2075 (internal order) with event CREATED_Z, raised when an internal order is saved. |
| `ZBUSONEPR` | Price Conditions | events: CREATED, DELETE, UPDATE | BOR object type for price condition records with events CREATED, UPDATE and DELETE, handled by ZONFM_COND_PRICE through the sample event linkages. |

<a id="enho"></a>

## Enhancement implementations

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONEI_INTERNAL_ORDER` | Internal order | HOOK_IMPL | Raises the internal order event (BOR type ZBUS2075) when an internal order is saved, for real-time sending. |

<a id="sxci"></a>

## Classic BAdI implementations

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZON_COND_SAVE` | OneConnect Price Condition Real Time | BAdI SD_COND_SAVE_A | Classic BAdI implementation (SD_COND_SAVE_A) that sends pricing condition records to OneConnect when they are saved. |
| `ZONIM_HRBAS00INFTY` | OneConnect | BAdI HRBAS00INFTY | Classic BAdI implementation (HRBAS00INFTY) that sends updated or deleted organizational management (PD) infotype records. |
| `ZONIM_HRPAD00INFTY` | OneConnect | BAdI HRPAD00INFTY | Classic BAdI implementation (HRPAD00INFTY) that sends saved or deleted personnel (PA) infotype records. |

<a id="sush"></a>

## Authorization default values

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONFM_COND_PRICE              RF` | Send price condition records (event receiver) to OneConnect |  | Authorization default values (SU24) of RFC function module ZONFM_COND_PRICE, with the S_RFC check marked as maintained. |
| `ZONFM_OC_PRICE_EVENT          RF` | PRICE CONDITION REAL TIME |  | SU24 entry of RFC function module ZONFM_OC_PRICE_EVENT, without authorization proposals. |
| `ZONFM_QUEUE_MANAGER           RF` | Send business object events (event receiver) to OneConnect |  | Authorization default values (SU24) of RFC function module ZONFM_QUEUE_MANAGER, the event receiver, with the S_RFC check marked as maintained. |

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

Apache Kafka and the Kafka logo are trademarks of the Apache Software Foundation. SAP, ABAP and the SAP logo are trademarks of SAP SE or an SAP affiliate company in Germany and other countries. Microsoft and Excel are trademarks of the Microsoft group of companies. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with the Apache Software Foundation, SAP SE, or Microsoft Corporation.
