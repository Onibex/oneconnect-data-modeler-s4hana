**English** · [Español](../../es/04-reference/01-zonibex-oneconnect.md) | [↑ Reference](README.md) | [Documentation index](../README.md) | [Repository README](../../../README.md)

# ZONIBEX_ONECONNECT — Core of the OneConnect Data Modeler

`ZONIBEX_ONECONNECT` is the main package of the OneConnect Data Modeler. In its customizing you model *entities* (a set of SAP tables or CDS views joined around a root table, with the columns to send), and its engine reads their data, builds the JSON messages (properties, metadata and body) and posts them over HTTP, through an SM59 destination, to the OneConnect Smart Gateway. Entities are sent in batch from background jobs, or in real time when SAP raises an event: workflow and class events, BAdIs, and the BTE and RAP events of the companion packages. Global parameters, the SLG1 application log and a reprocessing tool complete the cycle.

## What it does

- **Entity modeling.** The Data Modeler (`ZONT_ONECM`) is where entities are created, changed, cloned, transported and downloaded: their tables and joins, columns and aliases, filters, authorizations and the event that triggers them. Generating an entity creates its DDIC structures, and entity and column IDs come from the number ranges `ZONR_ENTIT` and `ZONR_COL_A`. The screen logic is in `ZONCL_OC_CUSTOMIZING`, and the model is stored in `ZONTA_OBJ_OC`, `ZONTA_RELATIONS`, `ZONTA_OC_COL_ALL`, `ZONTA_OC_ENDP`, `ZONTA_OC_AUTH` and `ZONTA_OC_DDIC`.
- **Variants and filters.** Execution variants (`ZONT_VARIANT`, `ZONCL_VARIANTS`) save fixed or dynamic selections per entity. Relative dates, SAP date and time selection variables and TVARVC variables are resolved at run time by `ZONCL_DYNAMIC_INTERPRETER`.
- **Sending engine.** `ZONCL_FETCH_DATA` is the main entry point, called by the Data Modeler, batch jobs and real-time triggers. The handler classes read the data, including CDS views and cluster tables, and build the JSON according to the transmission medium of each endpoint: `ZONCL_OC_TABLE_HANDLER` (T, flat JSON per table), `ZONCL_OC_KDOC_HANDLER` (K, one nested document per business object) or both (B), on top of the shared base `ZONCL_OC_BASE_HANDLER`. `ZONCL_OC_ANY_HANDLER` sends ANY entities in packages and with parallel workers. The JSON is posted to SM59 destinations of type G, with failover to a secondary destination. `ZONCL_FETCH_DATA_V2`, a self-contained version of the engine, still serves the HR and pricing-condition flows and custom programs.
- **Batch sending.** Running an entity in background from `ZONT_ONECM` creates `OC_<entity>` jobs (`ZONPG_ONECONNECT_BATCH`), tracked in `ZONTA_OC_BATCH`. For large volumes, `ZONT_BATCH_ENTITY` schedules an executor job (`ZONPG_OC_ANY_ENTITY`) that splits the run into parallel worker jobs, one per table (`ZONPG_OC_ANY_WORKER`).
- **Real-time sending.** SAP standard triggers call the engine: workflow events of BOR object types and classes (receivers `ZONFM_QUEUE_MANAGER` and `ZONCL_QUEUE_MANAGER`), output messages (routine `JSON_SEND` of the include `ZON_OC_NASTEDF0`, for a processing program of your own), and BAdI or enhancement implementations for pricing conditions, HR infotypes and internal orders. The package brings its own BOR object types (`ZBUSONEPR`, `ZBUS2075`). `ZONTA_OC_EVENTS` is the catalog of supported events, and `ZONRE_OC_CONFIG_EVENT_CHECK` checks the setup of each one and can create missing linkages. FI events arrive through [`ZONIBEX_BTE`](04-zonibex-bte.md) and RAP business events through [`ZONIBEX_ONECONNECT_RAP_EVENT`](02-zonibex-oneconnect-rap-event.md). An entity can also run its own class implementing `ZONIF_CODE` (template `ZONCL_SAMPLE_CODE`).
- **Parameters and customizing.** `ZONT_OC_PARAM` maintains the global parameters (`ZONTA_OC_PARAM`): main, secondary and observability destinations, transmission medium, alias use, message size and packaging, JSON storage and logging switches, and system tags. Business domains (`ZONTA_DOMAINS`) group the entities, and the data product classification (`ZONTA_DATAPRODC`) is part of the metadata sent. `ZONT_INTCUST` displays the internal customizing; the other tables are maintained in SM30.
- **Logs.** The engine writes to the application log (SLG1, object `ZONI_OC`, one subobject per business domain), which `ZONT_OC_LOG` displays. Optionally, the JSON sent is also written to the log (`ZONCL_JSON_SAVE_LOG`), and errors are sent as JSON to an observability destination (`RFC_OTEL`).
- **Reprocessing.** Each event or send is recorded with its status (`ZONTA_OC_FETCH_R`), and the JSON sent is kept (`ZONTA_OC_FETCHRP`) when JSON storage is active or the send fails. `ZONT_REPRO` lists these records to preview, resend (also to another destination) or delete them, and can run in background to reprocess errors.
- **Tools and administration.** `ZONT_OC_SYNCH_META` builds the metadata JSON of the selected entities; `ZONT_A_TABLE` registers or sends pricing condition tables; `ZONT_REGEN_ALL` regenerates the DDIC structures of entities into a transport request; `ZONT_OC_CONVERT` migrates the old column model; `ZONT_OC_DELMEM` cleans up after batch runs; `ZONT_DELETE` and `ZONPG_ONECONNECT_DELSING` delete entities; `ZONT_REORG` changes the original system of repository objects.
- **Custom programs and samples.** Custom ABAP programs can send Z tables or internal tables through `ZONCL_FETCH_DATA` or `ZONCL_FETCH_DATA_V2`. `Z_PROGRAM_CUD_ZTABLES` (tables `ZONTA_SO_H`, `ZONTA_SO_ITEM`) is an example.

