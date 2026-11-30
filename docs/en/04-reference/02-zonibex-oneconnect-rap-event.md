**English** · [Español](../../es/04-reference/02-zonibex-oneconnect-rap-event.md) | [↑ Reference](README.md) | [Documentation index](../README.md) | [Repository README](../../../README.md)

# ZONIBEX_ONECONNECT_RAP_EVENT — Real-time RAP business events

This package connects the OneConnect Data Modeler to the RAP business events that SAP S/4HANA raises for its standard business objects, such as purchase orders, sales documents, deliveries, maintenance orders and projects. Each handler class subscribes to one standard RAP behavior and, when SAP raises one of its events, asks the OneConnect core (package [`ZONIBEX_ONECONNECT`](01-zonibex-oneconnect.md)) to send in real time the entities configured for that object. RAP events exist only in SAP S/4HANA, so this package is part of the SAP S/4HANA version only. Its subpackage `ZONIBEX_ONECONNECT_RAP_EO` adds configurable rules that decide which events are sent.

## What it does

- **Classic RAP handlers.** 58 classes named `ZONCL_<module>_<object>_RAPEVENTS_HANDLER`, one per SAP behavior. They send the data of every entity whose *Object Type* is the behavior name, with the event as `CREATE`, `CHANGE` or `DELETE` (the purchase order handler also uses names such as `APPROVED` and `ITEMCHANGED`). Examples: `ZONCL_MM_PO_RAPEVENTS_HANDLER` (purchase order), `ZONCL_SD_CR_RAPEVENTS_HANDLER` (customer return), `ZONCL_PM_NOT_RAPEVENTS_HANDLER` (maintenance notification).
- **Orchestrated RAP handlers.** 18 classes, most named `ZONCL_<module>_<object>_REO_HDL`. The rules of the subpackage decide whether each event is sent and with which OneConnect object type; the RAP event name is sent as is. Examples: `ZONCL_SD_SO_REO_HDL` (sales order, 23 header and item events), `ZONCL_PM_EQUI_REO_HDL` (equipment), `ZONCL_PLM_CM_REO_HDL` (change master).
- **Coverage.** 73 standard SAP behaviors in Finance, logistics execution (deliveries, JIT), purchasing and inventory management, PLM, Plant Maintenance, production, Project System, Quality Management and Sales, plus classification, situation handling and supply protection. The complete list is in [SAP standard objects used](#sap-standard-objects-used).
- **Activation.** The behavior is registered in the event catalog `ZONTA_OC_EVENTS` (SM30), and an entity is created in `ZONT_ONECM` with the behavior name as *Object Type*. Orchestrated handlers also need an active rule in `ZONT_RAPOE`; the entity then uses the object type set in that rule.
- **Logging.** Every handler writes what it processed to the application log (SLG1, object `ZONI_OC`, subobject `RAP_EVENT`), with one external ID per handler, such as `PO` or `RAP_SO`.

### Subpackage `ZONIBEX_ONECONNECT_RAP_EO` — RAP events orchestration

The subpackage adds a configurable decision layer between a RAP event and the send to OneConnect. The orchestrated handlers ask the engine `ZONCL_OC_RAP_EO` whether the behavior and event are active and which OneConnect object type they are mapped to. The rules are maintained with transaction `ZONT_RAPOE`.

- **Rule check** (`ZONTA_OC_RAP_R`). An active rule must exist for the behavior and the RAP event. Otherwise the handler writes "Behavior … not configured / not active for event …" to SLG1 and sends nothing.
- **Entity check.** The object type of the rule must be the *Object Type* of a Data Modeler entity. Otherwise the log shows "RAP EVENT: … not configured in the One Connect process" and nothing is sent.
- **Suppressions** (`ZONTA_OC_RAP_RS`). An event can be declared as a follow-up of a root event of the same behavior. When the root event of the same instance is already in the log, the follow-up event is recorded as suppressed.
- **Event log** (`ZONTA_OC_RAP_RL`). One row per instance and event, with the business key, time, user and status (processed for sending or suppressed).
- **Rule maintenance** (`ZONT_RAPOE`, program `ZONRE_OC_CONF_RAP_EO`, class `ZONCL_OC_RAP_EO_MGMT`), in three modes:
  - *Report*: shows the rules of the selected behaviors and, with a double click, the suppressions of a rule; rules can be activated or deactivated and suppressions added.
  - *Load Excel*: loads rules and suppressions from a workbook with the sheets "Events" (behavior, event, OneConnect object type, active) and "Supress Event" (behavior, root event, event to suppress).
  - *Delete Log*: deletes the log entries older than the given number of seconds.
- **Search help.** `ZONSH_BDEF` lists the RAP behavior definitions for the behavior field of the rules.

## Main entry points

| Transaction or program | Purpose |
|---|---|
| RAP business events of SAP S/4HANA (no transaction) | SAP calls the handler classes when a subscribed behavior raises an event, for example when a purchase order is created. |
| `ZONT_RAPOE` (`ZONRE_OC_CONF_RAP_EO`) | Maintains the orchestration rules and suppressions, loads them from Excel and deletes old log entries. |
| `ZONT_ONECM` (core package) | Creates the entity whose *Object Type* is the RAP behavior or the object type of the rule. |
| SM30, table `ZONTA_OC_EVENTS` (core package) | Registers the RAP behavior in the event catalog. |
| SLG1, object `ZONI_OC`, subobject `RAP_EVENT` | Shows which events each handler processed and why an orchestrated event was not sent. |

## Tables

The package has no tables of its own; the subpackage has three. The handlers also use two tables of the core package.

| Table | Role | Kind |
|---|---|---|
| `ZONTA_OC_RAP_R` (subpackage) | Orchestration rules: behavior and RAP event → OneConnect object type, active flag. | configuration |
| `ZONTA_OC_RAP_RS` (subpackage) | Suppression rules linked to a root rule. | configuration |
| `ZONTA_OC_RAP_RL` (subpackage) | Log of orchestrated RAP events; cleaned up with the *Delete Log* mode of `ZONT_RAPOE`. | log |
| `ZONTA_OBJ_OC` (core package) | Data Modeler entities; the handlers look for an entity whose *Object Type* is the behavior name or the object type of the rule. | configuration |
| `ZONTA_OC_EVENTS` (core package) | Event catalog where each RAP behavior is registered before it is used in an entity. | configuration |

## SAP standard objects used

Framework and data sources:

| SAP object | Type | How it is used |
|---|---|---|
| RAP business events (`FOR EVENTS OF`, `FOR ENTITY EVENT`) | ABAP RAP | Subscription of each handler class to a standard behavior definition. |
| `CL_ABAP_BEHAVIOR_EVENT_HANDLER` | Class | Base class of the event handlers. |
| `XCO_CP_BAL` | Class (XCO library) | Writes the handler log to the application log (SLG1). |
| RAP behavior definitions (`BDEF`), `TADIR` | Repository objects, table | Listed by the search help `ZONSH_BDEF` for the orchestration rules. |

RAP behavior definitions the package subscribes to ("orch." = orchestrated handler, which needs a rule in `ZONT_RAPOE`):

| SAP object | Type | How it is used |
|---|---|---|
| `R_BILLINGDOCUMENTTP` | RAP behavior (FI/SD) | Billing document: Created, Changed, Canceled — `ZONCL_FI_AB_RAPEVENTS_HANDLER` |
| `I_BUSINESSPARTNERTP_2` | RAP behavior (FI) | Business partner: Created, Changed — `ZONCL_FI_BP_RAPEVENTS_HANDLER` |
| `C_BRKRRECNCLNCLRGBRKRTRANSALL` | RAP behavior (FI) | Broker reconciliation clearing: ProcessMatched — `ZONCL_FI_BCT_REO_HDL` (orch.) |
| `C_BUSINESSUSEREVENT` | RAP behavior (FI) | Business user events: Created, Deleted — `ZONCL_FI_BPUE_REO_HDL` (orch.) |
| `R_INBOUNDDELIVERYTP` | RAP behavior (LE) | Inbound delivery: Created, Changed, Deleted — `ZONCL_LE_INB_RAPEVENTS_HANDLER` and `ZONCL_SD_IND_RAPEVENTS_HANDLER` |
| `R_OUTBOUNDDELIVERYTP` | RAP behavior (LE) | Outbound delivery: Created, Changed, Deleted — `ZONCL_LE_JTO_RAPEVENTS_HANDLER` |
| `R_CUSTOMERRETURNSDELIVERYTP` | RAP behavior (LE) | Customer returns delivery: Created, Changed, Deleted — `ZONCL_LE_CRD_RAPEVENTS_HANDLER` |
| `R_JITDELIVCONFTP` | RAP behavior (LE) | JIT delivery confirmation: Created — `ZONCL_LE_JDC_RAPEVENTS_HANDLER` |
| `R_JITINBOUNDCALLTP` | RAP behavior (LE) | JIT inbound call: Created, Changed — `ZONCL_LE_JTI_RAPEVENTS_HANDLER` |
| `R_PURCHASEORDERTP` | RAP behavior (MM) | Purchase order: Created, Changed, Approved, ApprovalRejected, ItemChanged, ItemDeleted — `ZONCL_MM_PO_RAPEVENTS_HANDLER` (Approved is sent as object type `R_PURCHASEORDERAP`) |
| `R_PURCHASEREQUISITIONTP` | RAP behavior (MM) | Purchase requisition: Created, Changed, Approved, Rejected — `ZONCL_MM_PR_RAPEVENTS_HANDLER` |
| `R_PURCHASECONTRACTTP` | RAP behavior (MM) | Purchase contract: Created, Changed — `ZONCL_MM_PC_RAPEVENTS_HANDLER` |
| `R_SCHEDGAGRMTHDRTP` | RAP behavior (MM) | Purchasing scheduling agreement: Created, Changed, Released — `ZONCL_MM_SA_RAPEVENTS_HANDLER` |
| `R_PURCHASINGINFORECORDTP` | RAP behavior (MM) | Purchasing info record: Created, Changed — `ZONCL_MM_PIN_RAPEVENTS_HANDLER` |
| `R_PURCHASINGSOURCELISTTP` | RAP behavior (MM) | Source list: Created, Changed, Deleted — `ZONCL_MM_PSL_REO_HDL` (orch.) |
| `R_SUPPLIERLISTTP` | RAP behavior (MM) | Supplier list: Activated, Deactivated — `ZONCL_MM_SL_RAPEVENTS_HANDLER` |
| `R_SOURCINGSUPPLIERLISTTP` | RAP behavior (MM) | Sourcing supplier list: Approved, ApprovalRejected — `ZONCL_MM_SLS_RAPEVENTS_HANDLER` |
| `R_SOURCINGPROJECTTP` | RAP behavior (MM) | Sourcing project: Created, Changed, Published, Completed, Canceled, Deleted — `ZONCL_MM_SP_RAPEVENTS_HANDLER` |
| `R_SUPPLIERQUOTATIONTP` | RAP behavior (MM) | Supplier quotation: Submitted, Awarded, SuccssrDocCrted — `ZONCL_MM_SQ_RAPEVENTS_HANDLER` |
| `R_SERVICEENTRYSHEETTP` | RAP behavior (MM) | Service entry sheet: Created, Changed — `ZONCL_MM_SES_RAPEVENTS_HANDLER` |
| `R_PRODUCTTP` | RAP behavior (MM) | Product master: Created, Changed — `ZONCL_MM_PRO_RAPEVENTS_HANDLER` |
| `R_MATERIALDOCUMENTTP` | RAP behavior (MM) | Material document: Created, Canceled — `ZONCL_MM_MD_RAPEVENTS_HANDLER` |
| `R_RESERVATIONDOCUMENTHEADERTP` | RAP behavior (MM) | Reservation: Created, Changed, Deleted — `ZONCL_MM_RES_RAPEVENTS_HANDLER` |
| `R_PHYSICALINVENTORYDOCUMENTTP` | RAP behavior (MM) | Physical inventory document: Created, Changed, Deleted, StockCounted, Posted — `ZONCL_MM_INV_RAPEVENTS_HANDLER` (orch.) |
| `I_CHANGEMASTERTP` | RAP behavior (PLM) | Change master: Created, Changed, Deleted — `ZONCL_PLM_CM_REO_HDL` (orch.) |
| `A_CHANGERECORD` | RAP behavior (PLM) | Change record: Created, Changed — `ZONCL_PLM_CR_REO_HDL` (orch.) |
| `R_RECIPETP` | RAP behavior (PLM) | Recipe: Created, Changed, Deleted — `ZONCL_PLM_R_REO_HDL` (orch.) |
| `R_PURESUBSTANCENONHISTORICTP` | RAP behavior (PLM) | Pure substance (non-historic): Created, Changed, Deleted — `ZONCL_PLM_PSNH_REO_HDL` (orch.) |
| `A_EQUIPMENT` | RAP behavior (PM) | Equipment: Created, Changed, installed at or dismantled from a functional location or superior equipment — `ZONCL_PM_EQUI_REO_HDL` (orch.); Created and Changed also in `ZONCL_PM_EQP_RAPEVENTS_HANDLER` (orch.) |
| `R_FUNCTIONALLOCATIONTP` | RAP behavior (PM) | Functional location: Created, Changed — `ZONCL_PM_FL_RAPEVENTS_HANDLER` |
| `R_MAINTBILLOFMATERIALTP` | RAP behavior (PM) | Maintenance BOM: Created, Changed — `ZONCL_PM_MB_RAPEVENTS_HANDLER` and `ZONCL_MM_MB_RAPEVENTS_HANDLER` |
| `R_MEASURINGPOINTTP` | RAP behavior (PM) | Measuring point: Created, Changed, Deleted — `ZONCL_PM_MAP_RAPEVENTS_HANDLER` |
| `R_MEASUREMENTDOCUMENTTP` | RAP behavior (PM) | Measurement document: Created, Changed — `ZONCL_PM_MD_RAPEVENTS_HANDLER` |
| `R_MAINTENANCENOTIFICATIONTP` | RAP behavior (PM) | Maintenance notification: Created, SetToInProcess, Completed — `ZONCL_PM_NOT_RAPEVENTS_HANDLER` |
| `R_MAINTENANCEORDERTP` | RAP behavior (PM) | Maintenance order: Approved, Rejected, Closed — `ZONCL_PM_MOR_RAPEVENTS_HANDLER` |
| `R_MAINTORDERCONFIRMATIONTP` | RAP behavior (PM) | Maintenance order confirmation: Created, Canceled — `ZONCL_PM_MC_RAPEVENTS_HANDLER` |
| `R_MAINTENANCEPLANTP` | RAP behavior (PM) | Maintenance plan: Created, Changed — `ZONCL_PM_MP_RAPEVENTS_HANDLER` |
| `R_MAINTENANCEITEMTP` | RAP behavior (PM) | Maintenance item: Created, Changed — `ZONCL_PM_MI_RAPEVENTS_HANDLER` |
| `R_MAINTENANCETASKLISTTP` | RAP behavior (PM) | Maintenance task list: Created, Changed — `ZONCL_PM_TL_RAPEVENTS_HANDLER` |
| `R_PRODUCTIONORDERTP` | RAP behavior (PP) | Production order: Created, Changed — `ZONCL_PP_PRO_RAPEVENTS_HANDLER` |
| `R_PROCESSORDERTP` | RAP behavior (PP) | Process order: Created, Changed — `ZONCL_PP_POR_RAPEVENTS_HANDLER` |
| `R_WORKCENTERTP` | RAP behavior (PP) | Work center: Created, Changed, Deleted — `ZONCL_PP_WOR_RAPEVENTS_HANDLER` |
| `R_KANBANCONTROLCYCLETP` | RAP behavior (PP) | Kanban control cycle: Created, Changed, Deleted — `ZONCL_PP_KCC_RAPEVENTS_HANDLER` |
| `I_MASTERRECIPENONHISTORICHDRTP` | RAP behavior (PP) | Master recipe: Created, Changed, Deleted — `ZONCL_PP_MRH_RAPEVENTS_HANDLER` |
| `R_PROJECTTP_2` | RAP behavior (PS) | Project definition, WBS element and WBS milestone: created, changed, deleted — `ZONCL_PS_PD_RAPEVENTS_HANDLER` |
| `R_PROJECTNETWORKTP` | RAP behavior (PS) | Network and network activity: created, changed, deleted — `ZONCL_PS_PN_RAPEVENTS_HANDLER` |
| `I_PROJECTDEMANDTP` | RAP behavior (PS) | Project demand: created, changed, deleted — `ZONCL_PS_PDE_RAPEVENTS_HANDLER` |
| `I_ENTERPRISEPROJECTTP_2` | RAP behavior (PS) | Enterprise project and project element: created, changed, deleted — `ZONCL_PP_INP_RAPEVENTS_HANDLER` (orch.) |
| `R_INSPECTIONLOTTP` | RAP behavior (QM) | Inspection lot: Created, Changed, Canceled — `ZONCL_QM_ILO_RAPEVENTS_HANDLER` |
| `A_INSPECTIONPLAN` | RAP behavior (QM) | Inspection plan: Created, Changed, Deleted — `ZONCL_QM_IP_REO_HDL` (orch.) |
| `R_QLTYNOTIFICATIONTP` | RAP behavior (QM) | Quality notification: Created, Changed — `ZONCL_QM_QN_RAPEVENTS_HANDLER` |
| `R_DEFECTTP` | RAP behavior (QM) | Defect: Created, Changed — `ZONCL_QM_DEF_RAPEVENTS_HANDLER` |
| `R_QUALITYTASKTP` | RAP behavior (QM) | Quality task: Created, Changed, Completed — `ZONCL_QM_QT_RAPEVENTS_HANDLER` |
| `R_QUALITYINPROCUREMENTTP` | RAP behavior (QM) | Quality in procurement: Created, Changed — `ZONCL_QM_QP_RAPEVENTS_HANDLER` |
| `A_QUALITYINPROCUREMENT` | RAP behavior (QM) | Quality in procurement: Created, Changed — `ZONCL_QM_QP_REO_HDL` (orch.) |
| `R_SALESORDERTP` | RAP behavior (SD) | Sales order: 23 header and item events (Created, Changed, Deleted, ItemCreated, ItemChanged, ItemDeleted and status changes) — `ZONCL_SD_SO_REO_HDL` (orch.) |
| `R_SALESQUOTATIONTP` | RAP behavior (SD) | Sales quotation: Created, Changed, Deleted — `ZONCL_SD_SQ_RAPEVENTS_HANDLER` |
| `R_SALESINQUIRYTP` | RAP behavior (SD) | Sales inquiry: Created, Changed, Deleted — `ZONCL_SD_SIN_RAPEVENTS_HANDLER` |
| `R_SALESCONTRACTTP` | RAP behavior (SD) | Sales contract: Created, Changed, Deleted — `ZONCL_SD_SC_RAPEVENTS_HANDLER` |
| `R_SALESSCHEDGAGRMTTP` | RAP behavior (SD) | Sales scheduling agreement: Created, Changed, Deleted — `ZONCL_SD_SSA_RAPEVENTS_HANDLER` |
| `R_SALESORDERWITHOUTCHARGETP` | RAP behavior (SD) | Sales order without charge: Created, Changed, Deleted — `ZONCL_SD_SOW_RAPEVENTS_HANDLER` |
| `R_CUSTOMERRETURNTP` | RAP behavior (SD) | Customer return: Created, Changed, Deleted — `ZONCL_SD_CR_RAPEVENTS_HANDLER` |
| `R_CREDITMEMOREQUESTTP` | RAP behavior (SD) | Credit memo request: Created, Changed, Deleted — `ZONCL_SD_CMR_RAPEVENTS_HANDLER` |
| `R_DEBITMEMOREQUESTTP` | RAP behavior (SD) | Debit memo request: Created, Changed, Deleted — `ZONCL_SD_DMR_RAPEVENTS_HANDLER` |
| `R_BILLINGDOCUMENTREQUESTTP` | RAP behavior (SD) | Billing document request: Created, Rejected, Deleted — `ZONCL_SD_SBR_RAPEVENTS_HANDLER` |
| `R_CUSTOMERMATERIALTP` | RAP behavior (SD) | Customer-material info record: Created, Changed, Deleted — `ZONCL_SD_CM_RAPEVENTS_HANDLER` |
| `R_SLSPRCGCONDITIONRECORDTP` | RAP behavior (SD) | Sales pricing condition record: Created, Changed, Deleted — `ZONCL_SD_PCRS_RAPEVENT_HANDLER` |
| `R_PURGPRCGCONDITIONRECORDTP` | RAP behavior (MM/SD) | Purchasing pricing condition record: Created, Changed, Deleted — `ZONCL_SD_PCR_RAPEVENTS_HANDLER` |
| `R_SLSDOCMASSCHGREQUESTTP` | RAP behavior (SD) | Sales document mass change request: Completed — `ZONCL_SD_SOM_RAPEVENTS_HANDLER` |
| `I_CLFNCHARCFORKEYDATETP` | RAP behavior (classification) | Characteristic: Created, Changed, Deleted — `ZONCL_CORE_CC_REO_HDL` (orch.) |
| `I_CLFNCLASSFORKEYDATETP` | RAP behavior (classification) | Class: Created, Changed, Deleted — `ZONCL_CORE_CCL_REO_HDL` (orch.) |
| `C_SITNINSTANCETP` | RAP behavior (situation handling) | Situation instance: Created, Changed, Completed, Deleted — `ZONCL_CA_SIT_REO_HDL` (orch.) |
| `I_SUPPLYPROTECTIONTP` | RAP behavior (ATP) | Supply protection: Created, Changed — `ZONCL_ATP_SP_RAPEVENTS_HANDLER` (orch.) |

## Related user manuals

- Business events overview (BOR and RAP): [OneConnect documentation](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/Business_Events_Overview.md)
- Entities and the RAP event of each one, by module: [FI](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/FI_Module.md) · [MM](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/MM_Module.md) · [PM](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/PM_Module.md) · [PP](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/PP_Module.md) · [QM](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/QM_Module.md) · [SD](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/SD_Module.md)
- Adding new RAP events to the Data Modeler: [Onibex Help Center](https://help.onibex.com/portal/en/kb/articles/how-to-add-new-rap-events-to-the-data-modeler)
- Entity creation and main customizing (the *Object Type* of the entity): [OneConnect documentation](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/01-Entity_Creation_and_Main_Customizing.md)
- Configuring and reviewing logs: [OneConnect documentation](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/07-Configuring_and_Reviewing_Logs.md)
- Identifying compatible CDS views: [OneConnect documentation](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/08-Identifying_Compatible_CDS_Views.md)
- Output types as an alternative when a business object has no suitable RAP event: [Onibex Help Center](https://help.onibex.com/portal/en/kb/articles/output-types-configuration-alternative-for-bor-and-rap-events)
- [Object list of this package](06-object-list/zonibex-oneconnect-rap-event.md) (includes the subpackage `ZONIBEX_ONECONNECT_RAP_EO`)

← Previous: [ZONIBEX_ONECONNECT](01-zonibex-oneconnect.md) · Next: [ZONIBEX_ONECONNECT_BOR_EVENT](03-zonibex-oneconnect-bor-event.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP, SAP S/4HANA, ABAP and the SAP logo are trademarks of SAP SE or an SAP affiliate company in Germany and other countries. Microsoft and Excel are trademarks of the Microsoft group of companies. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE or Microsoft Corporation.
