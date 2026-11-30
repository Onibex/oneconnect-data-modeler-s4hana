**English** · [Español](../../es/04-reference/05-zonibex-bw.md) | [↑ Reference](README.md) | [Documentation index](../README.md) | [Repository README](../../../README.md)

# ZONIBEX_BW — BW extractor and Data Lake customizing

`ZONIBEX_BW` holds the customizing of the BW extractors (DataSources) in OneConnect, packet size, key fields, filters and aliases, the customizing of the Data Lake, and the classes that build the JSON, post it and log the result. It also holds dictionary objects and the message class `ZON_CL_DL`, which the core package `ZONIBEX_ONECONNECT` uses. Extracting and sending the data of the extractors is reserved for the [full product](README.md).

## What it does

- **Extractor customizing** (SM30). Packet size (`ZONTA_CUST_DLEXT`), key fields (`ZONTA_DL_EXTKEY`), filter fields (`ZONTA_DL_EXTFILT`) and parameters such as `RFC_DESTINATION` and `USE_ALIAS` (`ZONTA_DL_PARAM`). `ZONRE_ONE_EXT_FILTERS` marks a DataSource field as selectable so it can be used as a filter.
- **Business-friendly aliases.** Table aliases (`ZONTA_DL_ALIAS`) and field aliases (`ZONTA_DL_COLUMNS`), maintained in SM30.
- **JSON, HTTP and log.** Classes for the sending of extractors, which is reserved for the [full product](README.md): `ZONCL_EXT_JSON_DOC` (JSON and HTTP) and `ZONCL_OC_EXT_PROCESS` (packets and application log, SLG1, object `ZONE_CONNECT`), with the messages of class `ZON_CL_DL`.
- **Data Lake customizing.** `ZONTA_CUST_DL` and `ZONTA_DATA_LAKE` hold the Data Lake settings (processes and tables) and are maintained in SM30.

## Main entry points

| Transaction or program | Purpose |
|---|---|
| `ZONRE_ONE_EXT_FILTERS` | Mark a DataSource field as selectable for filtering. |
| SM30 maintenance dialogs | `ZONTA_CUST_DLEXTS`, `ZONTA_DL_EXTKEYS`, `ZONTA_DL_EXTFILTS`, `ZONTA_DL_PARAMS`, `ZONTA_DL_ALIASS`, `ZONTA_DL_COLUMNSS`, `ZONTA_CUST_DLS`, `ZONTA_DATA_LAKES`. |

## Tables

| Table | Role | Kind |
|---|---|---|
| `ZONTA_CUST_DLEXT` | Records per JSON packet for each extractor (100 if not maintained). | configuration |
| `ZONTA_DL_EXTKEY` | Key fields per extractor, flagged as key in the data sent. | configuration |
| `ZONTA_DL_EXTFILT` | Filter field and filter type (date or fiscal period) per extractor. | configuration |
| `ZONTA_DL_PARAM` | Parameters of the extractor sending (`RFC_DESTINATION`, `USE_ALIAS`). | configuration |
| `ZONTA_DL_ALIAS` | Alias of a table or extractor, sent as entity name when aliases are active. | configuration |
| `ZONTA_DL_COLUMNS` | Field aliases per table or extractor. | configuration |
| `ZONTA_CUST_DL` | Data Lake settings per process: records per send, lock check retries and wait, log retention days. | configuration |
| `ZONTA_DATA_LAKE` | Data Lake tables and fields per change document object and message type, with table role and synchronization status. | configuration |

## SAP standard objects used

| SAP object | Type | How it is used |
|---|---|---|
| `ROOSFIELD` | Table | DataSource fields; `ZONRE_ONE_EXT_FILTERS` updates the selection flag of a field. |
| `CL_HTTP_CLIENT` | Class | HTTP POST of the JSON to the SM59 destination. |
| `BAL_LOG_CREATE`, `BAL_LOG_MSG_ADD`, `BAL_DB_SAVE` | Function modules | Application log `ZONE_CONNECT`. |

## Related user manuals

- Endpoint customization in SM59: [OneConnect documentation](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/15-Endpoint_Customization_SM59.md)
- [Object list of this package](06-object-list/zonibex-bw.md)

← Previous: [ZONIBEX_BTE](04-zonibex-bte.md) · Next: [Object list](06-object-list/README.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP, SAP BW, ABAP and the SAP logo are trademarks of SAP SE or an SAP affiliate company in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE.