## Main entry points

| Transaction or program | Purpose |
|---|---|
| `ZONT_ONECM` (`ZONPG_ONECONNECT_CUST_EXE`) | Data Modeler: model, generate, execute, transport, clone and download entities; menu access to the log, jobs (SM37), parameters and metadata. |
| `ZONT_VARIANT` (`ZONPG_ONECONNECT_CUST_EXE`) | Data Modeler entry on the variant selection screen. |
| `ZONT_OC_PARAM` (SM30) | Global parameters (`ZONTA_OC_PARAM`). |
| `ZONT_INTCUST` (SM34) | Display of the internal customizing: domains, entities, relations, columns, aliases, authorizations, parameters and reserved words. |
| SM30 | Maintenance of the event catalog (`ZONTA_OC_EVENTS`), class-event key layouts (`ZONTA_OC_OTY_STR`), endpoints (`ZONTA_OC_ENDP`), data product classification (`ZONTA_DATAPRODC`), dynamic date variables (`ZONTA_OC_VARDYN`) and other tables with a maintenance dialog. |
| Jobs `OC_<entity>` (`ZONPG_ONECONNECT_BATCH`) | Background execution of an entity started from `ZONT_ONECM`. |
| `ZONT_BATCH_ENTITY` (`ZONPG_OC_ANY_UI`) | Send an entity in batch, split into parallel jobs per table. |
| Job `ZOC_EXEC_*` (`ZONPG_OC_ANY_ENTITY`) | Executor: computes the root keys and launches the worker jobs. |
| Jobs `ZOC_ANY_<table>_*` (`ZONPG_OC_ANY_WORKER`) | Worker: sends one table of the entity for a package of keys. |
| Include `ZON_OC_NASTEDF0`, form `JSON_SEND` | Routine that sends an output message (NAST) to OneConnect; used from a processing program of your own that declares `NAST` and provides the form `FILL_NAST_PROTOCOL`. |
| `ZONRE_OC_CONFIG_EVENT_CHECK` (SE38) | Event setup monitor: checks each supported event and can create missing linkages. |
| `ZONT_OC_LOG` (`ZONRE_OC_DISPLAY_LOG`) | Application log viewer (object `ZONI_OC`). |
| `ZONT_REPRO` (`ZONRE_OC_FETCH_REPRO`) | Review and reprocess recorded events and their JSON; can run in background to reprocess errors. |
| `ZONT_OC_SYNCH_META` (`ZONRE_OC_SYNCH_METADATA`) | Metadata JSON of entities, download or preview. |
| `ZONT_A_TABLE` (`ZONPG_ONECONNECT_A_TABLES`) | Register pricing condition tables (`A<nnn>`) for the ANY entity, or send them. |
| `ZONT_REGEN_ALL` (`ZONPG_REGENERATE_ALL`) | Regenerate the DDIC structures of entities into a transport request. |
| `ZONT_OC_CONVERT` (`ZONPG_CONVERT_COLUMNS`) | Migrate column definitions from `ZONTA_OC_COLUMNS` to `ZONTA_OC_COL_ALL`. |
| `ZONT_OC_DELMEM` (`ZONPG_ONECONNECT_DELETE_MEM`) | Delete the filters stored for batch runs and close their job control entries. |
| `ZONT_DELETE` (`ZONPG_ONECONNECT_DELALL`) | Delete all entities (asks for confirmation). |
| `ZONPG_ONECONNECT_DELSING` (SE38) | Delete selected entities. |
| `ZONT_REORG` (`ZONPG_ONECONNECT_REORG`) | Change the original system and person responsible of repository objects. |
| `Z_PROGRAM_CUD_ZTABLES` (SE38) | Sample program that sends custom Z tables. |

