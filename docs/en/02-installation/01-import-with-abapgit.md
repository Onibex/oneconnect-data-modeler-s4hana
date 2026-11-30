**English** · [Español](../../es/02-installation/01-import-with-abapgit.md) | [↑ Installation](README.md) | [Documentation index](../README.md) | [Repository README](../../../README.md)

# Importing the packages with abapGit

The [`abap/`](../../../abap) folder holds one folder per ABAP package in the native abapGit format (`.abapgit.xml` plus `src/`). Each folder is imported as an abapGit **offline** repository.

## Before you start

- **SAP release.** This version was exported from SAP S/4HANA 2023 (`SAP_BASIS` 758, `S4CORE` 108). It uses SAP S/4HANA features such as RAP business events and CDS views. For other SAP releases, other versions are available from Onibex: [contact@onibex.com](mailto:contact@onibex.com).
- **abapGit.** Install abapGit in the target system: the standalone report `ZABAPGIT_STANDALONE` or the developer version. The packages were exported with abapGit 1.121.0.
- **Language.** The original language of the objects is English. Log on in English to import them.
- **Authorizations and transport.** You need authorization to create development objects and a workbench transport request.

## Packages

| Folder | Package | Folder logic | What it contains |
|---|---|---|---|
| [`ZONIBEX_ONECONNECT`](../../../abap/ZONIBEX_ONECONNECT) | `ZONIBEX_ONECONNECT` | PREFIX | The OneConnect Data Modeler: modeling, sending, parameters, logs |
| [`ZONIBEX_BW`](../../../abap/ZONIBEX_BW) | `ZONIBEX_BW` | PREFIX | Customizing of the BW extractors and the Data Lake |
| [`ZONIBEX_ONECONNECT_BOR_EVENT`](../../../abap/ZONIBEX_ONECONNECT_BOR_EVENT) | `ZONIBEX_ONECONNECT_BOR_EVENT` | PREFIX | Custom BOR events for objects that the standard does not publish |
| [`ZONIBEX_BTE`](../../../abap/ZONIBEX_BTE) | `ZONIBEX_BTE` | PREFIX | Business Transaction Events (FI) |
| [`ZONIBEX_ONECONNECT_RAP_EVENT`](../../../abap/ZONIBEX_ONECONNECT_RAP_EVENT) | `ZONIBEX_ONECONNECT_RAP_EVENT` and its subpackage `ZONIBEX_ONECONNECT_RAP_EO` | FULL | RAP business events of SAP S/4HANA |

With the FULL folder logic, the packages are created with exactly these names.

## Import order

1. `ZONIBEX_ONECONNECT`
2. `ZONIBEX_BW`
3. `ZONIBEX_ONECONNECT_BOR_EVENT`
4. `ZONIBEX_BTE`
5. `ZONIBEX_ONECONNECT_RAP_EVENT`

`ZONIBEX_ONECONNECT` uses objects of `ZONIBEX_BW`: for example, the message class `ZON_CL_DL` and some data elements of `ZONIBEX_BW`. Objects that cannot be activated after the first import can be activated once both packages are in the system.

## Steps for each package

1. Compress the package folder into a `.zip` file, with `.abapgit.xml` and `src/` at the root of the zip.
2. In abapGit, create a **New Offline** repository for the package and use **Import zip**.
3. Run **Pull**, activate the objects and assign them to your transport request.

## Next

The import creates the development objects only. Configuration that lives in SAP standard tables, and the number range intervals, are set up afterwards: see [Steps after the import](02-post-installation.md).

← Previous: [Installation](README.md) · Next: [Steps after the import](02-post-installation.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP, SAP S/4HANA, ABAP and the SAP logo are trademarks of SAP SE or an SAP affiliate company in Germany and other countries. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with SAP SE.