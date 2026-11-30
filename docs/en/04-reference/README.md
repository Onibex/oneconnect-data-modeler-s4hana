**English** · [Español](../../es/04-reference/README.md) | [↑ Documentation index](../README.md) | [Repository README](../../../README.md)

# Reference

What each package of the OneConnect Data Modeler is for, the SAP standard objects it builds on, and the list of its development objects. Each package page explains the package at a functional level; the object list gives one line per object.

> **Public edition.** Some features are not included in this repository and are reserved for customers who acquire the full OneConnect product: the graphical editor for the joins between the tables of an entity; the loading of the tables, columns and filters of the entities from Excel in the Data Modeler; the extraction and sending of BW extractors (DataSources), on screen, in the background and scheduled, with the extractor checker and the proposal of field aliases; and the processing programs for output messages (NACE). For the complete product, contact [contact@onibex.com](mailto:contact@onibex.com).

| # | Page | What it covers |
|---|---|---|
| 1 | [`ZONIBEX_ONECONNECT`](01-zonibex-oneconnect.md) | The OneConnect Data Modeler itself: entity modeling, batch and real-time sending, parameters, logs and reprocessing |
| 2 | [`ZONIBEX_ONECONNECT_RAP_EVENT`](02-zonibex-oneconnect-rap-event.md) | Real-time sending from the RAP business events of SAP S/4HANA, including the subpackage `ZONIBEX_ONECONNECT_RAP_EO` |
| 3 | [`ZONIBEX_ONECONNECT_BOR_EVENT`](03-zonibex-oneconnect-bor-event.md) | Custom BOR events for business objects that the SAP standard does not publish |
| 4 | [`ZONIBEX_BTE`](04-zonibex-bte.md) | Real-time FI events through Business Transaction Events |
| 5 | [`ZONIBEX_BW`](05-zonibex-bw.md) | Customizing of the BW extractors and the Data Lake, and dictionary objects and messages that the core uses |
| 6 | [Object list](06-object-list/README.md) | The development objects of each package, with its description in SAP and what it is for |

← Previous: [User manuals](../03-user-manuals/README.md) · Next: [`ZONIBEX_ONECONNECT`](01-zonibex-oneconnect.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP, SAP S/4HANA and the SAP logo are trademarks of SAP SE or an SAP affiliate company in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE.
