**English** · [Español](../../es/02-installation/02-post-installation.md) | [↑ Installation](README.md) | [Documentation index](../README.md) | [Repository README](../../../README.md)

# Steps after the import

abapGit creates the development objects. The settings below live in SAP standard tables or are not transportable, so they are configured in each system. Set up only what you are going to use.

## 1. RFC destination to the Smart Gateway

The Data Modeler sends data over HTTP through an RFC destination of type G (`SM59`). Create it as described in [Endpoint customization (SM59)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/15-Endpoint_Customization_SM59.md) and, for a primary and a secondary endpoint, [High availability](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/11-SetUp_High_Availability_for_OneConnect.md). The name of the destination is set in the parameter `RFC_DESTINATION`.

The default destination name is `ONIBEX_KDOCS`. The sending engine uses it when `RFC_DESTINATION` has no entry, and it is the default value of the destination parameter in the sending classes and in the function module `ZONFM_ONE_CONNECT_BATCH`. To rely on that default, create a type G destination with that name in `SM59`. The FI real-time events (`ZONIBEX_BTE`) do not fall back to it: they need `RFC_DESTINATION` to name an existing type G destination; otherwise they write an error to the application log and send nothing.

## 2. Parameters

The parameter table `ZONTA_OC_PARAM` controls how the data is sent (destination, sizes, number of jobs, logging). See [Customizing parameters](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/06-Customizing_Parameters.md).

## 3. Number ranges

The number range objects `ZONR_ENTIT` (entities) and `ZONR_COL_A` (columns) are imported, but their intervals are not. Create the intervals in `SNRO` as described in [Configuring ID ranges](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/10-Configuring_ID_Ranges.md); without them, creating an entity ends with "PLEASE CONFIGURE Z RANGE".

## 4. Application log

The Data Modeler writes its log to the application log object `ZONI_OC`. Create it in `SLG0` with these subobjects: one per business domain, plus the technical ones marked with \*. The log can be reviewed with transaction `ZONT_OC_LOG`; see [Configuring and reviewing logs](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/07-Configuring_and_Reviewing_Logs.md).

| Subobject | Description |
|---|---|
| `ANY`* | ANY |
| `ASSET ACCOUNTING / M` | Asset Accounting / Management |
| `BTE_EVENT`* | BTE Events |
| `CUSTOMER SERVICE` | Customer Service |
| `ENVIRONMENT, HEALTH` | Environment, Health & Safety |
| `EXTENDED WAREHOUSE M` | Extended Warehouse Management |
| `FETCH_LOG`* | Log of send again json |
| `FINANCE` | FINANCE |
| `FORECAST TO PLAN` | Forecast To Plan |
| `GOVERNANCE, RISK & C` | Governance, Risk & Compliance |
| `HIRE TO RETIRE` | Hire To Retire |
| `HUMAN CAPITAL MANAGE` | HUMAN CAPITAL MANAGEMENT |
| `INVENTORY MANAGEMENT` | INVENTORY MANAGEMENT |
| `JSON_SEND`* | SAVE JSON SEND IN LOG |
| `LEAD TO CASH` | Lead To Cash |
| `MAKE TO ORDER / MAKE` | Make To Order / Make To Stock |
| `ORDER TO CASH` | ORDER TO CASH |
| `ORGANIZATIONAL STRUC` | ORGANIZATIONAL STRUCTURE |
| `PLANT MAINTENANCE` | PLANT MAINTENANCE |
| `PLANT TO PRODUCE` | PLANT TO PRODUCE |
| `PROCESS_LOG`* | Process Log |
| `PROCURE TO PAY` | Procure To Pay |
| `PRODUCT LIFECYCLE MA` | Product Lifecycle Management |
| `PROJECT SYSTEM` | Project System |
| `QUALITY MANAGEMENT` | Quality Management |
| `RAP_EVENT`* | Rap Events |
| `RECORD TO REPORT (R2` | Record To Report (R2R) |
| `SALES & OPERATIONS P` | Sales & Operations Planning |
| `SUPPLY CHAIN MANAGEM` | Supply Chain Management |
| `TREASURY & RISK MANA` | Treasury & Risk Management |
| `WAREHOUSE MANAGEMENT` | Warehouse Management |

## 5. Business Transaction Events (FI)

Real-time FI events use Business Transaction Events. In `FIBF`, create and activate the customer product `ZOCBTE` and assign the process function modules:

| Process | Function module |
|---|---|
| `00001030` | `ZONFM_PROCESS_00001030` |
| `00001320` | `ZONFM_PROCESS_00001320` |
| `00001421` | `ZONFM_PROCESS_00001421` |
| `00002310` | `ZONFM_PROCESS_00002310` |
| `RBUS1093` | `ZONFM_PROCESS_RBUS1093` |

