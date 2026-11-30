[English](../../en/02-installation/02-post-installation.md) · **Español** | [↑ Instalación](README.md) | [Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# Pasos posteriores a la importación

abapGit crea los objetos de desarrollo. La configuración siguiente vive en tablas estándar de SAP o no es transportable, por eso se configura en cada sistema. Configure solo lo que vaya a usar. Los manuales enlazados están en inglés.

## 1. Destino RFC hacia el Smart Gateway

El Data Modeler envía los datos por HTTP a través de un destino RFC de tipo G (`SM59`). Créelo como se explica en [Endpoint customization (SM59)](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/15-Endpoint_Customization_SM59.md) y, para un endpoint principal y uno secundario, en [High availability](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/11-SetUp_High_Availability_for_OneConnect.md). El nombre del destino se indica en el parámetro `RFC_DESTINATION`.

El nombre de destino por defecto es `ONIBEX_KDOCS`. El motor de envío lo usa cuando `RFC_DESTINATION` no tiene entrada, y es el valor por defecto del parámetro de destino en las clases de envío y en el módulo de funciones `ZONFM_ONE_CONNECT_BATCH`. Para usar ese valor por defecto, cree en `SM59` un destino de tipo G con ese nombre. Los eventos de FI en tiempo real (`ZONIBEX_BTE`) no lo usan como respaldo: necesitan que `RFC_DESTINATION` indique un destino de tipo G existente; si no, escriben un error en el log de aplicación y no envían nada.

## 2. Parámetros

La tabla de parámetros `ZONTA_OC_PARAM` controla cómo se envían los datos (destino, tamaños, cantidad de jobs, log). Vea [Customizing parameters](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/06-Customizing_Parameters.md).

## 3. Rangos de números

Los objetos de rango de números `ZONR_ENTIT` (entidades) y `ZONR_COL_A` (columnas) se importan, pero sus intervalos no. Cree los intervalos en `SNRO` como se explica en [Configuring ID ranges](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/10-Configuring_ID_Ranges.md); sin ellos, al crear una entidad aparece "PLEASE CONFIGURE Z RANGE".

## 4. Log de aplicación

El Data Modeler escribe su log en el objeto de log de aplicación `ZONI_OC`. Créelo en `SLG0` con estos subobjetos: uno por dominio de negocio, más los técnicos marcados con \*. El log se revisa con la transacción `ZONT_OC_LOG`; vea [Configuring and reviewing logs](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/07-Configuring_and_Reviewing_Logs.md).

| Subobjeto | Descripción |
|---|---|
| `ANY`* | ANY |
| `ASSET ACCOUNTING / M` | Asset Accounting / Management |
| `BTE_EVENT`* | BTE Events |
| `CUSTOMER SERVICE` | Customer Service |
| `ENVIRONMENT, HEALTH` | Environment, Health & Safety |
| `EXTENDED WAREHOUSE M` | Extended Warehouse Management |
| `FETCH_LOG`* | Log of send again json |
| `FINANCE` | FINANCE |
| `FORECAST TO PLAN` | Forecast To Plan |
| `GOVERNANCE, RISK & C` | Governance, Risk & Compliance |
| `HIRE TO RETIRE` | Hire To Retire |
| `HUMAN CAPITAL MANAGE` | HUMAN CAPITAL MANAGEMENT |
| `INVENTORY MANAGEMENT` | INVENTORY MANAGEMENT |
| `JSON_SEND`* | SAVE JSON SEND IN LOG |
| `LEAD TO CASH` | Lead To Cash |
| `MAKE TO ORDER / MAKE` | Make To Order / Make To Stock |
| `ORDER TO CASH` | ORDER TO CASH |
| `ORGANIZATIONAL STRUC` | ORGANIZATIONAL STRUCTURE |
| `PLANT MAINTENANCE` | PLANT MAINTENANCE |
| `PLANT TO PRODUCE` | PLANT TO PRODUCE |
| `PROCESS_LOG`* | Process Log |
| `PROCURE TO PAY` | Procure To Pay |
| `PRODUCT LIFECYCLE MA` | Product Lifecycle Management |
| `PROJECT SYSTEM` | Project System |
| `QUALITY MANAGEMENT` | Quality Management |
| `RAP_EVENT`* | Rap Events |
| `RECORD TO REPORT (R2` | Record To Report (R2R) |
| `SALES & OPERATIONS P` | Sales & Operations Planning |
| `SUPPLY CHAIN MANAGEM` | Supply Chain Management |
| `TREASURY & RISK MANA` | Treasury & Risk Management |
| `WAREHOUSE MANAGEMENT` | Warehouse Management |

## 5. Business Transaction Events (FI)

Los eventos de FI en tiempo real usan Business Transaction Events. En `FIBF`, cree y active el producto de cliente `ZOCBTE` y asigne los módulos de función de proceso:

| Proceso | Módulo de función |
|---|---|
| `00001030` | `ZONFM_PROCESS_00001030` |
| `00001320` | `ZONFM_PROCESS_00001320` |
| `00001421` | `ZONFM_PROCESS_00001421` |
| `00002310` | `ZONFM_PROCESS_00002310` |
| `RBUS1093` | `ZONFM_PROCESS_RBUS1093` |

Vea [SAP FI module – BTE events](https://help.onibex.com/portal/en/kb/articles/sap-fi-module-bte-events) y [cómo configurar y disparar eventos en tiempo real con SAP BTE](https://help.onibex.com/portal/en/kb/articles/sap-fi-module-how-to-configure-and-trigger-real-time-events-using-sap-bte).

## 6. Enlaces de eventos

Los eventos BOR y de clases llegan a OneConnect mediante enlaces de tipos de evento (`SWE2`) cuyo receptor es el gestor de cola de OneConnect. Cree los enlaces de los objetos que vaya a enviar. Estos son los enlaces del sistema de referencia:

| Categoría | Tipo de objeto | Evento | Tipo de receptor | Receptor |
|---|---|---|---|---|
| BO | `BKPF` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BSEG` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS1001006` | `ASSIGNED` | `ONECONNECT_ASSIGNED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS1001006` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS1001006` | `VIEWCREATED` | `ONECONNECT_VIEWCREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS1006` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS1006` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS1006` | `DELETED` | `ONECONNECT_DELETED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2007` | `ASSIGNED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2007` | `CHANGEVAPLZ` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2007` | `COMPLETED` | `ONECONNECT_COMPLETED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2007` | `COMPLETED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2007` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2007` | `FINCONFIRMED` | `ONECONNECT_FINCONFIRMED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2007` | `RELEASED` | `ONECONNECT_RELEASED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2007` | `RELEASED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2031` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2031` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2031` | `DELETED` | `ONECONNECT_DELETED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2032` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2032` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2032` | `DELETED` | `ONECONNECT_DELETED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2032` | `DELETED` | `ONECONNECT_DELETE` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2034` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2034` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2034` | `DELETED` | `ONECONNECT_DELETED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2045` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2045` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `BUS2116` | `MAXDIFFERENCEEXCEEDED` | `ONECONNECT_MAXDIFFERENCEEXCEEDED` | `ZONFM_QUEUE_MANAGER` |
| BO | `LFA1` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `LFB1` | `ASSIGNED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `LFM1` | `BLOCKEDFORPURCHORG` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `LIKP` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `LIKP` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `LIKP` | `DELETED` | `ONECONNECT_DELETED` | `ZONFM_QUEUE_MANAGER` |
| BO | `MDMLFA1` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `VBRK` | `ASSIGNED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `VBRK` | `RELEASED` | `ONECONNECT_RELEASED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUS0015` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUS0015` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUS1011` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUS1031_2` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUS1031_2` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUS2075` | `CREATED_Z` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUSONEBOM` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUSONEBOM` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUSONEBOM` | `DELETED` | `ONECONNECT_DELETED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUSONEPR` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_COND_PRICE` |
| BO | `ZBUSONEPR` | `UPDATE` | `ONECONNECT_CHANGED` | `ZONFM_COND_PRICE` |
| BO | `ZBUSONNECT` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONFM_QUEUE_MANAGER` |
| BO | `ZBUSONNECT` | `CREATED` | `ONECONNECT_CREATED` | `ZONFM_QUEUE_MANAGER` |
| CL | `CL_BILLOFMATERIAL_EVENT` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_BILLOFMATERIAL_EVENT` | `CREATED` | `ONECONNECT_CREATED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_BILLOFMATERIAL_EVENT` | `DELETED` | `ONECONNECT_DELETED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_BILLOFMATERIAL_EVENT` | `ITEMCHANGED` | `ONECONNECT_ITEMCHANGED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_BILLOFMATERIAL_EVENT` | `ITEMCREATED` | `ONECONNECT_ITEMCREATED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_BILLOFMATERIAL_EVENT` | `ITEMDELETED` | `ONECONNECT_ITEMDELETED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_CO_WF_PRODUCTION_ORDER` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_CO_WF_PRODUCTION_ORDER` | `CREATED` | `ONECONNECT_CREATED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_MDM_PRD_EVENTS` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_MM_PUR_WF_OBJECT_PO` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_MM_PUR_WF_OBJECT_PO` | `CREATED` | `ONECONNECT_CREATED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_MMIM_MATDOC_EVENT` | `CREATED` | `ONECONNECT_CREATED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_PP_WORK_CENTER_EVENT` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_PP_WORK_CENTER_EVENT` | `CREATED` | `ONECONNECT_CREATED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_PP_WORK_CENTER_EVENT` | `DELETED` | `ONECONNECT_DELETED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_SD_BIL_BD_EVENT` | `CHANGED` | `ONECONNECT_CHANGED` | `ZONCL_QUEUE_MANAGER` |
| CL | `CL_SD_BIL_BD_EVENT` | `CREATED` | `ONECONNECT_CREATED` | `ZONCL_QUEUE_MANAGER` |

BO = tipo de objeto BOR; CL = clase ABAP. Vea [Business events overview](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/Business_Events_Overview.md) y la referencia de eventos de cada módulo en [Manuales de uso](../03-user-manuals/README.md).

## 7. Transacciones y roles

Otorgue las transacciones y autorizaciones que se listan en [SAP transactions and roles](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/16-SAP_Transactions_and_Roles.md).

## 8. Opcional: plantilla de workflow

El envío basado en eventos también puede usar una plantilla de workflow (tipo de tarea WS) creada en `PFTC`; vea [PFTC transaction – create and configure workflow events](https://help.onibex.com/portal/en/kb/articles/pfct-create-and-configure-workflow-events).

← Anterior: [Importación de los paquetes con abapGit](01-import-with-abapgit.md) · Siguiente: [Manuales de uso](../03-user-manuals/README.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP, SAP FI, ABAP y el logo de SAP son marcas comerciales de SAP SE o de una empresa afiliada a SAP en Alemania y otros países. Onibex es una empresa independiente y no está respaldada ni patrocinada por SAP SE, ni afiliada a ella.