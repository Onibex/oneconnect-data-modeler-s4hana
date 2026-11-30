**English** · [Español](../../es/01-overview/README.md) | [↑ Documentation index](../README.md) | [Repository README](../../../README.md)

# Overview

What the OneConnect Data Modeler is, how the five packages of this repository relate to each other, and what they require from the SAP system.

## What the OneConnect Data Modeler is

**OneConnect** is *the Real-Time Data Bridge for SAP S/4HANA*. It moves SAP data to cloud destinations in three phases, described in the OneConnect documentation hub, [`Onibex/oneconnect-docs`](https://github.com/Onibex/oneconnect-docs):

```
Phase 1: Model  →  Phase 2: Activate  →  Phase 3: Connect
Data Modeler       Smart Gateway         Apache Kafka connectors
```

The **OneConnect Data Modeler** is Phase 1, *Model*: a visual, low-code tool installed inside your SAP system. In it you design **SAP Data Products**, business entities such as Customer, Sales Order or Delivery, built by joining SAP tables and CDS views around a root table, with the fields to send, business-friendly aliases and filters. The Data Modeler then sends the data and metadata of those entities to the OneConnect **Smart Gateway** (Phase 2), which turns them into [Apache Kafka®](https://kafka.apache.org/) topics and Apache Avro schemas for the destinations of Phase 3.

This repository holds the ABAP source code of the OneConnect Data Modeler for **SAP S/4HANA**. Inside the SAP system, the code:

- **Models entities.** Transaction `ZONT_ONECM` creates and maintains entities: their tables and joins, the columns and aliases, filters and variants, authorizations and the event that triggers each one. Generating an entity creates its DDIC structures.
- **Sends in batch.** Entities run in background jobs for initial loads and scheduled refreshes; large volumes can be split into parallel jobs, one per table.
- **Sends in real time.** Entities are sent when SAP raises an event: BOR and class-based workflow events, RAP business events, Business Transaction Events (BTE) of FI and BAdI implementations in standard processes.
- **Builds and posts JSON.** Each send is a JSON message with properties, metadata and body, in table format (one flat record per table), as a nested document per business object (KDOC) or both. It is posted over HTTP through an SM59 destination of type G, with failover to a secondary destination.
- **Logs and reprocesses.** Global parameters, the SLG1 application log and a reprocessing tool for failed or repeated sends complete the cycle.

How to use these functions day to day is covered by the [user manuals](../03-user-manuals/README.md). What each package contains, object by object, is in the [reference](../04-reference/README.md).

## Packages and how they relate

The code is split into five ABAP packages, one folder each under [`abap/`](../../../abap):

| Package | What it does | Objects |
|---|---|---:|
| [`ZONIBEX_ONECONNECT`](../04-reference/01-zonibex-oneconnect.md) | The core of the OneConnect Data Modeler: entity modeling, the sending engine, batch and real-time sending, parameters, logs and reprocessing | 367 |
| [`ZONIBEX_BW`](../04-reference/05-zonibex-bw.md) | Customizing of the BW extractors and the Data Lake, and dictionary objects and messages that the core uses | 95 |
| [`ZONIBEX_ONECONNECT_BOR_EVENT`](../04-reference/03-zonibex-oneconnect-bor-event.md) | Custom BOR object types and events for business objects that the SAP standard does not publish | 23 |
| [`ZONIBEX_BTE`](../04-reference/04-zonibex-bte.md) | Real-time FI events through Business Transaction Events | 1 (a function group with 11 function modules) |
| [`ZONIBEX_ONECONNECT_RAP_EVENT`](../04-reference/02-zonibex-oneconnect-rap-event.md) | Real-time sending from the RAP business events of SAP S/4HANA; its subpackage `ZONIBEX_ONECONNECT_RAP_EO` decides, by configurable rules, which events are sent | 97 (85 + 12 in the subpackage) |

In total, 583 development objects and 34 function modules. The [object list](../04-reference/06-object-list/README.md) describes them package by package.

```mermaid
flowchart LR
  subgraph SAP["SAP S/4HANA system"]
    BOR["ZONIBEX_ONECONNECT_BOR_EVENT<br/>custom BOR events"]
    RAP["ZONIBEX_ONECONNECT_RAP_EVENT<br/>RAP business events"]
    BTE["ZONIBEX_BTE<br/>FI business transaction events"]
    CORE["ZONIBEX_ONECONNECT<br/>Data Modeler core"]
    BW["ZONIBEX_BW<br/>BW extractor and Data Lake customizing"]
  end
  SG["OneConnect Smart Gateway"]
  BOR -->|"event linkage (SWE2)"| CORE
  RAP -->|"sending engine"| CORE
  BTE -->|"sending engine"| CORE
  BW -->|"dictionary objects and messages"| CORE
  CORE -->|"JSON over HTTP (SM59, type G)"| SG
```

How the packages depend on each other:

- **`ZONIBEX_ONECONNECT` is the core**, and the event packages build on it. The entities, their parameters and the sending engine (`ZONCL_FETCH_DATA`) live here.
- **`ZONIBEX_ONECONNECT` uses `ZONIBEX_BW`.** The core uses the message class `ZON_CL_DL` and some dictionary objects of `ZONIBEX_BW` (for example `ZONDE_TIPO` and `ZONDE_PROCESO`). The two packages are imported one after the other and activated together.
- **`ZONIBEX_BTE`** reads the entities and global parameters of the core (`ZONTA_OBJ_OC`, `ZONTA_OC_PARAM`) and calls its sending engine.
- **`ZONIBEX_ONECONNECT_RAP_EVENT`** calls the sending engine of the core (`ZONCL_FETCH_DATA`, `ZONCL_FETCH_DATA_V2`) and its RAP event factory (`ZONCL_RAPEVENT_FACTORY`).
- **`ZONIBEX_ONECONNECT_BOR_EVENT`** raises BOR events; they reach the core through the event type linkage (SWE2), whose receiver is the core function module `ZONFM_QUEUE_MANAGER`. One of its structures uses data elements of the core.

That is why `ZONIBEX_ONECONNECT` is imported first and `ZONIBEX_BW` right after it. The complete order is in [Importing the packages with abapGit](../02-installation/01-import-with-abapgit.md).

## SAP requirements

- **SAP release.** This version was developed and exported in SAP S/4HANA 2023: `SAP_BASIS` 758 and `S4CORE` 108, support package 02. It uses SAP S/4HANA features such as RAP business events, CDS views and an ABAP-managed database procedure (AMDP) on SAP HANA.
- **Other releases.** For SAP S/4HANA 2021, SAP ECC or older SAP releases, other versions of the OneConnect Data Modeler are available from Onibex: [contact@onibex.com](mailto:contact@onibex.com).
- **SAP standard objects.** The packages implement BAdIs and enhancements of standard processes and use standard SAP objects such as BOR object types, the application log, number ranges and background processing. Each [package page](../04-reference/README.md) lists the standard objects it uses.
- **abapGit.** The packages are installed with abapGit, the standalone report `ZABAPGIT_STANDALONE` or the developer version. They were exported with abapGit 1.121.0, in its native format.
- **Language.** The original language of the objects is English. Log on in English to import them.
- **Authorizations and transport.** You need authorization to create development objects and a workbench transport request.
- **Connection to OneConnect.** The data is sent to the Smart Gateway through an SM59 destination of type G. Setting it up is part of the [steps after the import](../02-installation/02-post-installation.md).

← Previous: [Documentation index](../README.md) · Next: [Installation](../02-installation/README.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

Apache Kafka, Apache Avro and the Kafka logo are trademarks of the Apache Software Foundation. SAP, SAP S/4HANA, SAP HANA, SAP ECC, ABAP and the SAP logo are trademarks of SAP SE or an SAP affiliate company in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with the Apache Software Foundation or SAP SE.
