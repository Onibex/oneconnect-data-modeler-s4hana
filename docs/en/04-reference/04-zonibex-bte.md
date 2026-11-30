**English** · [Español](../../es/04-reference/04-zonibex-bte.md) | [↑ Reference](README.md) | [Documentation index](../README.md) | [Repository README](../../../README.md)

# ZONIBEX_BTE — FI real-time events through BTE

This package connects the OneConnect Data Modeler to the Business Transaction Events (BTE) of SAP FI. Its function modules are registered in transaction FIBF as Publish & Subscribe (P/S) modules of the customer product `ZOCBTE`, so SAP calls them when FI posts a document or saves certain master data. Each module sends to OneConnect the data of the Data Modeler entities configured for its event. Unlike BOR events, BTEs do not use an event type linkage in SWE2.

## What it does

- **BTE modules.** One `ZONFM_PROCESS_<event>` module per event, all in the function group `ZONFG_OC_BTE` (see the table below). They are assigned in FIBF to the customer product `ZOCBTE`, which must be active.
- **Entity per event.** Each module looks for the entities created in `ZONT_ONECM` with *Change Doc Obj* = `BTE_PROCESS` and *Object Type* = the BTE number; with no such entity, nothing is sent. The event catalog `ZONTA_OC_EVENTS` has the matching entries (BTE POST, BTE CLIENT, BTE SUPPLIER, BTE GL ACCOUNT MASTER DATA, BTE EXCHANGE RATES).
- **Only the affected record.** The first table of the entity is filtered by the key received from the BTE: the posted document, customer, vendor, G/L account or exchange rate. Entities for FI documents can also be based on a CDS view.
- **Sending on save.** The data is sent in the update task, when the SAP transaction saves its data: `ZONFM_BTE_PROCESS_ACCTDOC` for FI documents, `ZONFM_BTE_PROCESS_GL` for G/L accounts and `ZONFM_BTE_PROCESS` for customers, vendors and exchange rates.
- **Global parameters** (`ZONTA_OC_PARAM`). `RFC_DESTINATION` must be an SM59 HTTP destination (type G); otherwise an error is written to the application log (SLG1) and nothing is sent. `TRANSMISSION_MEDIUM` selects table format (T), KDOC (K) or both (B), and `USE_ALIAS` selects field aliases or technical names.
- **Deletions.** Only exchange rates (`RBUS1093`) are sent as deletions when they are deleted; all other events are sent as changes.

### BTE events handled

| BTE event | SAP process | Function module | Data sent |
|---|---|---|---|
| 00001030 | Posting an FI document (FB01, FB60, FB70) | `ZONFM_PROCESS_00001030` | Each posted document (company code, document number, fiscal year) |
| 00001050 | Posting an FI document through the accounting interface | `ZONFM_PROCESS_00001050` | Same as 00001030, with the entity defined for 00001030 |
| 00001320 | Customer master data | `ZONFM_PROCESS_00001320` | The customer (`KUNNR`) |
| 00001421 | Vendor master data | `ZONFM_PROCESS_00001421` | The vendor (`LIFNR`) |
| 00002310 | G/L account master data (FS01, FS02) | `ZONFM_PROCESS_00002310` | The account (`SAKNR`) in its company code (`BUKRS`) |
| RBUS1093 | Exchange rates (`TCURR`) created, changed or deleted | `ZONFM_PROCESS_RBUS1093` | The rate (rate type, from currency, to currency, valid-from date) |

To capture FI documents created from other applications (for example billing or invoice verification), event 00001050 must also be assigned to `ZONFM_PROCESS_00001050` in FIBF; it reuses the entity defined for 00001030.

## Main entry points

The package has no transactions or executable programs. SAP calls its modules from FI processes once they are registered in FIBF.

