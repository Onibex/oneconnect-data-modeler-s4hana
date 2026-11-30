<!-- Copyright (c) 2026 Onibex, LLC. All rights reserved. -->

![Onibex OneConnect Data Modeler for SAP S/4HANA. Design SAP Data Products inside your SAP system](docs/images/oneconnect-banner.png)

# Onibex OneConnect Data Modeler for SAP S/4HANA — ABAP source code (abapGit)

> **OneConnect, the Real-Time Data Bridge for SAP S/4HANA.** The OneConnect Data Modeler is a visual, low-code tool installed inside your SAP system: this repository holds its ABAP source code for SAP S/4HANA, ready to import with abapGit.

**[Quick start](#quick-start)** · **[Documentation](docs/en/README.md)** · **[Packages](#packages)** · **[FAQ](#faq)** · **[Support](SUPPORT.md)**

[![SAP S/4HANA 2023 (SAP_BASIS 758)](https://img.shields.io/badge/SAP_S%2F4HANA-2023_%C2%B7_SAP__BASIS_758-0a6ed1.svg)](docs/en/01-overview/README.md#sap-requirements) [![Installed with abapGit](https://img.shields.io/badge/installed_with-abapGit-1a7f37.svg)](docs/en/02-installation/01-import-with-abapgit.md) [![Languages: English · Español](https://img.shields.io/badge/Languages-English_%C2%B7_Espa%C3%B1ol-blue.svg)](#documentation)
[![Version: 1.0.0](https://img.shields.io/badge/version-1.0.0-2f6feb.svg)](CHANGELOG.md) [![Source-available: PolyForm Strict or Free Trial](https://img.shields.io/badge/licence-PolyForm%20Strict%20%7C%20Free%20Trial-6f42c1.svg)](LICENSE) [![Commercial license available](https://img.shields.io/badge/Commercial_license-available-orange.svg)](COMMERCIAL-LICENSE.md)

**Languages / Idiomas:** [English](#english) · [Español](#español)

---

## English

### What is the OneConnect Data Modeler?

**OneConnect** moves SAP data to cloud destinations in three phases: *Model*, *Activate* and *Connect*. The **OneConnect Data Modeler** is Phase 1, *Model*. Inside your SAP system, you design **SAP Data Products**, business entities such as Customer, Sales Order or Delivery, by joining SAP tables and CDS views, choosing the fields to send and giving them business-friendly aliases. No ABAP development is needed to model them.

The Data Modeler then sends the data and metadata of those entities to the OneConnect **Smart Gateway** (Phase 2), in batch or in real time, whenever SAP raises an event: BOR and class-based workflow events, RAP business events, Business Transaction Events of FI or BAdIs in standard processes. The Smart Gateway and the [Apache Kafka®](https://kafka.apache.org/) connectors of Phase 3 are documented in the OneConnect documentation hub, [`Onibex/oneconnect-docs`](https://github.com/Onibex/oneconnect-docs).

This repository is the **ABAP source code** of the OneConnect Data Modeler for SAP S/4HANA, exported from the system with abapGit in its native format, with technical documentation in English and Spanish. The user manuals stay in `oneconnect-docs`; the [user manuals page](docs/en/03-user-manuals/README.md) is their index.

> **Public edition.** Some features are not included in this repository and are reserved for customers who acquire the full OneConnect product: the graphical editor for the joins between the tables of an entity; the loading of the tables, columns and filters of the entities from Excel in the Data Modeler; the extraction and sending of BW extractors (DataSources), on screen, in the background and scheduled, with the extractor checker and the proposal of field aliases; and the processing programs for output messages (NACE). For the complete product, contact [contact@onibex.com](mailto:contact@onibex.com).

### Packages

Five ABAP packages, one folder each under [`abap/`](abap), with 583 development objects and 34 function modules in total:

| Folder | What it contains | Objects |
|---|---|---:|
| [`ZONIBEX_ONECONNECT`](abap/ZONIBEX_ONECONNECT) | The core of the OneConnect Data Modeler: entity modeling (`ZONT_ONECM`), the sending engine, batch and real-time sending, parameters, logs and reprocessing | 367 |
| [`ZONIBEX_BW`](abap/ZONIBEX_BW) | Customizing of the BW extractors and the Data Lake, and dictionary objects and messages that the core uses | 95 |
| [`ZONIBEX_ONECONNECT_BOR_EVENT`](abap/ZONIBEX_ONECONNECT_BOR_EVENT) | Custom BOR object types and events for business objects that the SAP standard does not publish | 23 |
| [`ZONIBEX_BTE`](abap/ZONIBEX_BTE) | Real-time FI events through Business Transaction Events | 1 function group, 11 function modules |
| [`ZONIBEX_ONECONNECT_RAP_EVENT`](abap/ZONIBEX_ONECONNECT_RAP_EVENT) | Real-time sending from the RAP business events of SAP S/4HANA, with the rules subpackage `ZONIBEX_ONECONNECT_RAP_EO` | 97 |

How the packages depend on each other is explained in the [overview](docs/en/01-overview/README.md#packages-and-how-they-relate); what each one does, object by object, in the [reference](docs/en/04-reference/README.md).

### Requirements

- **SAP S/4HANA.** This version was developed and exported in SAP S/4HANA 2023 (`SAP_BASIS` 758, `S4CORE` 108). For SAP S/4HANA 2021, SAP ECC or older releases, other versions of the OneConnect Data Modeler are available from Onibex: [contact@onibex.com](mailto:contact@onibex.com).
- **abapGit** in the target system: the standalone report `ZABAPGIT_STANDALONE` or the developer version.
- **Logon in English**, the original language of the objects, with authorization to create development objects and a workbench transport request.
- **An SM59 destination of type G** to the OneConnect Smart Gateway, to send data.

The full list is in [SAP requirements](docs/en/01-overview/README.md#sap-requirements).

### Quick start

1. Get the repository: `git clone https://github.com/Onibex/oneconnect-data-modeler-s4hana.git`, or **Code → Download ZIP** on GitHub.
2. Import the packages with abapGit, one **offline** repository per package folder, in this order: `ZONIBEX_ONECONNECT`, `ZONIBEX_BW`, `ZONIBEX_ONECONNECT_BOR_EVENT`, `ZONIBEX_BTE`, `ZONIBEX_ONECONNECT_RAP_EVENT`. For each one, zip the folder with `.abapgit.xml` and `src/` at the root of the zip, use **Import zip**, run **Pull** and activate. See [Importing the packages with abapGit](docs/en/02-installation/01-import-with-abapgit.md).
3. Complete the [steps after the import](docs/en/02-installation/02-post-installation.md): RFC destination to the Smart Gateway, parameters, number ranges, application log, Business Transaction Events, event linkages, transactions and roles.
4. Work with your entities in transaction `ZONT_ONECM`, following the [user manuals](docs/en/03-user-manuals/README.md). In this edition, entities are cloned or transported from existing ones, and the `ANY` entity sends individual tables; building the joins of a new entity with the graphical editor or loading it from Excel is reserved for the full product (see [Public edition](docs/en/04-reference/README.md)).

### Documentation

The [documentation index](docs/en/README.md) has four sections, in English (`docs/en/`) and Spanish (`docs/es/`) with the same structure and file names:

| # | Section | What it covers |
|---|---|---|
| 1 | [Overview](docs/en/01-overview/README.md) | What the OneConnect Data Modeler is, how its packages relate to each other, SAP requirements |
| 2 | [Installation](docs/en/02-installation/README.md) | Importing the packages with abapGit and the manual steps after the import |
| 3 | [User manuals](docs/en/03-user-manuals/README.md) | Index of the OneConnect user manuals published in `Onibex/oneconnect-docs` and the [Onibex Help Center](https://help.onibex.com/portal/en/kb) |
| 4 | [Reference](docs/en/04-reference/README.md) | One page per package, the SAP standard objects each one uses, and the object list of each package |

### How to use this repository

- `abap/` holds one folder per ABAP package in the native abapGit format (`.abapgit.xml` plus `src/`), ready to import with abapGit; the sources carry the license header added with `scripts/license_headers.py`, except the third-party code listed in [`THIRD-PARTY-NOTICES.md`](THIRD-PARTY-NOTICES.md), which keeps its own notices. Each folder is installed on its own.
- `docs/en/` and `docs/es/` hold the documentation; every page has a language switch at the top. Images are in `docs/images/`.
- [llms.txt](llms.txt) lists the repository for AI assistants and search engines.
- Everything is Markdown or abapGit XML and renders on GitHub: nothing has to be downloaded to be read.

### Where to start

| You are… | Start here |
|---|---|
| **Evaluating the OneConnect Data Modeler** | This page, then the [overview](docs/en/01-overview/README.md) |
| **Installing it** | [Importing the packages with abapGit](docs/en/02-installation/01-import-with-abapgit.md), then [steps after the import](docs/en/02-installation/02-post-installation.md) |
| **Using it day to day** | The [user manuals](docs/en/03-user-manuals/README.md) |
| **Looking for what a package or an object does** | The [reference](docs/en/04-reference/README.md) and the [object list](docs/en/04-reference/06-object-list/README.md) |
| **Reporting a problem** | [SUPPORT.md](SUPPORT.md); for a vulnerability, [SECURITY.md](SECURITY.md) |
| **An AI agent** | [llms.txt](llms.txt) |

### FAQ

**Which SAP release does this version need?**

It was developed and exported in SAP S/4HANA 2023 (`SAP_BASIS` 758) and uses SAP S/4HANA features such as RAP business events and CDS views. For other SAP releases, other versions are available from Onibex: [contact@onibex.com](mailto:contact@onibex.com).

**Is this the same as `oneconnect-docs`?**

No. [`Onibex/oneconnect-docs`](https://github.com/Onibex/oneconnect-docs) is the documentation hub of the whole OneConnect platform, with the user manuals of the Data Modeler. This repository is the ABAP source code of the Data Modeler for SAP S/4HANA, with its technical documentation.

**Do I need to write ABAP to use the Data Modeler?**

No. Entities are modeled in transaction `ZONT_ONECM`, without coding. ABAP is only needed if you want to send data from your own programs: see the [user manuals](docs/en/03-user-manuals/README.md) on sending Z tables.

**Why one folder per package?**

Each folder is an abapGit repository with its own `.abapgit.xml`; each one is installed as an offline repository from a zip of its folder.

**Does the import set everything up?**

The import creates the development objects. Settings that live in SAP standard tables or are not transportable, such as the RFC destination, number ranges and event linkages, are configured afterwards in each system: see [steps after the import](docs/en/02-installation/02-post-installation.md).

**Is this open source?**

**No. Source-available.** You can read the code, study it and evaluate it under the terms in [`LICENSE`](LICENSE); production or any other commercial use needs a commercial license from Onibex. See [License, contributing and support](#license-contributing-and-support).

### Related solutions

- **[OneConnect documentation](https://github.com/Onibex/oneconnect-docs)** — The documentation hub of OneConnect: the OneConnect Data Modeler manuals, the Smart Gateway and the Apache Kafka connectors.
- **[ASK. Agentic Semantic Knowledge](https://github.com/Onibex/agentic-semantic-knowledge-ask)** — AI-powered semantic querying over your SAP Data Products.
- **[eCommerce 360°](https://github.com/Onibex/ecommerce-docs)** — The B2B/B2C commerce platform designed for use with SAP ERP.

### About Onibex

Onibex is a global software and services company specialized in **SAP data integration**, **agentic AI**, and **B2B/B2C eCommerce**. We help enterprises unlock the full value of their SAP data through real-time streaming, intelligent automation, and self-service digital commerce, all built with enterprise-grade governance.

- 🌐 **Website:** [www.onibex.com](https://www.onibex.com)
- 💼 **LinkedIn:** [linkedin.com/company/onibex](https://www.linkedin.com/company/onibex)
- 📧 **Email:** [contact@onibex.com](mailto:contact@onibex.com)
- 🛟 **Support:** [support@onibex.com](mailto:support@onibex.com)

### Citation

To cite this repository, use [`CITATION.cff`](CITATION.cff) or **Cite this repository** in the sidebar of the repository on GitHub.

### License, contributing and support

**Source-available, not open source.** Licensed under **[PolyForm Strict 1.0.0](https://polyformproject.org/licenses/strict/1.0.0)** OR **[PolyForm Free Trial 1.0.0](https://polyformproject.org/licenses/free-trial/1.0.0)**, at your option: under Strict, any noncommercial use, such as research or personal study, is permitted, without distributing the software or making changes or new works based on it; under Free Trial, you can evaluate the software for your business for **less than 32 consecutive calendar days**. Production or any other commercial use requires a commercial license from [Onibex](https://onibex.com).

- [`LICENSE`](LICENSE): the full terms.
- [`COMMERCIAL-LICENSE.md`](COMMERCIAL-LICENSE.md): production and commercial use.
- [`THIRD-PARTY-NOTICES.md`](THIRD-PARTY-NOTICES.md): third-party components and their licenses.
- [`CONTRIBUTING.md`](CONTRIBUTING.md): how to propose a change and what to check before a pull request.
- [`SUPPORT.md`](SUPPORT.md): where a bug, a documentation problem or a question goes.
- [`SECURITY.md`](SECURITY.md): vulnerability disclosure, never a public issue.
- [`CHANGELOG.md`](CHANGELOG.md): changes between versions.
- **Commercial license available:** for production or any other commercial use, contact **contact@onibex.com** — see [COMMERCIAL-LICENSE.md](COMMERCIAL-LICENSE.md).

Copyright (c) 2026 Onibex, LLC. All rights reserved.

_Keywords: ABAP, abapGit, SAP S/4HANA, RAP business events, BOR events, Business Transaction Events, CDS views, data products, real-time data._

Apache Kafka and the Kafka logo are trademarks of the Apache Software Foundation. SAP, SAP S/4HANA, ABAP and other SAP products and services mentioned herein, as well as their respective logos, are trademarks or registered trademarks of SAP SE (or an SAP affiliate company) in Germany and other countries. Other product and company names mentioned (e.g., GitHub, LinkedIn) are trademarks of their respective owners; used for identification only. Onibex is an independent company and is not endorsed by, sponsored by, or affiliated with the Apache Software Foundation or SAP SE.

---

## Español

**[Instalación rápida](#instalación-rápida)** · **[Documentación](docs/es/README.md)** · **[Paquetes](#paquetes)** · **[Preguntas frecuentes](#preguntas-frecuentes)** · **[Soporte](SUPPORT.md)**

### ¿Qué es el OneConnect Data Modeler?

**OneConnect** lleva los datos de SAP a destinos en la nube en tres fases: *Model*, *Activate* y *Connect*. El **OneConnect Data Modeler** es la Fase 1, *Model*. Dentro de su sistema SAP, usted diseña **SAP Data Products**, entidades de negocio como Cliente, Pedido de venta o Entrega, uniendo tablas de SAP y vistas CDS, eligiendo los campos que se envían y dándoles alias con nombres de negocio. Para modelarlas no hace falta desarrollar en ABAP.

Después, el Data Modeler envía los datos y la metadata de esas entidades al **Smart Gateway** de OneConnect (Fase 2), por lotes o en tiempo real, cada vez que SAP dispara un evento: eventos de workflow de objetos BOR y de clases, eventos de negocio RAP, Business Transaction Events de FI o BAdIs en procesos estándar. El Smart Gateway y los conectores [Apache Kafka®](https://kafka.apache.org/) de la Fase 3 están documentados en el centro de documentación de OneConnect, [`Onibex/oneconnect-docs`](https://github.com/Onibex/oneconnect-docs).

Este repositorio es el **código fuente ABAP** del OneConnect Data Modeler para SAP S/4HANA, exportado del sistema con abapGit en su formato nativo, con documentación técnica en inglés y en español. Los manuales de uso siguen en `oneconnect-docs`; la [página de manuales de uso](docs/es/03-user-manuals/README.md) es su índice.

> **Edición pública.** Algunas funciones no están incluidas en este repositorio y se reservan para quienes adquieran el producto OneConnect completo: el editor gráfico de las uniones entre las tablas de una entidad; la carga desde Excel de las tablas, columnas y filtros de las entidades en el Data Modeler; la extracción y el envío de extractores BW (DataSources), en pantalla, en fondo y programados, con el verificador de extractores y la propuesta de alias de campos; y los programas de procesamiento de mensajes de salida (NACE). Para el producto completo, escriba a [contact@onibex.com](mailto:contact@onibex.com).

### Paquetes

Cinco paquetes ABAP, una carpeta cada uno dentro de [`abap/`](abap), con 583 objetos de desarrollo y 34 módulos de función en total:

| Carpeta | Qué contiene | Objetos |
|---|---|---:|
| [`ZONIBEX_ONECONNECT`](abap/ZONIBEX_ONECONNECT) | El núcleo del OneConnect Data Modeler: modelado de entidades (`ZONT_ONECM`), motor de envío, envío por lotes y en tiempo real, parámetros, logs y reproceso | 367 |
| [`ZONIBEX_BW`](abap/ZONIBEX_BW) | Customizing de los extractores BW y del Data Lake, y objetos de diccionario y mensajes que usa el núcleo | 95 |
| [`ZONIBEX_ONECONNECT_BOR_EVENT`](abap/ZONIBEX_ONECONNECT_BOR_EVENT) | Tipos de objeto BOR y eventos propios para objetos de negocio que el estándar de SAP no publica | 23 |
| [`ZONIBEX_BTE`](abap/ZONIBEX_BTE) | Eventos de FI en tiempo real mediante Business Transaction Events | 1 grupo de funciones, 11 módulos de función |
| [`ZONIBEX_ONECONNECT_RAP_EVENT`](abap/ZONIBEX_ONECONNECT_RAP_EVENT) | Envío en tiempo real desde los eventos de negocio RAP de SAP S/4HANA, con el subpaquete de reglas `ZONIBEX_ONECONNECT_RAP_EO` | 97 |

Cómo dependen los paquetes entre sí se explica en la [visión general](docs/es/01-overview/README.md#los-paquetes-y-cómo-se-relacionan); qué hace cada uno, objeto por objeto, en la [referencia](docs/es/04-reference/README.md).

### Requisitos

- **SAP S/4HANA.** Esta versión se desarrolló y exportó en SAP S/4HANA 2023 (`SAP_BASIS` 758, `S4CORE` 108). Para SAP S/4HANA 2021, SAP ECC o releases más antiguos, hay otras versiones del OneConnect Data Modeler disponibles en Onibex: [contact@onibex.com](mailto:contact@onibex.com).
- **abapGit** en el sistema destino: el report `ZABAPGIT_STANDALONE` o la versión de desarrollo.
- **Inicio de sesión en inglés**, el idioma original de los objetos, con autorización para crear objetos de desarrollo y una orden de transporte de workbench.
- **Un destino SM59 de tipo G** hacia el Smart Gateway de OneConnect, para enviar datos.

La lista completa está en [Requisitos de SAP](docs/es/01-overview/README.md#requisitos-de-sap).

### Instalación rápida

1. Obtenga el repositorio: `git clone https://github.com/Onibex/oneconnect-data-modeler-s4hana.git`, o **Code → Download ZIP** en GitHub.
2. Importe los paquetes con abapGit, un repositorio **offline** por carpeta de paquete, en este orden: `ZONIBEX_ONECONNECT`, `ZONIBEX_BW`, `ZONIBEX_ONECONNECT_BOR_EVENT`, `ZONIBEX_BTE`, `ZONIBEX_ONECONNECT_RAP_EVENT`. Para cada uno, comprima la carpeta con `.abapgit.xml` y `src/` en la raíz del zip, use **Import zip**, ejecute **Pull** y active. Vea [Importación de los paquetes con abapGit](docs/es/02-installation/01-import-with-abapgit.md).
3. Complete los [pasos posteriores a la importación](docs/es/02-installation/02-post-installation.md): destino RFC hacia el Smart Gateway, parámetros, rangos de números, log de aplicación, Business Transaction Events, enlaces de eventos, transacciones y roles.
4. Trabaje con sus entidades en la transacción `ZONT_ONECM`, siguiendo los [manuales de uso](docs/es/03-user-manuals/README.md). En esta edición, las entidades se clonan o se transportan desde otras existentes y la entidad `ANY` envía tablas individuales; armar las uniones de una entidad nueva con el editor gráfico o cargarla desde Excel se reserva para el producto completo (vea [Edición pública](docs/es/04-reference/README.md)).

### Documentación

El [índice de la documentación](docs/es/README.md) tiene cuatro secciones, en inglés (`docs/en/`) y en español (`docs/es/`), con la misma estructura y los mismos nombres de archivo:

| # | Sección | Qué cubre |
|---|---|---|
| 1 | [Visión general](docs/es/01-overview/README.md) | Qué es el OneConnect Data Modeler, cómo se relacionan sus paquetes y qué requiere de SAP |
| 2 | [Instalación](docs/es/02-installation/README.md) | Importación de los paquetes con abapGit y los pasos manuales posteriores |
| 3 | [Manuales de uso](docs/es/03-user-manuals/README.md) | Índice de los manuales de uso de OneConnect publicados en `Onibex/oneconnect-docs` y en el [Help Center de Onibex](https://help.onibex.com/portal/es/kb) |
| 4 | [Referencia](docs/es/04-reference/README.md) | Una página por paquete, los objetos estándar de SAP que usa cada uno y la lista de objetos de cada paquete |

### Cómo usar este repositorio

- `abap/` tiene una carpeta por paquete ABAP en el formato nativo de abapGit (`.abapgit.xml` y `src/`), lista para importar con abapGit; el código fuente lleva la cabecera de licencia que agrega `scripts/license_headers.py`, salvo el código de terceros listado en [`THIRD-PARTY-NOTICES.md`](THIRD-PARTY-NOTICES.md), que conserva sus propios avisos. Cada carpeta se instala por separado.
- `docs/en/` y `docs/es/` tienen la documentación; cada página tiene un selector de idioma al inicio. Las imágenes están en `docs/images/`.
- [llms.txt](llms.txt) lista el repositorio para asistentes de IA y buscadores.
- Todo es Markdown o XML de abapGit y se ve directamente en GitHub: no hace falta descargar nada para leerlo.

### Por dónde empezar

| Usted… | Empiece aquí |
|---|---|
| **Está evaluando el OneConnect Data Modeler** | Esta página y después la [visión general](docs/es/01-overview/README.md) |
| **Lo va a instalar** | [Importación de los paquetes con abapGit](docs/es/02-installation/01-import-with-abapgit.md) y después los [pasos posteriores a la importación](docs/es/02-installation/02-post-installation.md) |
| **Lo usa en el día a día** | Los [manuales de uso](docs/es/03-user-manuals/README.md) |
| **Busca qué hace un paquete o un objeto** | La [referencia](docs/es/04-reference/README.md) y la [lista de objetos](docs/es/04-reference/06-object-list/README.md) |
| **Quiere informar un problema** | [SUPPORT.md](SUPPORT.md); para una vulnerabilidad, [SECURITY.md](SECURITY.md) |
| **Es un agente de IA** | [llms.txt](llms.txt) |

### Preguntas frecuentes

**¿Qué release de SAP necesita esta versión?**

Se desarrolló y exportó en SAP S/4HANA 2023 (`SAP_BASIS` 758) y usa funciones de SAP S/4HANA como los eventos de negocio RAP y las vistas CDS. Para otros releases de SAP, hay otras versiones disponibles en Onibex: [contact@onibex.com](mailto:contact@onibex.com).

**¿Es lo mismo que `oneconnect-docs`?**

No. [`Onibex/oneconnect-docs`](https://github.com/Onibex/oneconnect-docs) es el centro de documentación de toda la plataforma OneConnect, con los manuales de uso del Data Modeler. Este repositorio es el código fuente ABAP del Data Modeler para SAP S/4HANA, con su documentación técnica.

**¿Tengo que programar en ABAP para usar el Data Modeler?**

No. Las entidades se modelan en la transacción `ZONT_ONECM`, sin programar. ABAP solo hace falta si quiere enviar datos desde sus propios programas: vea los [manuales de uso](docs/es/03-user-manuals/README.md) sobre el envío de tablas Z.

**¿Por qué una carpeta por paquete?**

Cada carpeta es un repositorio abapGit, con su propio `.abapgit.xml`; cada una se instala como repositorio offline desde un zip de su carpeta.

**¿La importación deja todo configurado?**

La importación crea los objetos de desarrollo. La configuración que vive en tablas estándar de SAP o que no es transportable, como el destino RFC, los rangos de números y los enlaces de eventos, se configura después en cada sistema: vea los [pasos posteriores a la importación](docs/es/02-installation/02-post-installation.md).

**¿Es open source?**

**No. Source-available.** Puede leer el código, estudiarlo y evaluarlo con los términos de [`LICENSE`](LICENSE); el uso en producción o cualquier otro uso comercial necesita una licencia comercial de Onibex. Vea [Licencia, contribuciones y soporte](#licencia-contribuciones-y-soporte).

### Soluciones relacionadas

- **[Documentación de OneConnect](https://github.com/Onibex/oneconnect-docs)** — El centro de documentación de OneConnect: los manuales del OneConnect Data Modeler, el Smart Gateway y los conectores Apache Kafka.
- **[ASK. Agentic Semantic Knowledge](https://github.com/Onibex/agentic-semantic-knowledge-ask)** — Consultas semánticas con IA sobre sus productos de datos (data products) de SAP.
- **[eCommerce 360°](https://github.com/Onibex/ecommerce-docs)** — La plataforma de comercio B2B/B2C diseñada para usarse con SAP ERP.

### Acerca de Onibex

Onibex es una empresa global de software y servicios especializada en **integración de datos SAP**, **IA agéntica** y **comercio electrónico B2B/B2C**. Ayudamos a las empresas a aprovechar todo el valor de sus datos SAP mediante streaming en tiempo real, automatización inteligente y comercio digital de autoservicio, todo construido con gobierno de clase empresarial.

- 🌐 **Sitio web:** [www.onibex.com](https://www.onibex.com)
- 💼 **LinkedIn:** [linkedin.com/company/onibex](https://www.linkedin.com/company/onibex)
- 📧 **Correo:** [contact@onibex.com](mailto:contact@onibex.com)
- 🛟 **Soporte:** [support@onibex.com](mailto:support@onibex.com)

### Cómo citar

Para citar este repositorio, use [`CITATION.cff`](CITATION.cff) o **Cite this repository** en la barra lateral del repositorio en GitHub.

### Licencia, contribuciones y soporte

**Source-available, no open source.** Con licencia **[PolyForm Strict 1.0.0](https://polyformproject.org/licenses/strict/1.0.0)** O **[PolyForm Free Trial 1.0.0](https://polyformproject.org/licenses/free-trial/1.0.0)**, a su elección: con Strict se permite cualquier uso no comercial, como la investigación o el estudio personal, sin distribuir el software ni hacer cambios u obras nuevas basadas en él; con Free Trial puede evaluar el software para su empresa durante **menos de 32 días calendario consecutivos**. El uso en producción o cualquier otro uso comercial requiere una licencia comercial de [Onibex](https://onibex.com).

- [`LICENSE`](LICENSE): los términos completos.
- [`COMMERCIAL-LICENSE.md`](COMMERCIAL-LICENSE.md): uso en producción y uso comercial.
- [`THIRD-PARTY-NOTICES.md`](THIRD-PARTY-NOTICES.md): componentes de terceros y sus licencias.
- [`CONTRIBUTING.md`](CONTRIBUTING.md): cómo proponer un cambio y qué revisar antes de un pull request.
- [`SUPPORT.md`](SUPPORT.md): adónde va un error, un problema de documentación o una consulta.
- [`SECURITY.md`](SECURITY.md): reporte de vulnerabilidades, nunca en un issue público.
- [`CHANGELOG.md`](CHANGELOG.md): cambios entre versiones.
- **Licencia comercial disponible:** para uso en producción o cualquier otro uso comercial, escriba a **contact@onibex.com** — vea [COMMERCIAL-LICENSE.md](COMMERCIAL-LICENSE.md).

Copyright (c) 2026 Onibex, LLC. All rights reserved.

_Palabras clave: ABAP, abapGit, SAP S/4HANA, eventos de negocio RAP, eventos BOR, Business Transaction Events, vistas CDS, data products, datos en tiempo real._

Apache Kafka y el logo de Kafka son marcas comerciales de la Apache Software Foundation. SAP, SAP S/4HANA, ABAP y otros productos y servicios de SAP mencionados aquí, así como sus respectivos logos, son marcas comerciales o marcas registradas de SAP SE (o de una empresa afiliada a SAP) en Alemania y otros países. Otros nombres de productos y empresas mencionados (por ejemplo, GitHub, LinkedIn) son marcas comerciales de sus respectivos titulares; se usan solo con fines de identificación. Onibex es una empresa independiente y no está respaldada ni patrocinada por la Apache Software Foundation ni por SAP SE, ni afiliada a ellas.
