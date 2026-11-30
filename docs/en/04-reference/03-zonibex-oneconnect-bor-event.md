**English** · [Español](../../es/04-reference/03-zonibex-oneconnect-bor-event.md) | [↑ Reference](README.md) | [Documentation index](../README.md) | [Repository README](../../../README.md)

# ZONIBEX_ONECONNECT_BOR_EVENT — Custom BOR events

This package lets the OneConnect Data Modeler react in real time to business objects whose standard BOR (Business Object Repository) object type does not publish the event OneConnect needs. It adds custom BOR object types with `CREATED`, `CHANGED` and `DELETED` events, and hooks into standard SAP processes (a classic BAdI, two implicit enhancements and a user exit) to raise BOR events. The events reach OneConnect through the event type linkage (SWE2), whose receiver is the core function module `ZONFM_QUEUE_MANAGER` (package [`ZONIBEX_ONECONNECT`](01-zonibex-oneconnect.md)).

## What it does

- **Custom BOR object types.** `ZBUS0015`, `ZBUS1011`, `ZBUS1031_2`, `ZBUSBOM`, `ZBUSMAITEM` and `ZBUSMEADOC` (transaction SWO1), each with its implementation program. Two are subtypes of a standard object type; four are stand-alone types with their own key. See the table below.
- **Project definitions.** `ZONIMPROJDEF_UPDATE` implements the classic BAdI `PROJECTDEF_UPDATE` and raises `BUS2001` `CREATED` (new definition) or `CHANGED` (changed definition) when a project definition is saved.
- **Fixed assets.** The implicit enhancement `ZONEI_ASSET_BOR`, in the SAP asset update `RA_ASSET_MODIFIKATION`, raises `BUS1022` `CREATED` or `CHANGED` for each asset (key: company code, asset number and sub-number). The user exit include `ZXAISU05` of the enhancement project `ZON_BORE` also raises `BUS1022` `CREATED`.
- **Measurement documents.** The implicit enhancement `ZONIE_BOR_IK11_12`, in the SAP measurement document update `TABLE_IMRG_UPDATE`, raises `ZBUSMEADOC` `CREATED` for new documents and `CHANGED` for changed ones.
- **Central event helper.** `ZONCL_CENTRAL_BOR_EVENT` builds the object key and raises the events of fixed assets, measurement documents and project definitions.
- **Events raised by change documents.** The events of `ZBUS0015`, `ZBUS1011`, `ZBUS1031_2`, `ZBUSBOM` and `ZBUSMAITEM` are raised outside this package, usually by a change document linked to the object type in transaction SWEC. The event catalog `ZONTA_OC_EVENTS` pairs `ZBUS1011` with the change document object `BANK` and `ZBUSBOM` with `STUE`, and the event monitor `ZONRE_OC_CONFIG_EVENT_CHECK` checks the SWEC entry of each event of the catalog.

### BOR object types in this package

| Object type | Based on | Key fields | Events |
|---|---|---|---|
| `ZBUS0015` | Subtype of `BUS0015` Profit center | `CEPC-PRCTR`, `CEPC-KOKRS` | CREATED, CHANGED |
| `ZBUS1011` | Subtype of `BUS1011` Bank | `BNKA-BANKS`, `BNKA-BANKL` | CREATED, CHANGED |
| `ZBUS1031_2` | Stand-alone, activity type | `CSLA-KOKRS`, `CSLA-LSTAR` | CREATED, CHANGED |
| `ZBUSBOM` | Stand-alone, material BOM | `STZU-STLTY`, `STZU-STLNR` | CREATED, CHANGED, DELETED |
| `ZBUSMAITEM` | Stand-alone, maintenance item | `MPOS-WAPOS` | CREATED, CHANGED |
| `ZBUSMEADOC` | Stand-alone, measurement document | `IMRG-MDOCM` | CREATED, CHANGED |

### How the events reach OneConnect

1. A standard transaction saves the business object. A change document linked in SWEC, or the BAdI, enhancement or user exit of this package, raises the BOR event.
2. The event type linkage (SWE2) of the object type and event has receiver type `ONECONNECT_<EVENT>`, receiver function module `ZONFM_QUEUE_MANAGER` and the linkage activated. Without this linkage, the event does not reach OneConnect.
3. `ZONFM_QUEUE_MANAGER` identifies the object (for `ZBUS1011` it removes the bank country from the key) and, if the change document of the event records a deletion, sends the event as `DELETE`.
4. The OneConnect core sends the data of every Data Modeler entity whose *Object Type* is the BOR object type.

## Main entry points

The package has no transactions or executable programs. It runs inside standard SAP processes and is configured with standard transactions.

