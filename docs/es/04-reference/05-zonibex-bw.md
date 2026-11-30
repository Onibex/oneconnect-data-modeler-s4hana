[English](../../en/04-reference/05-zonibex-bw.md) · **Español** | [↑ Referencia](README.md) | [Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# ZONIBEX_BW — Customizing de extractores BW y de Data Lake

`ZONIBEX_BW` contiene el customizing de los extractores BW (DataSources) en OneConnect, tamaño de paquete, campos clave, filtros y alias, el customizing de Data Lake, y las clases que arman el JSON, lo envían y registran el resultado. También contiene objetos de diccionario y la clase de mensajes `ZON_CL_DL`, que usa el paquete núcleo `ZONIBEX_ONECONNECT`. La extracción y el envío de los datos de los extractores se reservan para el [producto completo](README.md).

## Qué hace

- **Customizing de extractores** (SM30). Tamaño de paquete (`ZONTA_CUST_DLEXT`), campos clave (`ZONTA_DL_EXTKEY`), campos de filtro (`ZONTA_DL_EXTFILT`) y parámetros como `RFC_DESTINATION` y `USE_ALIAS` (`ZONTA_DL_PARAM`). `ZONRE_ONE_EXT_FILTERS` marca un campo del DataSource como seleccionable para poder usarlo como filtro.
- **Alias legibles para el negocio.** Alias de tabla (`ZONTA_DL_ALIAS`) y de campo (`ZONTA_DL_COLUMNS`), que se mantienen en SM30.
- **JSON, HTTP y log.** Clases para el envío de extractores, que se reserva para el [producto completo](README.md): `ZONCL_EXT_JSON_DOC` (JSON y HTTP) y `ZONCL_OC_EXT_PROCESS` (paquetes y log de aplicación, SLG1, objeto `ZONE_CONNECT`), con los mensajes de la clase `ZON_CL_DL`.
- **Customizing de Data Lake.** `ZONTA_CUST_DL` y `ZONTA_DATA_LAKE` guardan los ajustes de Data Lake (procesos y tablas) y se mantienen en SM30.

## Puntos de entrada

| Transacción o programa | Propósito |
|---|---|
| `ZONRE_ONE_EXT_FILTERS` | Marca un campo del DataSource como seleccionable para filtrar. |
| Diálogos de mantenimiento SM30 | `ZONTA_CUST_DLEXTS`, `ZONTA_DL_EXTKEYS`, `ZONTA_DL_EXTFILTS`, `ZONTA_DL_PARAMS`, `ZONTA_DL_ALIASS`, `ZONTA_DL_COLUMNSS`, `ZONTA_CUST_DLS`, `ZONTA_DATA_LAKES`. |

## Tablas

| Tabla | Rol | Tipo |
|---|---|---|
| `ZONTA_CUST_DLEXT` | Registros por paquete JSON para cada extractor (100 si no está configurado). | configuración |
| `ZONTA_DL_EXTKEY` | Campos clave por extractor, que se marcan como clave en los datos enviados. | configuración |
| `ZONTA_DL_EXTFILT` | Campo y tipo de filtro (fecha o periodo fiscal) por extractor. | configuración |
| `ZONTA_DL_PARAM` | Parámetros del envío de extractores (`RFC_DESTINATION`, `USE_ALIAS`). | configuración |
| `ZONTA_DL_ALIAS` | Alias de una tabla o extractor, que se envía como nombre de entidad cuando los alias están activos. | configuración |
| `ZONTA_DL_COLUMNS` | Alias de campos por tabla o extractor. | configuración |
| `ZONTA_CUST_DL` | Ajustes de Data Lake por proceso: registros por envío, reintentos y espera al verificar bloqueos, días de vigencia del log. | configuración |
| `ZONTA_DATA_LAKE` | Tablas y campos de Data Lake por objeto de documentos de modificación y tipo de mensaje, con rol de tabla y estado de sincronización. | configuración |

## Objetos estándar de SAP utilizados

| Objeto SAP | Tipo | Cómo se usa |
|---|---|---|
| `ROOSFIELD` | Tabla | Campos del DataSource; `ZONRE_ONE_EXT_FILTERS` actualiza el indicador de selección de un campo. |
| `CL_HTTP_CLIENT` | Clase | POST HTTP del JSON al destino SM59. |
| `BAL_LOG_CREATE`, `BAL_LOG_MSG_ADD`, `BAL_DB_SAVE` | Módulos de funciones | Log de aplicación `ZONE_CONNECT`. |

## Manuales de uso relacionados

Los manuales están en inglés.

- Configuración de endpoints en SM59: [documentación de OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/15-Endpoint_Customization_SM59.md)
- [Lista de objetos de este paquete](06-object-list/zonibex-bw.md)

← Anterior: [ZONIBEX_BTE](04-zonibex-bte.md) · Siguiente: [Lista de objetos](06-object-list/README.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP, SAP BW, ABAP y el logo de SAP son marcas comerciales de SAP SE o de una empresa afiliada a SAP en Alemania y otros países. Onibex es una empresa independiente y no está respaldada ni patrocinada por SAP SE, ni afiliada a ella.
