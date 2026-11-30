[English](../../en/04-reference/03-zonibex-oneconnect-bor-event.md) · **Español** | [↑ Referencia](README.md) | [Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# ZONIBEX_ONECONNECT_BOR_EVENT — Eventos BOR propios

Este paquete permite que el OneConnect Data Modeler reaccione en tiempo real a objetos de negocio cuyo tipo de objeto BOR (Business Object Repository) estándar no publica el evento que OneConnect necesita. Agrega tipos de objeto BOR propios con eventos `CREATED`, `CHANGED` y `DELETED`, y se engancha en procesos estándar de SAP (una BAdI clásica, dos ampliaciones implícitas y un user exit) para disparar eventos BOR. Los eventos llegan a OneConnect por el enlace de tipo de evento (SWE2), cuyo receptor es el módulo de funciones del núcleo `ZONFM_QUEUE_MANAGER` (paquete [`ZONIBEX_ONECONNECT`](01-zonibex-oneconnect.md)).

## Qué hace

- **Tipos de objeto BOR propios.** `ZBUS0015`, `ZBUS1011`, `ZBUS1031_2`, `ZBUSBOM`, `ZBUSMAITEM` y `ZBUSMEADOC` (transacción SWO1), cada uno con su programa de implementación. Dos son subtipos de un tipo de objeto estándar; cuatro son tipos independientes con clave propia. Ver la tabla más abajo.
- **Definiciones de proyecto.** `ZONIMPROJDEF_UPDATE` implementa la BAdI clásica `PROJECTDEF_UPDATE` y dispara `BUS2001` `CREATED` (definición nueva) o `CHANGED` (definición modificada) al grabar una definición de proyecto.
- **Activos fijos.** La ampliación implícita `ZONEI_ASSET_BOR`, en la actualización de activos fijos de SAP `RA_ASSET_MODIFIKATION`, dispara `BUS1022` `CREATED` o `CHANGED` por cada activo (clave: sociedad, número de activo y subnúmero). El include de user exit `ZXAISU05` del proyecto de ampliación `ZON_BORE` también dispara `BUS1022` `CREATED`.
- **Documentos de medición.** La ampliación implícita `ZONIE_BOR_IK11_12`, en la actualización de documentos de medición de SAP `TABLE_IMRG_UPDATE`, dispara `ZBUSMEADOC` `CREATED` para los documentos nuevos y `CHANGED` para los modificados.
- **Clase central de eventos.** `ZONCL_CENTRAL_BOR_EVENT` arma la clave del objeto y dispara los eventos de activos fijos, documentos de medición y definiciones de proyecto.
- **Eventos disparados por documentos de modificación.** Los eventos de `ZBUS0015`, `ZBUS1011`, `ZBUS1031_2`, `ZBUSBOM` y `ZBUSMAITEM` se disparan fuera de este paquete, normalmente con un documento de modificación enlazado al tipo de objeto en la transacción SWEC. El catálogo de eventos `ZONTA_OC_EVENTS` asocia `ZBUS1011` al objeto de documento de modificación `BANK` y `ZBUSBOM` a `STUE`, y el monitor de eventos `ZONRE_OC_CONFIG_EVENT_CHECK` revisa la entrada de SWEC de cada evento del catálogo.

### Tipos de objeto BOR del paquete

| Tipo de objeto | Basado en | Campos clave | Eventos |
|---|---|---|---|
| `ZBUS0015` | Subtipo de `BUS0015` Centro de beneficio | `CEPC-PRCTR`, `CEPC-KOKRS` | CREATED, CHANGED |
| `ZBUS1011` | Subtipo de `BUS1011` Banco | `BNKA-BANKS`, `BNKA-BANKL` | CREATED, CHANGED |
| `ZBUS1031_2` | Independiente, clase de actividad | `CSLA-KOKRS`, `CSLA-LSTAR` | CREATED, CHANGED |
| `ZBUSBOM` | Independiente, lista de materiales | `STZU-STLTY`, `STZU-STLNR` | CREATED, CHANGED, DELETED |
| `ZBUSMAITEM` | Independiente, posición de mantenimiento | `MPOS-WAPOS` | CREATED, CHANGED |
| `ZBUSMEADOC` | Independiente, documento de medición | `IMRG-MDOCM` | CREATED, CHANGED |

### Cómo llegan los eventos a OneConnect

1. Una transacción estándar graba el objeto de negocio. Un documento de modificación enlazado en SWEC, o la BAdI, ampliación o user exit de este paquete, dispara el evento BOR.
2. El enlace de tipo de evento (SWE2) del tipo de objeto y el evento tiene tipo de receptor `ONECONNECT_<EVENTO>`, módulo de funciones receptor `ZONFM_QUEUE_MANAGER` y el enlace activado. Sin este enlace, el evento no llega a OneConnect.
3. `ZONFM_QUEUE_MANAGER` identifica el objeto (para `ZBUS1011` quita el país del banco de la clave) y, si el documento de modificación del evento registra un borrado, envía el evento como `DELETE`.
4. El núcleo de OneConnect envía los datos de todas las entidades del Data Modeler cuyo *Object Type* es el tipo de objeto BOR.

## Puntos de entrada

El paquete no tiene transacciones ni programas ejecutables. Se ejecuta dentro de procesos estándar de SAP y se configura con transacciones estándar.

| Transacción o programa | Propósito |
|---|---|
| BAdI `PROJECTDEF_UPDATE` (grabación de una definición de proyecto) | Dispara `BUS2001` CREATED/CHANGED mediante `ZONIMPROJDEF_UPDATE`. |
| `RA_ASSET_MODIFIKATION` (actualización de activos fijos) | Dispara `BUS1022` CREATED/CHANGED mediante `ZONEI_ASSET_BOR`. |
| `TABLE_IMRG_UPDATE` (actualización de documentos de medición, IK11/IK12) | Dispara `ZBUSMEADOC` CREATED/CHANGED mediante `ZONIE_BOR_IK11_12`. |
| Proyecto CMOD `ZON_BORE` | Activa el include de user exit `ZXAISU05`, que dispara `BUS1022` CREATED. |
| SWO1 | Muestra los tipos de objeto BOR propios y sus eventos. |
| SWEC | Enlaza objetos de documento de modificación con tipos de objeto y eventos. |
| SWE2 / SWETYPV | Enlace de tipo de evento de cada tipo de objeto y evento con `ZONFM_QUEUE_MANAGER`. |
| SWELS / SWEL | Activa y muestra la traza de eventos. |
| `ZONRE_OC_CONFIG_EVENT_CHECK` (paquete núcleo) | Monitor de eventos que revisa, para cada evento de `ZONTA_OC_EVENTS`, el tipo de objeto, SWEC, SWE2 y la entidad. |

## Tablas

El paquete no tiene tablas propias. Usa:

| Tabla | Rol | Tipo |
|---|---|---|
| `ZONTA_OBJ_OC` (paquete núcleo) | Cabecera de la entidad; el *Object Type* guarda el tipo de objeto BOR que dispara la entidad. | configuración |
| `ZONTA_OC_EVENTS` (paquete núcleo) | Catálogo de eventos (objeto de documento de modificación y tipo de objeto) que pueden usar las entidades. | configuración |
| `SWFDEVTYP` (SAP) | Enlaces de tipo de evento mantenidos en SWE2. | configuración (estándar SAP) |
| `CDPOS` (SAP) | Posiciones de documentos de modificación, que se leen para detectar borrados. | datos de aplicación (estándar SAP) |

## Objetos estándar de SAP utilizados

| Objeto SAP | Tipo | Cómo se usa |
|---|---|---|
| `BUS0015` | Tipo de objeto BOR (centro de beneficio) | Supertipo de `ZBUS0015`. |
| `BUS1011` | Tipo de objeto BOR (banco) | Supertipo de `ZBUS1011`. |
| `BUS1022` | Tipo de objeto BOR (activo fijo) | Eventos CREATED/CHANGED disparados por `ZONEI_ASSET_BOR` y `ZXAISU05`. |
| `BUS2001` | Tipo de objeto BOR (definición de proyecto) | Eventos CREATED/CHANGED disparados por `ZONIMPROJDEF_UPDATE`. |
| `PROJECTDEF_UPDATE` | BAdI clásica | Implementada por `ZONIMPROJDEF_UPDATE`. |
| `RA_ASSET_MODIFIKATION` (grupo de funciones `A02S`) | Módulo de funciones, punto de ampliación implícito al final | Contiene `ZONEI_ASSET_BOR`. |
| `TABLE_IMRG_UPDATE` (grupo de funciones `IMR1`) | Módulo de funciones, punto de ampliación implícito al final | Contiene `ZONIE_BOR_IK11_12`. |
| `AIST0002` | Ampliación SAP (CMOD) | Componente del proyecto `ZON_BORE` (maestro de activos fijos). |
| `SWE_EVENT_CREATE` | Módulo de funciones | Dispara los eventos BOR. |
| `ANLA`, `IMRG`, `PROJ` | Tablas | Datos de activo fijo, documento de medición y definición de proyecto con los que se arma la clave del evento. |
| SWO1, SWEC, SWE2 / SWETYPV, SWELS / SWEL | Transacciones | Definición, configuración y monitoreo de los eventos. |

## Manuales de uso relacionados

Los manuales están en inglés.

- Eventos de negocio en SAP, BOR y RAP: [documentación de OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/Business_Events_Overview.md)
- Eventos por módulo: [FI](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/FI_Module.md) · [PM](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/PM_Module.md) · [PP](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/PP_Module.md) (GitHub) · [FI](https://help.onibex.com/portal/en/kb/articles/sap-fi-module-bor-and-rap-events) · [PM](https://help.onibex.com/portal/en/kb/articles/sap-pm-module-bor-and-rap-events) · [PP](https://help.onibex.com/portal/en/kb/articles/sap-pp-module-bor-and-rap-events) (Help Center)
- Creación y configuración de eventos de workflow, con el enlace SWE2 a `ZONFM_QUEUE_MANAGER`: [Help Center de Onibex](https://help.onibex.com/portal/en/kb/articles/pfct-create-and-configure-workflow-events)
- Transacciones y roles de SAP: [documentación de OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/16-SAP_Transactions_and_Roles.md) · [Help Center de Onibex](https://help.onibex.com/portal/en/kb/articles/sap-transactions-and-roles-required-for-one-connect)
- [Lista de objetos de este paquete](06-object-list/zonibex-oneconnect-bor-event.md)

← Anterior: [ZONIBEX_ONECONNECT_RAP_EVENT](02-zonibex-oneconnect-rap-event.md) · Siguiente: [ZONIBEX_BTE](04-zonibex-bte.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP y el logo de SAP son marcas comerciales de SAP SE o de una empresa afiliada a SAP en Alemania y otros países. Onibex es una empresa independiente y no está respaldada ni patrocinada por SAP SE, ni afiliada a ella.
