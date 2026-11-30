[English](../../en/04-reference/04-zonibex-bte.md) · **Español** | [↑ Referencia](README.md) | [Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# ZONIBEX_BTE — Eventos de FI en tiempo real mediante BTE

Este paquete conecta el OneConnect Data Modeler con los Business Transaction Events (BTE) de SAP FI. Sus módulos de funciones están registrados en la transacción FIBF como módulos Publish & Subscribe (P/S) del producto de cliente `ZOCBTE`, por lo que SAP los llama cuando FI contabiliza un documento o graba ciertos datos maestros. Cada módulo envía a OneConnect los datos de las entidades del Data Modeler configuradas para su evento. A diferencia de los eventos BOR, las BTE no usan un enlace de tipo de evento de SWE2.

## Qué hace

- **Módulos BTE.** Un módulo `ZONFM_PROCESS_<evento>` por evento, todos en el grupo de funciones `ZONFG_OC_BTE` (ver la tabla más abajo). Se asignan en FIBF al producto de cliente `ZOCBTE`, que tiene que estar activo.
- **Entidad por evento.** Cada módulo busca las entidades creadas en `ZONT_ONECM` con *Change Doc Obj* = `BTE_PROCESS` y *Object Type* = número de la BTE; si no hay ninguna, no se envía nada. El catálogo de eventos `ZONTA_OC_EVENTS` contiene las entradas correspondientes (BTE POST, BTE CLIENT, BTE SUPPLIER, BTE GL ACCOUNT MASTER DATA, BTE EXCHANGE RATES).
- **Solo el registro afectado.** La primera tabla de la entidad se filtra por la clave que entrega la BTE: el documento contabilizado, el cliente, el proveedor, la cuenta de mayor o el tipo de cambio. Las entidades de documentos FI también pueden basarse en una vista CDS.
- **Envío al grabar.** Los datos se envían en la tarea de actualización, cuando la transacción de SAP graba sus datos: `ZONFM_BTE_PROCESS_ACCTDOC` para documentos FI, `ZONFM_BTE_PROCESS_GL` para cuentas de mayor y `ZONFM_BTE_PROCESS` para clientes, proveedores y tipos de cambio.
- **Parámetros globales** (`ZONTA_OC_PARAM`). `RFC_DESTINATION` tiene que ser un destino HTTP de SM59 (tipo G); si no, se escribe un error en el log de aplicación (SLG1) y no se envía nada. `TRANSMISSION_MEDIUM` elige formato tabla (T), KDOC (K) o ambos (B), y `USE_ALIAS` elige alias de campos o nombres técnicos.
- **Borrados.** Solo los tipos de cambio (`RBUS1093`) se envían como borrados cuando se eliminan; los demás eventos se envían como modificaciones.

### Eventos BTE atendidos

| Evento BTE | Proceso de SAP | Módulo de funciones | Datos que se envían |
|---|---|---|---|
| 00001030 | Contabilización de un documento FI (FB01, FB60, FB70) | `ZONFM_PROCESS_00001030` | Cada documento contabilizado (sociedad, número de documento, ejercicio) |
| 00001050 | Contabilización de un documento FI por la interfaz contable | `ZONFM_PROCESS_00001050` | Igual que 00001030, con la entidad definida para 00001030 |
| 00001320 | Datos maestros de clientes | `ZONFM_PROCESS_00001320` | El cliente (`KUNNR`) |
| 00001421 | Datos maestros de proveedores | `ZONFM_PROCESS_00001421` | El proveedor (`LIFNR`) |
| 00002310 | Datos maestros de cuentas de mayor (FS01, FS02) | `ZONFM_PROCESS_00002310` | La cuenta (`SAKNR`) en su sociedad (`BUKRS`) |
| RBUS1093 | Tipos de cambio (`TCURR`) creados, modificados o borrados | `ZONFM_PROCESS_RBUS1093` | El tipo de cambio (clase de cotización, moneda origen, moneda destino, fecha de validez) |

Para capturar documentos FI creados desde otras aplicaciones (por ejemplo facturación o verificación de facturas), hay que asignar también el evento 00001050 a `ZONFM_PROCESS_00001050` en FIBF; reutiliza la entidad definida para 00001030.

## Puntos de entrada

El paquete no tiene transacciones ni programas ejecutables. SAP llama a sus módulos desde los procesos de FI una vez registrados en FIBF.

| Transacción o programa | Propósito |
|---|---|
| FIBF › Opciones › Productos › …de un cliente | Crear el producto `ZOCBTE` y marcarlo como activo. |
| FIBF › Opciones › Módulos P/S › …de un cliente | Asignar cada evento BTE a su módulo `ZONFM_PROCESS_<evento>` para el producto `ZOCBTE`. |
| `ZONT_ONECM` (paquete núcleo) | Crear la entidad con *Change Doc Obj* `BTE_PROCESS` y *Object Type* = número de BTE. |
| FB01, FB60, FB70 | Contabilizaciones FI que disparan la BTE 00001030. |
| FS01, FS02 | Mantenimiento de cuentas de mayor que dispara la BTE 00002310. |
| `ZONRE_OC_CONFIG_EVENT_CHECK` (paquete núcleo) | Monitor de eventos que revisa, entre otras cosas, que cada evento BTE del catálogo esté asignado a `ZOCBTE` en `TBE34`. |

## Tablas

El paquete no tiene tablas propias. Usa:

| Tabla | Rol | Tipo |
|---|---|---|
| `ZONTA_OBJ_OC` (paquete núcleo) | Cabecera de la entidad, con *Change Doc Obj* `BTE_PROCESS` y *Object Type* = número de BTE. | configuración |
| `ZONTA_RELATIONS` (paquete núcleo) | Tablas de la entidad; la primera se filtra por la clave de la BTE. | configuración |
| `ZONTA_OC_PARAM` (paquete núcleo) | Parámetros globales `RFC_DESTINATION`, `TRANSMISSION_MEDIUM` y `USE_ALIAS`. | configuración |
| `ZONTA_OC_EVENTS` (paquete núcleo) | Catálogo de eventos, con las entradas `BTE_PROCESS`. | configuración |
| `TBE24` (SAP) | Productos de cliente de FIBF; `ZOCBTE` tiene que estar activo. | configuración (estándar SAP) |
| `TBE34` (SAP) | Módulos P/S de un cliente: evento → `ZONFM_PROCESS_*` para `ZOCBTE`. | configuración (estándar SAP) |

## Objetos estándar de SAP utilizados

| Objeto SAP | Tipo | Cómo se usa |
|---|---|---|
| 00001030, 00001050, 00001320, 00001421, 00002310, RBUS1093 | Eventos BTE P/S | Cada uno llama a su módulo `ZONFM_PROCESS_<evento>`. |
| FIBF | Transacción | Producto `ZOCBTE` y asignación de módulos. |
| `BKPF` | Tabla (interfaz de 00001030 y 00001050) | Documentos contabilizados cuyas claves filtran la entidad. |
| `KNA1`, `KNB1`, `KNVV` | Tablas (interfaz de 00001320) | Número de cliente usado como filtro. |
| `LFA1`, `LFB1`, `LFM1` | Tablas (interfaz de 00001421) | Número de proveedor usado como filtro. |
| `SKA1`, `SKB1` | Tablas (interfaz de 00002310) | Cuenta y sociedad usadas como filtro. |
| `TCURR` | Tabla (interfaz de RBUS1093) | Tipos de cambio creados, modificados y borrados. |
| `DDIF_TABL_GET` | Módulo de funciones | Lee los campos clave de la primera tabla de la entidad. |
| `CL_SADL_ENTITY_FACTORY` | Clase | Lee la clave de una entidad basada en CDS para documentos FI. |
| `RFCDES` | Tabla | Comprueba que el destino RFC exista y sea de tipo G. |

## Manuales de uso relacionados

Los manuales están en inglés.

- Configuración y disparo de eventos en tiempo real con BTE (módulo FI): [Help Center de Onibex](https://help.onibex.com/portal/en/kb/articles/sap-fi-module-how-to-configure-and-trigger-real-time-events-using-sap-bte)
- Eventos BTE del módulo FI: [Help Center de Onibex](https://help.onibex.com/portal/en/kb/articles/sap-fi-module-bte-events)
- Eventos del módulo FI: [documentación de OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/FI_Module.md)
- Arquitectura y componentes (menciona las BTE entre los mecanismos de tiempo real): [documentación de OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/Technical_Information/02-Architecture_and_Components.md)
- [Lista de objetos de este paquete](06-object-list/zonibex-bte.md)

← Anterior: [ZONIBEX_ONECONNECT_BOR_EVENT](03-zonibex-oneconnect-bor-event.md) · Siguiente: [ZONIBEX_BW](05-zonibex-bw.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP, SAP FI y el logo de SAP son marcas comerciales de SAP SE o de una empresa afiliada a SAP en Alemania y otros países. Onibex es una empresa independiente y no está respaldada ni patrocinada por SAP SE, ni afiliada a ella.
