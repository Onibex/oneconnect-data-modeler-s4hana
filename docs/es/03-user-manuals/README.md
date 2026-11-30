[English](../../en/03-user-manuals/README.md) · **Español** | [↑ Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# Manuales de uso

El uso diario del OneConnect Data Modeler (crear entidades, enviar datos, logs, variantes, rangos de números, endpoints) está documentado en el centro de documentación de OneConnect, [`Onibex/oneconnect-docs`](https://github.com/Onibex/oneconnect-docs). Esta página es el índice de esos manuales, para que pueda encontrarlos desde aquí. Se mantienen en ese repositorio, en inglés, y no se copian aquí para que exista una sola versión de cada uno.

Empiece por la [introducción al OneConnect Data Modeler](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/README.md) (en inglés).

## Manuales del Data Modeler (en inglés)

| # | Manual | Qué cubre |
|---|---|---|
| 1 | [Entity creation and main customizing](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/01-Entity_Creation_and_Main_Customizing.md) | Crear y configurar una entidad en la transacción `ZONT_ONECM`: sus tablas, campos clave y joins (el editor gráfico de uniones se reserva para el [producto completo](../04-reference/README.md)) |
| 2 | [Uploading prepackaged entities](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/02-Uploading_Prepackaged_Entities.md) | Cargar entidades predefinidas, con sus tablas y relaciones, para procesos de negocio SAP habituales (función reservada para el [producto completo](../04-reference/README.md)) |
| 3 | [Mass updating entity fields](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/03-Mass_Updating_Entity_Fields.md) | Configurar en bloque los campos de las tablas de una entidad desde un archivo Excel (función reservada para el [producto completo](../04-reference/README.md)) |
| 4 | [Entity execution in batch mode](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/04-Entity_Execution_Batch_Mode.md) | Enviar los datos de una entidad por lotes desde `ZONT_ONECM` |
| 5 | [Working with the ANY entity](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/05-Working_Entity_ANY.md) | Crear, configurar y ejecutar la entidad "ANY" |
| 6 | [Customizing parameters](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/06-Customizing_Parameters.md) | La tabla de parámetros de OneConnect, que se configura antes de enviar datos |
| 7 | [Configuring and reviewing logs](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/07-Configuring_and_Reviewing_Logs.md) | Las dos formas de revisar los logs de las entidades |
| 8 | [Identifying compatible CDS views](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/08-Identifying_Compatible_CDS_Views.md) | Encontrar y validar las vistas CDS que puede usar el Data Modeler |
| 9 | [Working with variants](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/09-Working_with_Variants.md) | Variantes con parámetros, fechas dinámicas y selecciones, para reutilizarlas y programar jobs |
| 10 | [Configuring ID ranges](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/10-Configuring_ID_Ranges.md) | Los rangos de números que necesita el Data Modeler para crear entidades y columnas ("PLEASE CONFIGURE Z RANGE") |
| 11 | [High availability](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/11-SetUp_High_Availability_for_OneConnect.md) | Un endpoint principal y uno secundario (`SM59`, tipo G) con conmutación automática |
| 12 | [Reprocessing records](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/12-Reprocessing_Records.md) | Reenviar un JSON después de un error, o cuando se necesite |
| 13 | [Sending Z tables with ABAP RAP](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/13-Sending_Z_Tables_ABAP_RAP.md) | Enviar tablas Z propias con la entidad ANY y un programa Z que reacciona a altas, cambios y bajas |
| 14 | [Sending Z tables with classic ABAP](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/14-Sending_Z_Tables_Classic_ABAP.md) | Lo mismo, cuando los datos vienen de una tabla interna ABAP |
| 15 | [Endpoint customization (SM59)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/15-Endpoint_Customization_SM59.md) | El destino RFC que conecta SAP con el Smart Gateway |
| 16 | [SAP transactions and roles](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/16-SAP_Transactions_and_Roles.md) | Las transacciones y autorizaciones necesarias antes de instalar y operar OneConnect |

## Eventos de negocio (BOR y RAP, en inglés)

| # | Referencia | Qué cubre |
|---|---|---|
| 1 | [Business events overview](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/Business_Events_Overview.md) | Qué son los eventos de negocio BOR y RAP y cómo los usa OneConnect para datos en tiempo real |
| 2 | [FI module](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/FI_Module.md) | Entidades de Contabilidad Financiera: tablas, vistas CDS y los eventos que las disparan |
| 3 | [MM module](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/MM_Module.md) | Entidades de Gestión de Materiales |
| 4 | [PM module](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/PM_Module.md) | Entidades de Mantenimiento de Planta |
| 5 | [PP module](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/PP_Module.md) | Entidades de Planificación de la Producción |
| 6 | [QM module](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/QM_Module.md) | Entidades de Gestión de Calidad |
| 7 | [SD module](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/SD_Module.md) | Entidades de Ventas y Distribución |

## Más en el Help Center de Onibex

Estos artículos se publican solo en el [Help Center de Onibex](https://help.onibex.com/portal/es/kb) y no forman parte de `oneconnect-docs`. Están en inglés, salvo donde se indica.

| # | Artículo | Qué cubre |
|---|---|---|
| 1 | [OneConnect Data Modeler for SAP S/4HANA – Functionalities](https://help.onibex.com/portal/en/kb/articles/onibex-sap-data-modeler-functionalities) | Las funciones principales del Data Modeler, en una tabla |
| 2 | [RFC data sending guide – ZONCL_FETCH_DATA_V2](https://help.onibex.com/portal/en/kb/articles/rfc-data-sending-guide-zoncl-fetch-data-v2) | Envío de datos por RFC con la clase `ZONCL_FETCH_DATA_V2` |
| 3 | [OneConnect V2 SAP manual](https://help.onibex.com/portal/en/kb/articles/oneconnect-v2-manual) | Configuración del lado SAP de OneConnect versión 2 cuando se instala con órdenes de transporte |
| 4 | [SAP Basis version](https://help.onibex.com/portal/en/kb/articles/sap-tutorial-eng) | Cómo consultar el release de su sistema SAP (*Sistema → Status*) |
| 5 | [SAP Cloud Connector configuration for OneConnect](https://help.onibex.com/portal/en/kb/articles/sap-cloud-connector-configuration-for-oneconnect) | Configuración de SAP Cloud Connector para la conexión con OneConnect |
| 6 | [How to request RISE to communicate with OneConnect](https://help.onibex.com/portal/en/kb/articles/how-to-request-communication-with-one-connect) | Qué solicitar en un entorno RISE with SAP para que SAP pueda comunicarse con OneConnect |
| 7 | [Manual de configuración de IDOC](https://help.onibex.com/portal/es/kb/articles/manual-idoc) (**en español**) | Configuración de IDocs en SAP para OneConnect |
| 8 | [Technical guide: IDoc outbound configuration via OneConnect](https://help.onibex.com/portal/en/kb/articles/technical-guide-idoc-outbound-configuration-via-oneconnect) | Configuración de IDocs de salida a través de OneConnect |
| 9 | [Sending IDocs using OneConnect](https://help.onibex.com/portal/en/kb/articles/sending-idocs-using-one-connect) | Envío de IDocs como eventos en tiempo real |
| 10 | [Sending data via BW extractors](https://help.onibex.com/portal/en/kb/articles/sending-data-via-bw-extractors) | Envío de los datos de extractores BW (DataSources) a través de OneConnect (función reservada para el [producto completo](../04-reference/README.md)) |
| 11 | [How to add new RAP events to the Data Modeler](https://help.onibex.com/portal/en/kb/articles/how-to-add-new-rap-events-to-the-data-modeler) | Agregar eventos de negocio RAP que todavía no vienen incluidos |
| 12 | [Output types configuration – alternative for BOR and RAP events](https://help.onibex.com/portal/en/kb/articles/output-types-configuration-alternative-for-bor-and-rap-events) | Usar los tipos de salida estándar de SAP como disparador cuando no hay un evento BOR o RAP adecuado (función reservada para el [producto completo](../04-reference/README.md)) |
| 13 | [PFTC transaction – create and configure workflow events](https://help.onibex.com/portal/en/kb/articles/pfct-create-and-configure-workflow-events) | Crear una plantilla de workflow (tipo de tarea WS) para el envío basado en eventos |
| 14 | [SAP FI module – BTE events](https://help.onibex.com/portal/en/kb/articles/sap-fi-module-bte-events) y [cómo configurarlos y dispararlos](https://help.onibex.com/portal/en/kb/articles/sap-fi-module-how-to-configure-and-trigger-real-time-events-using-sap-bte) | Eventos FI en tiempo real mediante Business Transaction Events |
| 15 | [SAP EWM module – PPF actions](https://help.onibex.com/portal/en/kb/articles/sap-ewm-module-ppf-action-22-9-2025) y [cómo crear una acción PPF propia](https://help.onibex.com/portal/en/kb/articles/sap-ewm-module-ppf-action) | Eventos de EWM en tiempo real mediante acciones PPF |
| 16 | [OneConnect – General architecture](https://help.onibex.com/portal/en/kb/articles/oneconnect-general-architecture) | La arquitectura de toda la plataforma OneConnect |
| 17 | [SAP volumetry estimation manual](https://help.onibex.com/portal/en/kb/articles/onibex-sap-volumetry-estimation-manual) | Estimar el volumen de datos que va a enviar SAP |

El manual 2 de la tabla anterior (entidades preempaquetadas) también existe [en español en el Help Center](https://help.onibex.com/portal/es/kb/articles/one-connect-2-data-modeler).

← Anterior: [Instalación](../02-installation/README.md) · Siguiente: [Referencia](../04-reference/README.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP, SAP S/4HANA, ABAP y otros productos y servicios de SAP mencionados aquí, así como sus respectivos logos, son marcas comerciales o marcas registradas de SAP SE (o de una empresa afiliada a SAP) en Alemania y otros países. Microsoft y Excel son marcas comerciales del grupo de empresas Microsoft. Onibex es una empresa independiente y no está respaldada ni patrocinada por SAP SE ni por Microsoft Corporation, ni afiliada a ellas.
