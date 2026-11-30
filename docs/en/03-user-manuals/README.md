**English** · [Español](../../es/03-user-manuals/README.md) | [↑ Documentation index](../README.md) | [Repository README](../../../README.md)

# User manuals

The day-to-day use of the OneConnect Data Modeler (creating entities, sending data, logs, variants, number ranges, endpoints) is documented in the OneConnect documentation hub, [`Onibex/oneconnect-docs`](https://github.com/Onibex/oneconnect-docs). This page is the index of those manuals, so you can find them from here. They are maintained in that repository, in English, and are not copied here so that there is a single version of each one.

Start with the [OneConnect Data Modeler introduction](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/README.md).

## Data Modeler manuals

| # | Manual | What it covers |
|---|---|---|
| 1 | [Entity creation and main customizing](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/01-Entity_Creation_and_Main_Customizing.md) | Creating and configuring an entity in transaction `ZONT_ONECM`: its tables, key fields and joins (the graphical join editor is reserved for the [full product](../04-reference/README.md)) |
| 2 | [Uploading prepackaged entities](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/02-Uploading_Prepackaged_Entities.md) | Loading predefined entities, with their tables and relationships, for common SAP business processes (feature reserved for the [full product](../04-reference/README.md)) |
| 3 | [Mass updating entity fields](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/03-Mass_Updating_Entity_Fields.md) | Configuring the fields of an entity's tables in bulk from an Excel file (feature reserved for the [full product](../04-reference/README.md)) |
| 4 | [Entity execution in batch mode](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/04-Entity_Execution_Batch_Mode.md) | Sending the data of an entity in batch from `ZONT_ONECM` |
| 5 | [Working with the ANY entity](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/05-Working_Entity_ANY.md) | Creating, configuring and running the "ANY" entity |
| 6 | [Customizing parameters](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/06-Customizing_Parameters.md) | The OneConnect parameter table, to be configured before sending any data |
| 7 | [Configuring and reviewing logs](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/07-Configuring_and_Reviewing_Logs.md) | The two options for reviewing entity logs |
| 8 | [Identifying compatible CDS views](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/08-Identifying_Compatible_CDS_Views.md) | Finding and validating the CDS views the Data Modeler can use |
| 9 | [Working with variants](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/09-Working_with_Variants.md) | Variants with parameters, dynamic dates and selections, for reuse and job scheduling |
| 10 | [Configuring ID ranges](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/10-Configuring_ID_Ranges.md) | The number ranges the Data Modeler needs to create entities and columns ("PLEASE CONFIGURE Z RANGE") |
| 11 | [High availability](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/11-SetUp_High_Availability_for_OneConnect.md) | A primary and a secondary endpoint (`SM59`, type G) with automatic failover |
| 12 | [Reprocessing records](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/12-Reprocessing_Records.md) | Resending a JSON after an error, or on demand |
| 13 | [Sending Z tables with ABAP RAP](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/13-Sending_Z_Tables_ABAP_RAP.md) | Sending custom Z tables with the ANY entity and a Z program that reacts to create, update and delete events |
| 14 | [Sending Z tables with classic ABAP](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/14-Sending_Z_Tables_Classic_ABAP.md) | The same, when the data comes from an ABAP internal table |
| 15 | [Endpoint customization (SM59)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/15-Endpoint_Customization_SM59.md) | The RFC destination that connects SAP to the Smart Gateway |
| 16 | [SAP transactions and roles](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/16-SAP_Transactions_and_Roles.md) | The transactions and authorizations required before installing and operating OneConnect |

## Business events (BOR and RAP)

| # | Reference | What it covers |
|---|---|---|
| 1 | [Business events overview](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/Business_Events_Overview.md) | What BOR and RAP business events are and how OneConnect uses them for real-time data |
| 2 | [FI module](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/FI_Module.md) | Financial Accounting entities: tables, CDS views and the events that trigger them |
| 3 | [MM module](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/MM_Module.md) | Materials Management entities |
| 4 | [PM module](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/PM_Module.md) | Plant Maintenance entities |
| 5 | [PP module](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/PP_Module.md) | Production Planning entities |
| 6 | [QM module](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/QM_Module.md) | Quality Management entities |
| 7 | [SD module](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/SD_Module.md) | Sales and Distribution entities |

## More in the Onibex Help Center

These articles are published only in the [Onibex Help Center](https://help.onibex.com/portal/en/kb) and are not part of `oneconnect-docs`.

| # | Article | What it covers |
|---|---|---|
| 1 | [OneConnect Data Modeler for SAP S/4HANA – Functionalities](https://help.onibex.com/portal/en/kb/articles/onibex-sap-data-modeler-functionalities) | The key functions of the Data Modeler, in one table |
| 2 | [RFC data sending guide – ZONCL_FETCH_DATA_V2](https://help.onibex.com/portal/en/kb/articles/rfc-data-sending-guide-zoncl-fetch-data-v2) | Sending data through RFC with the class `ZONCL_FETCH_DATA_V2` |
| 3 | [OneConnect V2 SAP manual](https://help.onibex.com/portal/en/kb/articles/oneconnect-v2-manual) | SAP-side setup of OneConnect version 2 when it is installed with transports |
| 4 | [SAP Basis version](https://help.onibex.com/portal/en/kb/articles/sap-tutorial-eng) | How to check the release of your SAP system (*System → Status*) |
| 5 | [SAP Cloud Connector configuration for OneConnect](https://help.onibex.com/portal/en/kb/articles/sap-cloud-connector-configuration-for-oneconnect) | Configuring SAP Cloud Connector for the connection with OneConnect |
| 6 | [How to request RISE to communicate with OneConnect](https://help.onibex.com/portal/en/kb/articles/how-to-request-communication-with-one-connect) | What to request in an RISE with SAP environment so that SAP can reach OneConnect |
| 7 | [IDoc configuration manual](https://help.onibex.com/portal/en/kb/articles/idoc-manual) | Configuring IDocs in SAP for OneConnect |
| 8 | [Technical guide: IDoc outbound configuration via OneConnect](https://help.onibex.com/portal/en/kb/articles/technical-guide-idoc-outbound-configuration-via-oneconnect) | Outbound IDoc configuration through OneConnect |
| 9 | [Sending IDocs using OneConnect](https://help.onibex.com/portal/en/kb/articles/sending-idocs-using-one-connect) | Sending IDocs as real-time events |
| 10 | [Sending data via BW extractors](https://help.onibex.com/portal/en/kb/articles/sending-data-via-bw-extractors) | Sending the data of BW extractors (DataSources) through OneConnect (feature reserved for the [full product](../04-reference/README.md)) |
| 11 | [How to add new RAP events to the Data Modeler](https://help.onibex.com/portal/en/kb/articles/how-to-add-new-rap-events-to-the-data-modeler) | Adding RAP business events that are not delivered yet |
| 12 | [Output types configuration – alternative for BOR and RAP events](https://help.onibex.com/portal/en/kb/articles/output-types-configuration-alternative-for-bor-and-rap-events) | Using standard SAP output types as the trigger when there is no suitable BOR or RAP event (feature reserved for the [full product](../04-reference/README.md)) |
| 13 | [PFTC transaction – create and configure workflow events](https://help.onibex.com/portal/en/kb/articles/pfct-create-and-configure-workflow-events) | Creating a workflow template (task type WS) for event-based sending |
| 14 | [SAP FI module – BTE events](https://help.onibex.com/portal/en/kb/articles/sap-fi-module-bte-events) and [how to configure and trigger them](https://help.onibex.com/portal/en/kb/articles/sap-fi-module-how-to-configure-and-trigger-real-time-events-using-sap-bte) | Real-time FI events through Business Transaction Events |
| 15 | [SAP EWM module – PPF actions](https://help.onibex.com/portal/en/kb/articles/sap-ewm-module-ppf-action-22-9-2025) and [how to create a custom PPF action](https://help.onibex.com/portal/en/kb/articles/sap-ewm-module-ppf-action) | Real-time EWM events through PPF actions |
| 16 | [OneConnect – General architecture](https://help.onibex.com/portal/en/kb/articles/oneconnect-general-architecture) | The architecture of the whole OneConnect platform |
| 17 | [SAP volumetry estimation manual](https://help.onibex.com/portal/en/kb/articles/onibex-sap-volumetry-estimation-manual) | Estimating the data volume that SAP will send |

← Previous: [Installation](../02-installation/README.md) · Next: [Reference](../04-reference/README.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP, SAP S/4HANA, ABAP and other SAP products and services mentioned herein, as well as their respective logos, are trademarks or registered trademarks of SAP SE (or an SAP affiliate company) in Germany and other countries. Microsoft and Excel are trademarks of the Microsoft group of companies. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE or Microsoft Corporation.
