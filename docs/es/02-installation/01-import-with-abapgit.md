[English](../../en/02-installation/01-import-with-abapgit.md) · **Español** | [↑ Instalación](README.md) | [Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# Importación de los paquetes con abapGit

La carpeta [`abap/`](../../../abap) tiene una carpeta por paquete ABAP en el formato nativo de abapGit (`.abapgit.xml` y `src/`). Cada carpeta se importa como un repositorio **offline** de abapGit.

## Antes de empezar

- **Release de SAP.** Esta versión se exportó de SAP S/4HANA 2023 (`SAP_BASIS` 758, `S4CORE` 108). Usa funciones de SAP S/4HANA como los eventos de negocio RAP y las vistas CDS. Para otros releases de SAP, hay otras versiones disponibles en Onibex: [contact@onibex.com](mailto:contact@onibex.com).
- **abapGit.** Instale abapGit en el sistema destino: el report `ZABAPGIT_STANDALONE` o la versión de desarrollo. Los paquetes se exportaron con abapGit 1.121.0.
- **Idioma.** El idioma original de los objetos es el inglés. Inicie sesión en inglés para importarlos.
- **Autorizaciones y transporte.** Necesita autorización para crear objetos de desarrollo y una orden de transporte de workbench.

## Paquetes

| Carpeta | Paquete | Folder logic | Qué contiene |
|---|---|---|---|
| [`ZONIBEX_ONECONNECT`](../../../abap/ZONIBEX_ONECONNECT) | `ZONIBEX_ONECONNECT` | PREFIX | El OneConnect Data Modeler: modelado, envío, parámetros, logs |
| [`ZONIBEX_BW`](../../../abap/ZONIBEX_BW) | `ZONIBEX_BW` | PREFIX | Customizing de los extractores BW y del Data Lake |
| [`ZONIBEX_ONECONNECT_BOR_EVENT`](../../../abap/ZONIBEX_ONECONNECT_BOR_EVENT) | `ZONIBEX_ONECONNECT_BOR_EVENT` | PREFIX | Eventos BOR propios para objetos que el estándar no publica |
| [`ZONIBEX_BTE`](../../../abap/ZONIBEX_BTE) | `ZONIBEX_BTE` | PREFIX | Business Transaction Events (FI) |
| [`ZONIBEX_ONECONNECT_RAP_EVENT`](../../../abap/ZONIBEX_ONECONNECT_RAP_EVENT) | `ZONIBEX_ONECONNECT_RAP_EVENT` y su subpaquete `ZONIBEX_ONECONNECT_RAP_EO` | FULL | Eventos de negocio RAP de SAP S/4HANA |

Con la folder logic FULL, los paquetes se crean exactamente con estos nombres.

## Orden de importación

1. `ZONIBEX_ONECONNECT`
2. `ZONIBEX_BW`
3. `ZONIBEX_ONECONNECT_BOR_EVENT`
4. `ZONIBEX_BTE`
5. `ZONIBEX_ONECONNECT_RAP_EVENT`

`ZONIBEX_ONECONNECT` usa objetos de `ZONIBEX_BW`: por ejemplo, la clase de mensajes `ZON_CL_DL` y algunos elementos de datos de `ZONIBEX_BW`. Los objetos que no se puedan activar después de la primera importación se activan cuando los dos paquetes ya están en el sistema.

## Pasos para cada paquete

1. Comprima la carpeta del paquete en un `.zip`, con `.abapgit.xml` y `src/` en la raíz del zip.
2. En abapGit, cree un repositorio **New Offline** para el paquete y use **Import zip**.
3. Ejecute **Pull**, active los objetos y asígnelos a su orden de transporte.

## Siguiente paso

La importación crea solo los objetos de desarrollo. La configuración que vive en tablas estándar de SAP y los intervalos de rangos de números se configuran después: vea [Pasos posteriores a la importación](02-post-installation.md).

← Anterior: [Instalación](README.md) · Siguiente: [Pasos posteriores a la importación](02-post-installation.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP, SAP S/4HANA, ABAP y el logo de SAP son marcas comerciales de SAP SE o de una empresa afiliada a SAP en Alemania y otros países. Onibex es una empresa independiente y no está respaldada ni patrocinada por SAP SE, ni afiliada a ella.