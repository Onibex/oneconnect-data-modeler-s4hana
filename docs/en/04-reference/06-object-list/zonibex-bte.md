**English** · [Español](../../../es/04-reference/06-object-list/zonibex-bte.md) | [↑ Object list](README.md) | [Documentation index](../../README.md) | [Repository README](../../../../README.md)

# Object list: `ZONIBEX_BTE`

The development objects of the package, grouped by type. *Description in SAP* is the short text maintained in the system, with the product name written as OneConnect; *Purpose* says what the object is for.

| Object type | Count |
|---|---:|
| [Function groups](#fugr) | 1 |

<a id="fugr"></a>

## Function groups

| Object | Description in SAP | Details | Purpose |
|---|---|---|---|
| `ZONFG_OC_BTE` | BTE function group | 11 function modules | Function group with the BTE modules (FIBF product ZOCBTE) that send FI documents and master data to OneConnect in real time. |
| &nbsp;&nbsp;&#8627; `ZONFM_BTE_PROCESS` | BTE process | function module | Sends the entity data of the customer, vendor or exchange rate received from a BTE when the transaction is saved. |
| &nbsp;&nbsp;&#8627; `ZONFM_BTE_PROCESS_ACCTDOC` | BTE process | function module | Sends the entity data of each posted FI document when the posting is saved. |
| &nbsp;&nbsp;&#8627; `ZONFM_BTE_PROCESS_GL` | BTE process | function module | Sends the entity data of a G/L account, by account and company code, when the account is saved. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00001030` | OneConnect: send FI documents when they are posted (BTE 00001030) | function module | BTE 00001030 module: sends FI documents to OneConnect when they are posted. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00001050` | OneConnect: send FI documents of the accounting interface (BTE 00001050) | function module | BTE 00001050 module: sends FI documents posted through the accounting interface, using the entity of event 00001030. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00001320` | OneConnect: send customer master data (BTE 00001320) | function module | BTE 00001320 module: sends customer master data to OneConnect when it is saved. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00001421` | OneConnect: send vendor master data (BTE 00001421) | function module | BTE 00001421 module: sends vendor master data to OneConnect when it is saved. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00002310` | OneConnect: send G/L account master data (BTE 00002310) | function module | BTE 00002310 module: sends G/L account master data to OneConnect when an account is saved (FS01, FS02). |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_RBUS1093` | OneConnect: send exchange rates (BTE RBUS1093) | function module | BTE RBUS1093 module: sends exchange rates (TCURR) to OneConnect when they are created, changed or deleted. |

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP and the SAP logo are trademarks of SAP SE or an SAP affiliate company in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE.
