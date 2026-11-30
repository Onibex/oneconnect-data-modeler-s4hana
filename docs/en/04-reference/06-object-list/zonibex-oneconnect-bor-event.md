**English** · [Español](../../../es/04-reference/06-object-list/zonibex-oneconnect-bor-event.md) | [↑ Object list](README.md) | [Documentation index](../../README.md) | [Repository README](../../../../README.md)

# Object list: `ZONIBEX_ONECONNECT_BOR_EVENT`

The development objects of the package, grouped by type. *Description in SAP* is the short text maintained in the system, with the product name written as OneConnect; *Purpose* says what the object is for.

| Object type | Count |
|---|---:|
| [Programs](#prog) | 7 |
| [Classes](#clas) | 2 |
| [Function groups](#fugr) | 1 |
| [BOR object types](#sobj) | 6 |
| [Enhancement implementations](#enho) | 2 |
| [Classic BAdI implementations](#sxci) | 1 |
| [Customer enhancement projects](#cmod) | 1 |

<a id="prog"></a>

## Programs

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZBUS0015` |  | Subroutine pool | Implementation program of the BOR object type ZBUS0015 (profit center). |
| `ZBUS1011` |  | Subroutine pool | Implementation program of the BOR object type ZBUS1011 (bank). |
| `ZBUS1031_2` |  | Subroutine pool | Implementation program of the BOR object type ZBUS1031_2 (activity type). |
| `ZBUSBOM` |  | Subroutine pool | Implementation program of the BOR object type ZBUSBOM (material BOM). |
| `ZBUSMAITEM` |  | Subroutine pool | Implementation program of the BOR object type ZBUSMAITEM (maintenance item). |
| `ZBUSMEADOC` |  | Subroutine pool | Implementation program of the BOR object type ZBUSMEADOC (measurement document). |
| `ZXAISU05` |  | Include | Asset master user exit include that raises the BOR event BUS1022 CREATED for the fixed asset. |

<a id="clas"></a>

## Classes

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZCL_IM_ONIMPROJDEF_UPDATE` | Imp. class for BAdI imp. ZONIMPROJDEF_UPDATE |  | Raises the BOR event BUS2001 CREATED or CHANGED when a project definition is saved, so that it reaches OneConnect. |
| `ZONCL_CENTRAL_BOR_EVENT` | Central Point for BOR Event |  | Raises the CREATED and CHANGED BOR events of fixed assets (BUS1022), measurement documents (ZBUSMEADOC) and project definitions (BUS2001). |

<a id="fugr"></a>

## Function groups

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONFG_SWE` | Event Manager | 1 function module | Function group of the object type function module for change document events. |
| &nbsp;&nbsp;&#8627; `ZONFM_SWE_CD_OBJTYPE_FB` | Object type interface for change document events (no processing) | function module | Object type function module interface (SWEC) for change document events; it does not change the object type. |

<a id="sobj"></a>

## BOR object types

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZBUS0015` | Profit center | events: CHANGED, CREATED | Profit center BOR object type (subtype of BUS0015) with CREATED and CHANGED events, to send profit centers to OneConnect. |
| `ZBUS1011` | Bank | events: CHANGED, CREATED | Bank BOR object type (subtype of BUS1011) with CREATED and CHANGED events; the bank is sent without the country in its key. |
| `ZBUS1031_2` | Activity Type | events: CHANGED, CREATED | Activity type BOR object type, independent of BUS1031, with CREATED and CHANGED events, to send activity types to OneConnect. |
| `ZBUSBOM` | Material BOM | events: CHANGED, CREATED, DELETED | Material BOM BOR object type with CREATED, CHANGED and DELETED events. |
| `ZBUSMAITEM` | Maintenance Item | events: CHANGED, CREATED | Maintenance item BOR object type with CREATED and CHANGED events. |
| `ZBUSMEADOC` | Measurement Document | events: CHANGED, CREATED | Measurement document BOR object type with CREATED and CHANGED events, raised when measurement documents are saved. |

<a id="enho"></a>

## Enhancement implementations

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONEI_ASSET_BOR` | BOR EVENT | HOOK_IMPL | Enhancement of the SAP asset update (RA_ASSET_MODIFIKATION) that raises the BOR event BUS1022 CREATED or CHANGED for each asset. |
| `ZONIE_BOR_IK11_12` | BOR Event IK | HOOK_IMPL | Enhancement of the SAP measurement document update (TABLE_IMRG_UPDATE) that raises ZBUSMEADOC CREATED or CHANGED for each document. |

<a id="sxci"></a>

## Classic BAdI implementations

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONIMPROJDEF_UPDATE` | PROJECTDEF_UPDATE | BAdI PROJECTDEF_UPDATE | Implementation of the SAP BAdI PROJECTDEF_UPDATE that raises project definition events (BUS2001) for OneConnect. |

<a id="cmod"></a>

## Customer enhancement projects

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZON_BORE` |  | enhancements: AIST0002 | Enhancement project that activates the SAP user exit of the asset master (AIST0002). |

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP and the SAP logo are trademarks of SAP SE or an SAP affiliate company in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE.