| Transaction or program | Purpose |
|---|---|
| BAdI `PROJECTDEF_UPDATE` (saving a project definition) | Raises `BUS2001` CREATED/CHANGED through `ZONIMPROJDEF_UPDATE`. |
| `RA_ASSET_MODIFIKATION` (fixed asset update) | Raises `BUS1022` CREATED/CHANGED through `ZONEI_ASSET_BOR`. |
| `TABLE_IMRG_UPDATE` (measurement document update, IK11/IK12) | Raises `ZBUSMEADOC` CREATED/CHANGED through `ZONIE_BOR_IK11_12`. |
| CMOD project `ZON_BORE` | Activates the user exit include `ZXAISU05`, which raises `BUS1022` CREATED. |
| SWO1 | Displays the custom BOR object types and their events. |
| SWEC | Links change document objects to object types and events. |
| SWE2 / SWETYPV | Event type linkage of each object type and event to `ZONFM_QUEUE_MANAGER`. |
| SWELS / SWEL | Switches on and displays the event trace. |
| `ZONRE_OC_CONFIG_EVENT_CHECK` (core package) | Event monitor that checks, for each event of `ZONTA_OC_EVENTS`, the object type, SWEC, SWE2 and the entity. |

## Tables

The package has no tables of its own. It relies on:

| Table | Role | Kind |
|---|---|---|
| `ZONTA_OBJ_OC` (core package) | Entity header; *Object Type* holds the BOR object type that triggers the entity. | configuration |
| `ZONTA_OC_EVENTS` (core package) | Catalog of the events (change document object and object type) that entities can use. | configuration |
| `SWFDEVTYP` (SAP) | Event type linkages maintained in SWE2. | configuration (SAP standard) |
| `CDPOS` (SAP) | Change document items, read to detect deletions. | application data (SAP standard) |

## SAP standard objects used

| SAP object | Type | How it is used |
|---|---|---|
| `BUS0015` | BOR object type (profit center) | Supertype of `ZBUS0015`. |
| `BUS1011` | BOR object type (bank) | Supertype of `ZBUS1011`. |
| `BUS1022` | BOR object type (fixed asset) | Events CREATED/CHANGED raised by `ZONEI_ASSET_BOR` and `ZXAISU05`. |
| `BUS2001` | BOR object type (project definition) | Events CREATED/CHANGED raised by `ZONIMPROJDEF_UPDATE`. |
| `PROJECTDEF_UPDATE` | Classic BAdI | Implemented by `ZONIMPROJDEF_UPDATE`. |
| `RA_ASSET_MODIFIKATION` (function group `A02S`) | Function module, implicit enhancement point at the end | Hosts `ZONEI_ASSET_BOR`. |
| `TABLE_IMRG_UPDATE` (function group `IMR1`) | Function module, implicit enhancement point at the end | Hosts `ZONIE_BOR_IK11_12`. |
| `AIST0002` | SAP enhancement (CMOD) | Member of the project `ZON_BORE` (asset master). |
| `SWE_EVENT_CREATE` | Function module | Raises the BOR events. |
| `ANLA`, `IMRG`, `PROJ` | Tables | Fixed asset, measurement document and project definition data used to build the event key. |
| SWO1, SWEC, SWE2 / SWETYPV, SWELS / SWEL | Transactions | Definition, configuration and monitoring of the events. |

## Related user manuals

- Business events in SAP, BOR and RAP: [OneConnect documentation](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/Business_Events_Overview.md)
- Module events: [FI](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/FI_Module.md) · [PM](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/PM_Module.md) · [PP](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/PP_Module.md) (GitHub) · [FI](https://help.onibex.com/portal/en/kb/articles/sap-fi-module-bor-and-rap-events) · [PM](https://help.onibex.com/portal/en/kb/articles/sap-pm-module-bor-and-rap-events) · [PP](https://help.onibex.com/portal/en/kb/articles/sap-pp-module-bor-and-rap-events) (Help Center)
- Creating and configuring workflow events, including the SWE2 linkage to `ZONFM_QUEUE_MANAGER`: [Onibex Help Center](https://help.onibex.com/portal/en/kb/articles/pfct-create-and-configure-workflow-events)
- SAP transactions and roles: [OneConnect documentation](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/16-SAP_Transactions_and_Roles.md) · [Onibex Help Center](https://help.onibex.com/portal/en/kb/articles/sap-transactions-and-roles-required-for-one-connect)
- [Object list of this package](06-object-list/zonibex-oneconnect-bor-event.md)

← Previous: [ZONIBEX_ONECONNECT_RAP_EVENT](02-zonibex-oneconnect-rap-event.md) · Next: [ZONIBEX_BTE](04-zonibex-bte.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP and the SAP logo are trademarks of SAP SE or an SAP affiliate company in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE.
