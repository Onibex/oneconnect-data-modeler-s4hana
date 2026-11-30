# Changelog

All notable changes to the Onibex OneConnect Data Modeler for SAP S/4HANA are recorded here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and the project follows [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

One version covers the whole repository: the five ABAP packages and their documentation. What each number means here:

- **MAJOR.** A change that an existing installation cannot take without manual work: an object removed or renamed, a table change that needs a conversion, a parameter or a customizing entry whose meaning changes.
- **MINOR.** A backward-compatible capability: a new event or trigger, a new option in the Data Modeler, new objects that existing entities do not need.
- **PATCH.** A fix that changes no contract: bug fixes, documentation, corrections to texts.

Each release is a tag `vX.Y.Z` with a GitHub Release; the first one is `v1.0.0`. Changes to the ABAP code are described by what they change for the person who installs or uses the Data Modeler, with the package as the scope.

## [Unreleased]

## [1.0.0] - 2026-11-30

### Added

- **The ABAP source code of the OneConnect Data Modeler for SAP S/4HANA**, exported with abapGit in its native format, one folder per package under `abap/`: `ZONIBEX_ONECONNECT`, `ZONIBEX_BW`, `ZONIBEX_ONECONNECT_BOR_EVENT`, `ZONIBEX_BTE` and `ZONIBEX_ONECONNECT_RAP_EVENT` (with its subpackage `ZONIBEX_ONECONNECT_RAP_EO`). 583 development objects and 34 function modules, developed in SAP S/4HANA 2023 (`SAP_BASIS` 758).
- **Documentation in English and Spanish** under `docs/`: overview, installation with abapGit and the steps after the import, an index of the OneConnect user manuals, one reference page per package and an object list.
- `README.md`, `llms.txt`, `CONTRIBUTING.md`, `SUPPORT.md`, `SECURITY.md`, issue and pull request templates.
- **Continuous integration**: abaplint parses every ABAP source for ABAP 7.58, and gitleaks scans pull requests and the history for secrets.

[Unreleased]: https://github.com/Onibex/oneconnect-data-modeler-s4hana/compare/v1.0.0...HEAD
[1.0.0]: https://github.com/Onibex/oneconnect-data-modeler-s4hana/releases/tag/v1.0.0