See [SAP FI module – BTE events](https://help.onibex.com/portal/en/kb/articles/sap-fi-module-bte-events) and [how to configure and trigger real-time events using SAP BTE](https://help.onibex.com/portal/en/kb/articles/sap-fi-module-how-to-configure-and-trigger-real-time-events-using-sap-bte).

## 6. Event linkages

BOR and class events reach OneConnect through event type linkages (`SWE2`) whose receiver is the OneConnect queue manager. Create the linkages for the objects you are going to send. These are the linkages of the reference system:

| Category | Object type | Event | Receiver type | Receiver |
|---|---|---|---|---|
| BO | `BKPF` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BSEG` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS1001006` | `ASSIGNED` | `ONECONNECT_ASSIGNED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS1001006` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS1001006` | `VIEWCREATED` | `ONECONNECT_VIEWCREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS1006` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS1006` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS1006` | `DELETED` | `ONECONNECT_DELETED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2007` | `ASSIGNED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2007` | `CHANGEVAPLZ` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2007` | `COMPLETED` | `ONECONNECT_COMPLETED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2007` | `COMPLETED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2007` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2007` | `FINCONFIRMED` | `ONECONNECT_FINCONFIRMED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2007` | `RELEASED` | `ONECONNECT_RELEASED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2007` | `RELEASED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2031` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2031` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2031` | `DELETED` | `ONECONNECT_DELETED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2032` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2032` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2032` | `DELETED` | `ONECONNECT_DELETED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2032` | `DELETED` | `ONECONNECT_DELETE` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2034` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2034` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2034` | `DELETED` | `ONECONNECT_DELETED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2045` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2045` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2116` | `MAXDIFFERENCEEXCEEDED` | `ONECONNECT_MAXDIFFERENCEEXCEEDED` | `ZONFM_QUEUE_MANAGER` |
| BO | `LFA1` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `LFB1` | `ASSIGNED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `LFM1` | `BLOCKEDFORPURCHORG` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `LIKP` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `LIKP` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `LIKP` | `DELETED` | `ONECONNECT_DELETED` | `ZONFM_QUEUE_MANAGER` |
| BO | `MDMLFA1` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `VBRK` | `ASSIGNED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `VBRK` | `RELEASED` | `ONECONNECT_RELEASED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUS0015` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUS0015` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUS1011` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUS1031_2` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUS1031_2` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUS2075` | `CREATED_Z` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUSONEBOM` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUSONEBOM` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUSONEBOM` | `DELETED` | `ONECONNECT_DELETED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUSONEPR` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_COND_PRICE` |
| BO | `ZBUSONEPR` | `UPDATE` | `ONECONNECT_CHANGED` | `ZONFM_COND_PRICE` |
| BO | `ZBUSONNECT` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUSONNECT` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| CL | `CL_BILLOFMATERIAL_EVENT` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_BILLOFMATERIAL_EVENT` | `CREATED` | `ONECONNECT_CREATED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_BILLOFMATERIAL_EVENT` | `DELETED` | `ONECONNECT_DELETED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_BILLOFMATERIAL_EVENT` | `ITEMCHANGED` | `ONECONNECT_ITEMCHANGED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_BILLOFMATERIAL_EVENT` | `ITEMCREATED` | `ONECONNECT_ITEMCREATED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_BILLOFMATERIAL_EVENT` | `ITEMDELETED` | `ONECONNECT_ITEMDELETED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_CO_WF_PRODUCTION_ORDER` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_CO_WF_PRODUCTION_ORDER` | `CREATED` | `ONECONNECT_CREATED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_MDM_PRD_EVENTS` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_MM_PUR_WF_OBJECT_PO` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_MM_PUR_WF_OBJECT_PO` | `CREATED` | `ONECONNECT_CREATED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_MMIM_MATDOC_EVENT` | `CREATED` | `ONECONNECT_CREATED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_PP_WORK_CENTER_EVENT` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_PP_WORK_CENTER_EVENT` | `CREATED` | `ONECONNECT_CREATED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_PP_WORK_CENTER_EVENT` | `DELETED` | `ONECONNECT_DELETED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_SD_BIL_BD_EVENT` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_SD_BIL_BD_EVENT` | `CREATED` | `ONECONNECT_CREATED` | `ZONCL_QUEUE_MANAGER` |

BO = BOR object type; CL = ABAP class. See [Business events overview](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/Business_Events_Overview.md) and the events reference for each module in [User manuals](../03-user-manuals/README.md).

## 7. Transactions and roles

Grant the transactions and authorizations listed in [SAP transactions and roles](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/16-SAP_Transactions_and_Roles.md).

## 8. Optional: workflow template

Event-based sending can also use a workflow template (task type WS) created in `PFTC`; see [PFTC transaction – create and configure workflow events](https://help.onibex.com/portal/en/kb/articles/pfct-create-and-configure-workflow-events).

← Previous: [Importing the packages with abapGit](01-import-with-abapgit.md) · Next: [User manuals](../03-user-manuals/README.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP, SAP FI, ABAP and the SAP logo are trademarks of SAP SE or an SAP affiliate company in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE.