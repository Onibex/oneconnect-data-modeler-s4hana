**English** · [Español](../../../es/04-reference/06-object-list/zonibex-oneconnect-rap-event.md) | [↑ Object list](README.md) | [Documentation index](../../README.md) | [Repository README](../../../../README.md)

# Object list: `ZONIBEX_ONECONNECT_RAP_EVENT`

The development objects of the package, grouped by type. *Description in SAP* is the short text maintained in the system, with the product name written as OneConnect; *Purpose* says what the object is for.

| Object type | Count |
|---|---:|
| [Transactions](#tran) | 1 |
| [Programs](#prog) | 3 |
| [Classes](#clas) | 78 |
| [Interfaces](#intf) | 1 |
| [Tables and structures](#tabl) | 3 |
| [Data elements](#dtel) | 1 |
| [Search helps](#shlp) | 1 |

<a id="tran"></a>

## Transactions

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONT_RAPOE` | RAP - Orchestration Events | program ZONRE_OC_CONF_RAP_EO | Maintains the RAP orchestration rules and suppressions, loads them from Excel and cleans up the event log. |

<a id="prog"></a>

## Programs

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONRE_OC_CONF_RAP_EO` | RAP - Orchestration | Executable | Program of transaction ZONT_RAPOE: maintains the RAP orchestration rules and suppressions, loads them from Excel and cleans up the event log. |
| `ZONRE_OC_CONF_RAP_EO_I01` |  | Include | Include with the back and exit actions of the RAP orchestration screen. |
| `ZONRE_OC_CONF_RAP_EO_SPLIT_O01` |  | Include | Include that shows the selected rules in the split ALV of the RAP orchestration screen. |

<a id="clas"></a>

## Classes

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONCL_ATP_SP_RAPEVENTS_HANDLER` | RAP EVENT FROM Supply Protection |  | Sends supply protection RAP events (I_SUPPLYPROTECTIONTP) to OneConnect according to the orchestration rules: Created, Changed. |
| `ZONCL_CA_SIT_REO_HDL` | RAP EVENT FROM Situation Instances |  | Sends situation instance RAP events (C_SITNINSTANCETP) to OneConnect according to the orchestration rules: Created, Changed, Completed, Deleted. |
| `ZONCL_CORE_CC_REO_HDL` | RAP EVENT FROM Classification Characteristic |  | Sends classification characteristic RAP events (I_CLFNCHARCFORKEYDATETP) to OneConnect according to the orchestration rules: Created, Changed, Deleted. |
| `ZONCL_CORE_CCL_REO_HDL` | RAP EVENT FROM Classification Class |  | Sends classification class RAP events (I_CLFNCLASSFORKEYDATETP) to OneConnect according to the orchestration rules: Created, Changed, Deleted. |
| `ZONCL_FI_AB_RAPEVENTS_HANDLER` | RAP EVENT FROM ACCOUNTING BILLING |  | Sends billing document RAP events (R_BILLINGDOCUMENTTP) to OneConnect in real time: Created, Changed, Canceled. |
| `ZONCL_FI_BCT_REO_HDL` | RAP EVENT FROM QM CLEARING BROKER ALL TRANSACTIONS |  | Sends broker reconciliation clearing RAP events (C_BRKRRECNCLNCLRGBRKRTRANSALL) to OneConnect according to the orchestration rules: ProcessMatched. |
| `ZONCL_FI_BP_RAPEVENTS_HANDLER` | RAP EVENT FROM BUSINESS PARTNER |  | Sends business partner RAP events (I_BUSINESSPARTNERTP_2) to OneConnect in real time: Created, Changed. |
| `ZONCL_FI_BPUE_REO_HDL` | RAP EVENT FROM FI BUSINESS USER EVENT |  | Sends business user RAP events (C_BUSINESSUSEREVENT) to OneConnect according to the orchestration rules: Created, Deleted. |
| `ZONCL_LE_CRD_RAPEVENTS_HANDLER` | RAP EVENT FROM CUSTOMER RETURNS DELIVERY |  | Sends customer returns delivery RAP events (R_CUSTOMERRETURNSDELIVERYTP) to OneConnect in real time: Created, Changed, Deleted. |
| `ZONCL_LE_INB_RAPEVENTS_HANDLER` | RAP EVENT FROM INBOUND DELIVERY |  | Sends inbound delivery RAP events (R_INBOUNDDELIVERYTP) to OneConnect in real time: Created, Changed, Deleted. |
| `ZONCL_LE_JDC_RAPEVENTS_HANDLER` | RAP EVENT FROM JIT DELIVERY CONFIRMATION |  | Sends JIT delivery confirmation RAP events (R_JITDELIVCONFTP) to OneConnect in real time: Created. |
| `ZONCL_LE_JTI_RAPEVENTS_HANDLER` | RAP EVENT FROM JUST IN TIME INBOUND CALL |  | Sends JIT inbound call RAP events (R_JITINBOUNDCALLTP) to OneConnect in real time: Created, Changed. |
| `ZONCL_LE_JTO_RAPEVENTS_HANDLER` | RAP EVENT FROM OUTBOUND DELIVERY |  | Sends outbound delivery RAP events (R_OUTBOUNDDELIVERYTP) to OneConnect in real time: Created, Changed, Deleted. |
| `ZONCL_MM_INV_RAPEVENTS_HANDLER` | RAP EVENT FROM PHYSICAL INVENTORY |  | Sends physical inventory document RAP events (R_PHYSICALINVENTORYDOCUMENTTP) to OneConnect according to the orchestration rules: Created, Changed, Deleted, StockCounted, Posted. |
| `ZONCL_MM_MB_RAPEVENTS_HANDLER` | RAP EVENT FROM MATERIAL BOM |  | Sends maintenance BOM RAP events (R_MAINTBILLOFMATERIALTP) to OneConnect in real time: Created, Changed. |
| `ZONCL_MM_MD_RAPEVENTS_HANDLER` | RAP Events From Material Document BDEF |  | Sends material document RAP events (R_MATERIALDOCUMENTTP) to OneConnect in real time: Created, Canceled. |
| `ZONCL_MM_PC_RAPEVENTS_HANDLER` | RAP EVENT FROM PURCHASE CONTRACT |  | Sends purchase contract RAP events (R_PURCHASECONTRACTTP) to OneConnect in real time: Created, Changed. |
| `ZONCL_MM_PIN_RAPEVENTS_HANDLER` | RAP EVENT FROM PURCHASING INFO RECORD |  | Sends purchasing info record RAP events (R_PURCHASINGINFORECORDTP) to OneConnect in real time: Created, Changed. |
| `ZONCL_MM_PO_RAPEVENTS_HANDLER` | RAP EVENT FROM PURCHASE ORDER |  | Sends purchase order RAP events (R_PURCHASEORDERTP) to OneConnect in real time: Created, Changed, Approved (as object type R_PURCHASEORDERAP), ApprovalRejected, ItemChanged, ItemDeleted. |
| `ZONCL_MM_PR_RAPEVENTS_HANDLER` | RAP EVENT FROM PURCHASE REQUISITION |  | Sends purchase requisition RAP events (R_PURCHASEREQUISITIONTP) to OneConnect in real time: Created, Changed, Approved, Rejected. |
| `ZONCL_MM_PRO_RAPEVENTS_HANDLER` | RAP EVENT FROM MATERIAL MASTER |  | Sends product master RAP events (R_PRODUCTTP) to OneConnect in real time: Created, Changed. |
| `ZONCL_MM_PSL_REO_HDL` | RAP EVENT FROM Purchasing Source List |  | Sends source list RAP events (R_PURCHASINGSOURCELISTTP) to OneConnect according to the orchestration rules: Created, Changed, Deleted. |
| `ZONCL_MM_RES_RAPEVENTS_HANDLER` | RAP EVENT FROM RESERVATION |  | Sends reservation RAP events (R_RESERVATIONDOCUMENTHEADERTP) to OneConnect in real time: Created, Changed, Deleted. |
| `ZONCL_MM_SA_RAPEVENTS_HANDLER` | RAP EVENT FROM SCHEDULING AGREEMENT |  | Sends purchasing scheduling agreement RAP events (R_SCHEDGAGRMTHDRTP) to OneConnect in real time: Created, Changed, Released. |
| `ZONCL_MM_SES_RAPEVENTS_HANDLER` | RAP EVENT FROM SERVICE ENTRY SHEET |  | Sends service entry sheet RAP events (R_SERVICEENTRYSHEETTP) to OneConnect in real time: Created, Changed. |
| `ZONCL_MM_SL_RAPEVENTS_HANDLER` | RAP EVENT FROM SUPPLIER LIST |  | Sends supplier list RAP events (R_SUPPLIERLISTTP) to OneConnect in real time: Activated, Deactivated. |
| `ZONCL_MM_SLS_RAPEVENTS_HANDLER` | RAP EVENT FROM SOURCING SUPPLIER LIST |  | Sends sourcing supplier list RAP events (R_SOURCINGSUPPLIERLISTTP) to OneConnect in real time: Approved, ApprovalRejected. |
| `ZONCL_MM_SP_RAPEVENTS_HANDLER` | RAP EVENT FROM SOURCING PROJECT |  | Sends sourcing project RAP events (R_SOURCINGPROJECTTP) to OneConnect in real time: Created, Changed, Published, Completed, Canceled, Deleted. |
| `ZONCL_MM_SQ_RAPEVENTS_HANDLER` | RAP EVENT FROM SUPPLIER QUOTATION |  | Sends supplier quotation RAP events (R_SUPPLIERQUOTATIONTP) to OneConnect in real time: Submitted, Awarded, SuccssrDocCrted. |
| `ZONCL_OC_RAP_EO` | OneConnect - RAP Event Orchestration |  | Orchestration engine: decides whether an orchestrated RAP event is sent, applying the rules and suppressions, and logs each event. |
| `ZONCL_OC_RAP_EO_MGMT` | Management - RAP Event Orchestration Rec |  | Saves the orchestration rules and suppressions loaded from Excel and deletes old entries of the RAP event log. |
| `ZONCL_PLM_CM_REO_HDL` | RAP EVENT FROM Change Master |  | Sends change master RAP events (I_CHANGEMASTERTP) to OneConnect according to the orchestration rules: Created, Changed, Deleted. |
| `ZONCL_PLM_CR_REO_HDL` | RAP EVENT FROM PLM CHANGE RECORD |  | Sends change record RAP events (A_CHANGERECORD) to OneConnect according to the orchestration rules: Created, Changed. |
| `ZONCL_PLM_PSNH_REO_HDL` | RAP EVENT FROM Pure Substance Non Historic |  | Sends pure substance RAP events (R_PURESUBSTANCENONHISTORICTP) to OneConnect according to the orchestration rules: Created, Changed, Deleted. |
| `ZONCL_PLM_R_REO_HDL` | RAP EVENT FROM Recipe |  | Sends recipe RAP events (R_RECIPETP) to OneConnect according to the orchestration rules: Created, Changed, Deleted. |
| `ZONCL_PM_EQP_RAPEVENTS_HANDLER` | RAP EVENT FROM EQUIPMENT MASTER |  | Sends equipment RAP events (A_EQUIPMENT) to OneConnect according to the orchestration rules: Created, Changed. |
| `ZONCL_PM_EQUI_REO_HDL` | RAP EVENT FROM EQUIPMENT MASTER |  | Sends equipment RAP events (A_EQUIPMENT) to OneConnect according to the orchestration rules: created, changed, installed or dismantled. |
| `ZONCL_PM_FL_RAPEVENTS_HANDLER` | RAP EVENT FROM FUNCTIONAL LOCATION |  | Sends functional location RAP events (R_FUNCTIONALLOCATIONTP) to OneConnect in real time: Created, Changed. |
| `ZONCL_PM_MAP_RAPEVENTS_HANDLER` | RAP EVENT FROM MEASURING POINT |  | Sends measuring point RAP events (R_MEASURINGPOINTTP) to OneConnect in real time: Created, Changed, Deleted. |
| `ZONCL_PM_MB_RAPEVENTS_HANDLER` | RAP EVENT FROM MAINTENANCE BOM |  | Sends maintenance BOM RAP events (R_MAINTBILLOFMATERIALTP) to OneConnect in real time: Created, Changed. |
| `ZONCL_PM_MC_RAPEVENTS_HANDLER` | RAP EVENT FROM MAINT ORDER CONFIRMATION |  | Sends maintenance order confirmation RAP events (R_MAINTORDERCONFIRMATIONTP) to OneConnect in real time: Created, Canceled. |
| `ZONCL_PM_MD_RAPEVENTS_HANDLER` | RAP EVENT FROM MEASUREMENT DOCUMENT |  | Sends measurement document RAP events (R_MEASUREMENTDOCUMENTTP) to OneConnect in real time: Created, Changed. |
| `ZONCL_PM_MI_RAPEVENTS_HANDLER` | RAP EVENT FROM MAINTENANCE ITEM |  | Sends maintenance item RAP events (R_MAINTENANCEITEMTP) to OneConnect in real time: Created, Changed. |
| `ZONCL_PM_MOR_RAPEVENTS_HANDLER` | RAP EVENT FROM MAINTENANCE ORDER |  | Sends maintenance order RAP events (R_MAINTENANCEORDERTP) to OneConnect in real time: Approved, Rejected, Closed. |
| `ZONCL_PM_MP_RAPEVENTS_HANDLER` | RAP EVENT FROM MAINTENANCE PLANT |  | Sends maintenance plan RAP events (R_MAINTENANCEPLANTP) to OneConnect in real time: Created, Changed. |
| `ZONCL_PM_NOT_RAPEVENTS_HANDLER` | RAP EVENT FROM MAINTENANCE NOTIFICATION |  | Sends maintenance notification RAP events (R_MAINTENANCENOTIFICATIONTP) to OneConnect in real time: Created, SetToInProcess, Completed. |
| `ZONCL_PM_TL_RAPEVENTS_HANDLER` | RAP EVENT FROM MAINTENANCE TASK LIST |  | Sends maintenance task list RAP events (R_MAINTENANCETASKLISTTP) to OneConnect in real time: Created, Changed. |
| `ZONCL_PP_INP_RAPEVENTS_HANDLER` | RAP EVENT FROM ENTERPRISE PROJECT |  | Sends enterprise project RAP events (I_ENTERPRISEPROJECTTP_2) to OneConnect according to the orchestration rules: projects and project elements created, changed or deleted. |
| `ZONCL_PP_KCC_RAPEVENTS_HANDLER` | RAP EVENT FROM KANBAN CONTROL CYCLE |  | Sends kanban control cycle RAP events (R_KANBANCONTROLCYCLETP) to OneConnect in real time: Created, Changed, Deleted. |
| `ZONCL_PP_MRH_RAPEVENTS_HANDLER` | RAP EVENT FROM MASTER RECIPE NON HISTORIC |  | Sends master recipe RAP events (I_MASTERRECIPENONHISTORICHDRTP) to OneConnect in real time: Created, Changed, Deleted. |
| `ZONCL_PP_POR_RAPEVENTS_HANDLER` | RAP EVENT FROM PROCESS ORDER |  | Sends process order RAP events (R_PROCESSORDERTP) to OneConnect in real time: Created, Changed. |
| `ZONCL_PP_PRO_RAPEVENTS_HANDLER` | RAP EVENT FROM PRODUCTION ORDER |  | Sends production order RAP events (R_PRODUCTIONORDERTP) to OneConnect in real time: Created, Changed. |
| `ZONCL_PP_WOR_RAPEVENTS_HANDLER` | RAP EVENT FROM WORKCENTER |  | Sends work center RAP events (R_WORKCENTERTP) to OneConnect in real time: Created, Changed, Deleted. |
| `ZONCL_PS_PD_RAPEVENTS_HANDLER` | RAP EVENT FROM PROJECT DEFINITION |  | Sends project RAP events (R_PROJECTTP_2) to OneConnect in real time: project definitions, WBS elements and milestones created, changed or deleted. |
| `ZONCL_PS_PDE_RAPEVENTS_HANDLER` | RAP EVENT FROM PROJECT DEMAND |  | Sends project demand RAP events (I_PROJECTDEMANDTP) to OneConnect in real time: created, changed, deleted. |
| `ZONCL_PS_PN_RAPEVENTS_HANDLER` | RAP EVENT FROM PROJECT NETWORK |  | Sends project network RAP events (R_PROJECTNETWORKTP) to OneConnect in real time: networks and activities created, changed or deleted. |
| `ZONCL_QM_DEF_RAPEVENTS_HANDLER` | RAP EVENT FROM DEFECT |  | Sends defect RAP events (R_DEFECTTP) to OneConnect in real time: Created, Changed. |
| `ZONCL_QM_ILO_RAPEVENTS_HANDLER` | RAP EVENT FROM INSPECTION LOT |  | Sends inspection lot RAP events (R_INSPECTIONLOTTP) to OneConnect in real time: Created, Changed, Canceled. |
| `ZONCL_QM_IP_REO_HDL` | RAP EVENT FROM QM INSPECTION PLAN |  | Sends inspection plan RAP events (A_INSPECTIONPLAN) to OneConnect according to the orchestration rules: Created, Changed, Deleted. |
| `ZONCL_QM_QN_RAPEVENTS_HANDLER` | RAP EVENT FROM QUALITY NOTIFICATION |  | Sends quality notification RAP events (R_QLTYNOTIFICATIONTP) to OneConnect in real time: Created, Changed. |
| `ZONCL_QM_QP_RAPEVENTS_HANDLER` | RAP EVENT FROM QUALITY IN PROCUREMENT |  | Sends quality in procurement RAP events (R_QUALITYINPROCUREMENTTP) to OneConnect in real time: Created, Changed. |
| `ZONCL_QM_QP_REO_HDL` | RAP EVENT FROM QM A_QUALITYIN PROCUREMENT |  | Sends quality in procurement RAP events (A_QUALITYINPROCUREMENT) to OneConnect according to the orchestration rules: Created, Changed. |
| `ZONCL_QM_QT_RAPEVENTS_HANDLER` | RAP EVENT FROM QUALITY TASK |  | Sends quality task RAP events (R_QUALITYTASKTP) to OneConnect in real time: Created, Changed, Completed. |
| `ZONCL_SD_CM_RAPEVENTS_HANDLER` | RAP EVENT FROM CUSTOMER MATERIAL |  | Sends customer-material info record RAP events (R_CUSTOMERMATERIALTP) to OneConnect in real time: Created, Changed, Deleted. |
| `ZONCL_SD_CMR_RAPEVENTS_HANDLER` | RAP EVENT FROM CREDIT MEMO REQUEST |  | Sends credit memo request RAP events (R_CREDITMEMOREQUESTTP) to OneConnect in real time: Created, Changed, Deleted. |
| `ZONCL_SD_CR_RAPEVENTS_HANDLER` | RAP EVENT FROM CUSTOMER RETURN |  | Sends customer return RAP events (R_CUSTOMERRETURNTP) to OneConnect in real time: Created, Changed, Deleted. |
| `ZONCL_SD_DMR_RAPEVENTS_HANDLER` | RAP EVENT FROM DEBIT MEMO REQUEST |  | Sends debit memo request RAP events (R_DEBITMEMOREQUESTTP) to OneConnect in real time: Created, Changed, Deleted. |
| `ZONCL_SD_IND_RAPEVENTS_HANDLER` | RAP EVENT FROM INBOUND DELIVERY |  | Sends inbound delivery RAP events (R_INBOUNDDELIVERYTP) to OneConnect in real time: Created, Changed, Deleted. |
| `ZONCL_SD_PCR_RAPEVENTS_HANDLER` | RAP EVENT FROM CONDITION RECORD FOR PRICING IN PURCHASING |  | Sends purchasing pricing condition record RAP events (R_PURGPRCGCONDITIONRECORDTP) to OneConnect in real time: Created, Changed, Deleted. |
| `ZONCL_SD_PCRS_RAPEVENT_HANDLER` | RAP EVENT FROM CONDITION RECORD FOR PRICING IN SALES |  | Sends sales pricing condition record RAP events (R_SLSPRCGCONDITIONRECORDTP) to OneConnect in real time: Created, Changed, Deleted. |
| `ZONCL_SD_SBR_RAPEVENTS_HANDLER` | RAP EVENT FROM SALES BILLING DOCUMENT REQUEST |  | Sends billing document request RAP events (R_BILLINGDOCUMENTREQUESTTP) to OneConnect in real time: Created, Rejected, Deleted. |
| `ZONCL_SD_SC_RAPEVENTS_HANDLER` | RAP EVENT FROM SALES CONTRACT |  | Sends sales contract RAP events (R_SALESCONTRACTTP) to OneConnect in real time: Created, Changed, Deleted. |
| `ZONCL_SD_SIN_RAPEVENTS_HANDLER` | RAP EVENT FROM SALES INQUIRY |  | Sends sales inquiry RAP events (R_SALESINQUIRYTP) to OneConnect in real time: Created, Changed, Deleted. |
| `ZONCL_SD_SO_REO_HDL` | RAP EVENT FROM SALES ORDER |  | Sends sales order RAP events (R_SALESORDERTP) to OneConnect according to the orchestration rules: 23 header and item events, including status changes. |
| `ZONCL_SD_SOM_RAPEVENTS_HANDLER` | RAP EVENT FROM SALES DOCUMENT MASS CHANGE REQUEST |  | Sends sales document mass change request RAP events (R_SLSDOCMASSCHGREQUESTTP) to OneConnect in real time: Completed. |
| `ZONCL_SD_SOW_RAPEVENTS_HANDLER` | RAP EVENT FROM SALES ORDER WITHOUT CHARGE |  | Sends sales order without charge RAP events (R_SALESORDERWITHOUTCHARGETP) to OneConnect in real time: Created, Changed, Deleted. |
| `ZONCL_SD_SQ_RAPEVENTS_HANDLER` | RAP EVENT FROM SALES QUOTATION |  | Sends sales quotation RAP events (R_SALESQUOTATIONTP) to OneConnect in real time: Created, Changed, Deleted. |
| `ZONCL_SD_SSA_RAPEVENTS_HANDLER` | RAP EVENT FROM SALES SCHEDULING AGREEMENT |  | Sends sales scheduling agreement RAP events (R_SALESSCHEDGAGRMTTP) to OneConnect in real time: Created, Changed, Deleted. |

<a id="intf"></a>

## Interfaces

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONIF_OC_RAP_EVENTS` | Interface - RAP Events |  | Data types for loading orchestration rules and suppressions from Excel. |

<a id="tabl"></a>

## Tables and structures

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONTA_OC_RAP_R` | OneConnect - RAP Events Rules | Table, delivery class C | Orchestration rules: for each RAP behavior and event, the OneConnect object type to send and whether the rule is active. |
| `ZONTA_OC_RAP_RL` | OneConnect - RAP Events Log | Table, delivery class A | Log of orchestrated RAP events, with business key, time, user and status (processed for sending or suppressed). |
| `ZONTA_OC_RAP_RS` | OneConnect - RAP Events Rules - Suppressions | Table, delivery class C | Suppression rules: follow-up events of a behavior, marked as suppressed when the root event was already logged for the same instance. |

<a id="dtel"></a>

## Data elements

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONDE_OC_RAP_EVT` | RAP Event | domain CHAR40 |  |

<a id="shlp"></a>

## Search helps

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONSH_BDEF` | Class Names |  | Search help that lists the RAP behavior definitions for the behavior field of the orchestration rules. |

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP and the SAP logo are trademarks of SAP SE or an SAP affiliate company in Germany and other countries. Microsoft and Excel are trademarks of the Microsoft group of companies. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE or Microsoft Corporation.