| Transaction or program | Purpose |
|---|---|
| FIBF › Settings › Products › …of a customer | Create the product `ZOCBTE` and mark it as active. |
| FIBF › Settings › P/S Modules › …of a customer | Assign each BTE event to its `ZONFM_PROCESS_<event>` module for the product `ZOCBTE`. |
| `ZONT_ONECM` (core package) | Create the entity with *Change Doc Obj* `BTE_PROCESS` and *Object Type* = BTE number. |
| FB01, FB60, FB70 | FI postings that raise BTE 00001030. |
| FS01, FS02 | G/L account maintenance that raises BTE 00002310. |
| `ZONRE_OC_CONFIG_EVENT_CHECK` (core package) | Event monitor that checks, among other things, that each BTE event of the catalog is assigned to `ZOCBTE` in `TBE34`. |

## Tables

The package has no tables of its own. It relies on:

| Table | Role | Kind |
|---|---|---|
| `ZONTA_OBJ_OC` (core package) | Entity header, with *Change Doc Obj* `BTE_PROCESS` and *Object Type* = BTE number. | configuration |
| `ZONTA_RELATIONS` (core package) | Tables of the entity; the first one is filtered by the BTE key. | configuration |
| `ZONTA_OC_PARAM` (core package) | Global parameters `RFC_DESTINATION`, `TRANSMISSION_MEDIUM` and `USE_ALIAS`. | configuration |
| `ZONTA_OC_EVENTS` (core package) | Event catalog, with the `BTE_PROCESS` entries. | configuration |
| `TBE24` (SAP) | Customer products of FIBF; `ZOCBTE` must be active. | configuration (SAP standard) |
| `TBE34` (SAP) | P/S modules of a customer: event → `ZONFM_PROCESS_*` for `ZOCBTE`. | configuration (SAP standard) |

## SAP standard objects used

| SAP object | Type | How it is used |
|---|---|---|
| 00001030, 00001050, 00001320, 00001421, 00002310, RBUS1093 | BTE P/S events | Each one calls its `ZONFM_PROCESS_<event>` module. |
| FIBF | Transaction | Product `ZOCBTE` and module assignment. |
| `BKPF` | Table (interface of 00001030 and 00001050) | Posted documents whose keys filter the entity. |
| `KNA1`, `KNB1`, `KNVV` | Tables (interface of 00001320) | Customer number used as filter. |
| `LFA1`, `LFB1`, `LFM1` | Tables (interface of 00001421) | Vendor number used as filter. |
| `SKA1`, `SKB1` | Tables (interface of 00002310) | Account and company code used as filter. |
| `TCURR` | Table (interface of RBUS1093) | Exchange rates created, changed and deleted. |
| `DDIF_TABL_GET` | Function module | Reads the key fields of the first table of the entity. |
| `CL_SADL_ENTITY_FACTORY` | Class | Reads the key of a CDS-based entity for FI documents. |
| `RFCDES` | Table | Checks that the RFC destination exists and is of type G. |

## Related user manuals

- How to configure and trigger real-time events using SAP BTE (SAP FI module): [Onibex Help Center](https://help.onibex.com/portal/en/kb/articles/sap-fi-module-how-to-configure-and-trigger-real-time-events-using-sap-bte)
- SAP FI module, BTE events: [Onibex Help Center](https://help.onibex.com/portal/en/kb/articles/sap-fi-module-bte-events)
- FI module events: [OneConnect documentation](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/FI_Module.md)
- Architecture and components (BTE among the real-time mechanisms): [OneConnect documentation](https://github.com/Onibex/oneconnect-docs/blob/main/Technical_Information/02-Architecture_and_Components.md)
- [Object list of this package](06-object-list/zonibex-bte.md)

← Previous: [ZONIBEX_ONECONNECT_BOR_EVENT](03-zonibex-oneconnect-bor-event.md) · Next: [ZONIBEX_BW](05-zonibex-bw.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP, SAP FI and the SAP logo are trademarks of SAP SE or an SAP affiliate company in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE.