## Tables

| Table | Role | Kind |
|---|---|---|
| `ZONTA_OBJ_OC` | Entity header: domain, name, data type (master, transactional, configuration), trigger (BOR or class object type, change document object, output type or BTE event), own class, log type and JSON tags. | configuration (entity model) |
| `ZONTA_RELATIONS` | Tables of each entity and how they are joined; sequence 1 is the root table. | configuration (entity model) |
| `ZONTA_OC_COL_ALL` | Columns of each entity table with alias, key, selection and description flags, and position. | configuration (entity model) |
| `ZONTA_OC_COLUMNS` | Column configuration per domain and entity, read by `ZONCL_FETCH_DATA_V2`. See also `ZONTA_OC_COL_ALL`. | configuration |
| `ZONTA_OC_CONV` | Shorter technical names for field names longer than 27 characters. | configuration (generated) |
| `ZONTA_OC_DDIC` | DDIC structures and table types generated for each entity, used to check, regenerate, transport and delete them. | configuration (generated) |
| `ZONTA_OC_ENDP` | Endpoints of each entity: SM59 destination, transmission medium (T table, K KDOC, B both) and endpoint type (REST or [Apache Kafka®](https://kafka.apache.org/)). | configuration |
| `ZONTA_OC_AUTH` | Authorization object and values checked when an entity is opened in the Data Modeler. | configuration |
| `ZONTA_OC_PARAM` | Global parameters in TVARVC layout: destinations (`RFC_DESTINATION`, `RFC_SECONDARY`, `RFC_OTEL`), transmission and aliases, volume and packaging, JSON storage and logging, system tags. | configuration (base content) |
| `ZONTA_DOMAINS` | Business domains that group entities (finance, order to cash, procure to pay, ANY...); each one is also an SLG1 subobject of `ZONI_OC`. | configuration (base content) |
| `ZONTA_DATAPRODC` | Data product classification by process (module and sub-module, E2E scenario, line of business), part of the metadata sent. | configuration (base content) |
| `ZONTA_OC_EVENTS` | Catalog of events that can trigger entities: BOR object types, class-based events, RAP business objects and BTE events. | configuration (base content) |
| `ZONTA_OC_OTY_STR` | For class-based events, the DDIC structure that splits the event key into the key fields of the root table. | configuration |
| `ZONTA_OC_RESERV` | SQL keywords not allowed as aliases. | configuration (base content) |
| `ZONTA_OC_ANYALIA` | Aliases of the tables sent through ANY entities and of condition tables. | configuration |
| `ZONTA_OC_VARIANT` | Variant lines per entity, table and field, with fixed or dynamic values. | configuration (variants) |
| `ZONTA_OC_VAR_IT` | Values of the dynamic variant lines. | configuration (variants) |
| `ZONTA_OC_FILTERS` | Fixed filter conditions per variant and table. | configuration (variants) |
| `ZONTA_OC_FRANGES` | Filter values as ranges per variant, table and field. | configuration (variants) |
| `ZONTA_OC_VARDYN` | SAP dynamic date and time variables offered in variants. | configuration (base content) |
| `ZONTA_OC_BATCH` | Background jobs started for entity runs, with status (R running, F finished, E error). | log / job control |
| `ZONTCONNECTBATCH` | Cluster table that hands the filters of a background run to the batch job. | temporary |
| `ZONTA_OC_FETCH_R` | Header per event or send: sender object, event, domain, entity, destination and status. | log / reprocessing |
| `ZONTA_OC_FETCHRP` | JSON sent per header, with return code, message and status (P processed, E error, R reprocessed). | log / reprocessing |
| `ZONTA_SO_H`, `ZONTA_SO_ITEM` | Sample sales order header and items, used to show how to send Z tables through an ANY entity. | application data (sample) |

## SAP standard objects used

| SAP object | Type | How it is used |
|---|---|---|
| `SD_COND_SAVE_A` | Classic BAdI | Implementation `ZON_COND_SAVE` sends the saved pricing condition records (tables `A<nnn>`) in real time through `ZONFM_OC_PRICE_EVENT`. |
| `HRPAD00INFTY` | Classic BAdI | Implementation `ZONIM_HRPAD00INFTY` sends PA infotype records when they are saved or deleted (`ZONFM_ONE_CONNECT_HCM`). |
| `HRBAS00INFTY` | Classic BAdI | Implementation `ZONIM_HRBAS00INFTY` sends PD infotype records when they are updated or deleted (`ZONFM_ONE_CONNECT_ORG`). |
| `SAPMKAUF`, form `SICHERN` | Implicit enhancement point | `ZONEI_INTERNAL_ORDER` raises `ZBUS2075` `CREATED_Z` when an internal order is saved. |
| `BUS2075` | BOR object type | `BUS2075` (internal order) is the supertype of `ZBUS2075`. |
| `SWE_EVENT_CREATE` | Function module | Raises the BOR events of the BAdI and enhancement implementations above. |
| Event type linkage (SWE2 / SWETYPV), receiver interface `SWETYPECOU`, `BI_EVENT_HANDLER_STATIC` | Workflow events | Receivers: `ZONFM_QUEUE_MANAGER` for BOR object types, `ZONCL_QUEUE_MANAGER` for class-based events and `ZONFM_COND_PRICE` for `ZBUSONEPR`. |
| `SWO_QUERY_KEYFIELDS` | Function module | Reads the key fields of a BOR object type to split the event key. |
| `CL_MDM_PRD_EVENTS`, `CL_MMIM_MATDOC_EVENT`, `CL_PP_WORK_CENTER_EVENT` | Event classes | Class-based events: the first two have specific handling in the engine; the key layouts `ZONST_MKPF` and `ZONST_CRHD` refer to the last two and are applied through `ZONTA_OC_OTY_STR`. |
| `CDPOS` | Table | Detects deletions from the change document behind an event. |
| Output determination (NAST, NACE) | Output processing | Form `JSON_SEND` of the include `ZON_OC_NASTEDF0` sends an output message from your own processing program and calls `ZONFM_OC_EVENTSEND`. |
| `SWFDEVTYP`, `SWFDEVENA`, `SWECDOBJ`, `TOJTB`, `SWOTLV`, `SEOCOMPO`, `VSEOCLASS`, `TBE34` | Tables | Read by `ZONRE_OC_CONFIG_EVENT_CHECK` to check, for each supported event, the event linkages, change document events (SWEC), BOR types (SWO1), classes and BTE (product `ZOCBTE`). |
| `KONH`, `KONP`, condition tables `A<nnn>` | Tables | Pricing conditions sent by `ZONFM_OC_PRICE_EVENT`, `ZONFM_COND_PRICE` and `ZONT_A_TABLE`; `KONH` (`KNUMH`) is also the key of the BOR type `ZBUSONEPR`. |
| `AUFK` | Table | Key of the BOR type `ZBUS2075` (`AUFNR`). |
| HR infotype tables `PA<nnnn>` and `HRP<nnnn>` | Tables | Infotype records sent by the HR flows. |
| SM59 destinations (type G), `RFCDES` | Connectivity | Destinations of `ZONTA_OC_PARAM` (`RFC_DESTINATION`, `RFC_SECONDARY`, `RFC_OTEL`) and `ZONTA_OC_ENDP`; their existence and type are checked in `RFCDES`. |
| `CL_HTTP_CLIENT` / `IF_HTTP_CLIENT` | Classes | HTTP POST of the JSON to the destination. |
| `/UI2/CL_JSON` | Class | JSON of the observability error log. |
| `CL_ABAP_GZIP` | Class | Compression of the stored JSON. |
| `BAL_LOG_CREATE`, `BAL_LOG_MSG_ADD`, `BAL_DB_SAVE`, `BAL_DB_SEARCH`, `BAL_DB_LOAD`, `BAL_LOG_HDR_READ`, `BAL_LOG_MSG_READ` | Application log | Write and display the SLG1 log, object `ZONI_OC`, with the business domains as subobjects. |
| `XCO_CP_BAL` / `IF_XCO_CP_BAL_LOG` | XCO library | SLG1 logs of the JSON sent and of reprocessing. |
| `DDIF_FIELDINFO_GET`, `DDIF_TABL_GET`, `DDIF_TTYP_GET`, `DD02L` | Dictionary | Table and field metadata, detection of cluster tables and table name search help. |
| `DDIF_TABL_PUT`, `DDIF_TABL_ACTIVATE`, `DDIF_TTYP_PUT`, `DDIF_TTYP_ACTIVATE`, `RS_DD_DELETE_OBJ`, `TR_TADIR_INTERFACE`, `RS_CORR_INSERT`, `TRINT_ORDER_CHOICE`, `TR_APPEND_TO_COMM_OBJS_KEYS`, `ENQUEUE_E_TRKORR`, `TRINT_TADIR_UPDATE` | Dictionary and transport system | Generate, activate and delete the DDIC structures of an entity, register them in a package and a transport request, and update TADIR in `ZONT_REORG`. |
| `CL_SADL_ENTITY_FACTORY`, `CL_DD_DDL_FIELD_TRACKER`, `DDL_OBJECT_NAMES` | CDS views | Key elements, base fields and SQL view of the CDS views used in entities. |
| `NUMBER_GET_NEXT` (SNUM) | Number ranges | Entity and column IDs (`ZONR_ENTIT`, `ZONR_COL_A`). |
| `AUTHORITY_CHECK` | Function module | Checks the authorization object and values of `ZONTA_OC_AUTH`. |
| `FREE_SELECTIONS_INIT`, `FREE_SELECTIONS_DIALOG` | Function modules | Filter dialog when running an entity and in `ZONT_BATCH_ENTITY`. |
| `TVARVC`, `RP_CALC_DATE_IN_INTERVAL`, `RP_LAST_DAY_OF_MONTHS`, `RS_VARI_V_INIT`, `RS_VARI_V_INIT_TIME`, `RS_VARI_V_SAVE`, `RS_TIME_INPUT` | Table and function modules | Variables, relative dates and date and time selection variables of dynamic variants; `TVARVC` is also the layout of `ZONTA_OC_PARAM`. |
| `JOB_OPEN`, `JOB_CLOSE`, `BP_START_DATE_EDITOR`, `GET_JOB_RUNTIME_INFO`, `TBTCO`, SM37 | Background processing | `OC_<entity>` and ANY jobs, job status checks and job display from the Data Modeler. |
| `INDX` | Cluster table | Hands selections and key packages to the ANY jobs; layout of `ZONTCONNECTBATCH`. |
| `GUI_UPLOAD`, `F4_FILENAME`, `CL_GUI_FRONTEND_SERVICES`, `CL_FDT_XL_SPREADSHEET`, Excel via OLE | Front-end files | Uploads (object lists; the workbook of RAP orchestration rules, `ZONCL_OC_UTILITY`) and downloads (metadata JSON, Excel). |
| `CL_DEMO_OUTPUT`, `CL_SALV_TABLE`, `REUSE_ALV_GRID_DISPLAY` | Display | JSON preview, sending summary and ALV lists. |
| SM30 / SM34 | Table maintenance | Generated maintenance dialogs and view cluster `ZONT_INTCUST`. |

## Related user manuals

- Entity creation and main customizing: [OneConnect documentation](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/01-Entity_Creation_and_Main_Customizing.md) · [Onibex Help Center](https://help.onibex.com/portal/en/kb/articles/sap-modeler-main-customizing-and-entity-creation)
- Uploading prepackaged entities: [OneConnect documentation](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/02-Uploading_Prepackaged_Entities.md) (feature reserved for the [full product](README.md))
- Mass updating entity fields with Excel: [OneConnect documentation](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/03-Mass_Updating_Entity_Fields.md) · [Onibex Help Center](https://help.onibex.com/portal/en/kb/articles/sap-data-modeler-mass-updating-entity-fields-excel) (feature reserved for the [full product](README.md))
- Entity execution in batch mode: [OneConnect documentation](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/04-Entity_Execution_Batch_Mode.md) · [Onibex Help Center](https://help.onibex.com/portal/en/kb/articles/sap-modeler-batch)
- Working with the ANY entity: [OneConnect documentation](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/05-Working_Entity_ANY.md) · [Onibex Help Center](https://help.onibex.com/portal/en/kb/articles/sap-data-modeler-any-entity)
- Customizing parameters: [OneConnect documentation](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/06-Customizing_Parameters.md) · [Onibex Help Center](https://help.onibex.com/portal/en/kb/articles/sap-data-modeler-customizing-parameters)
- Configuring and reviewing logs: [OneConnect documentation](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/07-Configuring_and_Reviewing_Logs.md) · [Onibex Help Center](https://help.onibex.com/portal/en/kb/articles/sap-data-modeler-logs)
- Working with variants: [OneConnect documentation](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/09-Working_with_Variants.md) · [Onibex Help Center](https://help.onibex.com/portal/en/kb/articles/sap-data-modeler-working-with-variants)
- Configuring ID ranges: [OneConnect documentation](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/10-Configuring_ID_Ranges.md) · [Onibex Help Center](https://help.onibex.com/portal/en/kb/articles/sap-data-modeler-configuring-id-ranges)
- High availability (secondary endpoint): [OneConnect documentation](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/11-SetUp_High_Availability_for_OneConnect.md) · [Onibex Help Center](https://help.onibex.com/portal/en/kb/articles/sap-data-modeler-set-up-high-availability-for-one-connect-for-sap)
- Reprocessing records: [OneConnect documentation](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/12-Reprocessing_Records.md) · [Onibex Help Center](https://help.onibex.com/portal/en/kb/articles/sap-data-modeler-reprocess-records)
- Sending Z tables from a custom program: [GitHub, ABAP RAP](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/13-Sending_Z_Tables_ABAP_RAP.md) · [GitHub, classic ABAP](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/14-Sending_Z_Tables_Classic_ABAP.md) · [Onibex Help Center](https://help.onibex.com/portal/en/kb/articles/sending-z-tables-via-sap-data-modeler-and-custom-z-program-for-classic-abap)
- RFC data sending guide with `ZONCL_FETCH_DATA_V2`: [Onibex Help Center](https://help.onibex.com/portal/en/kb/articles/rfc-data-sending-guide-zoncl-fetch-data-v2)
- Endpoint customization in SM59: [OneConnect documentation](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/15-Endpoint_Customization_SM59.md)
- SAP transactions and roles: [OneConnect documentation](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/16-SAP_Transactions_and_Roles.md)
- Output types as a real-time trigger (NACE): [Onibex Help Center](https://help.onibex.com/portal/en/kb/articles/output-types-configuration-alternative-for-bor-and-rap-events) (feature reserved for the [full product](README.md))
- Business events overview (BOR and RAP): [OneConnect documentation](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/Business_Events_Overview.md)
- Creating and configuring workflow events (PFTC): [Onibex Help Center](https://help.onibex.com/portal/en/kb/articles/pfct-create-and-configure-workflow-events)
- Adding new RAP events to the Data Modeler: [Onibex Help Center](https://help.onibex.com/portal/en/kb/articles/how-to-add-new-rap-events-to-the-data-modeler)
- [Object list of this package](06-object-list/zonibex-oneconnect.md)

← Previous: [Reference](README.md) · Next: [ZONIBEX_ONECONNECT_RAP_EVENT](02-zonibex-oneconnect-rap-event.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

Apache Kafka and the Kafka logo are trademarks of the Apache Software Foundation. SAP, ABAP and the SAP logo are trademarks of SAP SE or an SAP affiliate company in Germany and other countries. Microsoft and Excel are trademarks of the Microsoft group of companies. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with the Apache Software Foundation, SAP SE, or Microsoft Corporation.
