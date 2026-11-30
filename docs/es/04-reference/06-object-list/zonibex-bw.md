[English](../../../en/04-reference/06-object-list/zonibex-bw.md) · **Español** | [↑ Lista de objetos](README.md) | [Índice de la documentación](../../README.md) | [README del repositorio](../../../../README.md)

# Lista de objetos: `ZONIBEX_BW`

Los objetos de desarrollo del paquete, agrupados por tipo. *Descripción en SAP* es el texto breve que tiene el sistema, con el nombre del producto escrito OneConnect; *Para qué sirve* explica la función del objeto. Los objetos marcados con † son componentes de terceros; vea [THIRD-PARTY-NOTICES.md](../../../../THIRD-PARTY-NOTICES.md).

| Tipo de objeto | Cantidad |
|---|---:|
| [Programas](#prog) | 1 |
| [Clases](#clas) | 2 |
| [Grupos de funciones](#fugr) | 2 |
| [Tablas y estructuras](#tabl) | 19 |
| [Tipos de tabla](#ttyp) | 12 |
| [Elementos de datos](#dtel) | 24 |
| [Dominios](#doma) | 6 |
| [Grupos de tipos](#type) | 1 |
| [Clases de mensajes](#msag) | 1 |
| [Objetos de mantenimiento de tablas](#tobj) | 8 |

<a id="prog"></a>

## Programas

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONRE_ONE_EXT_FILTERS` | Add standard filters to BW extractor | Ejecutable | Marca un campo de un DataSource como seleccionable para usarlo como filtro. |

<a id="clas"></a>

## Clases

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONCL_EXT_JSON_DOC` † | JSON Document |  | Convierte a JSON los datos del extractor, opcionalmente con alias de campo, y los envía al destino SM59. |
| `ZONCL_OC_EXT_PROCESS` | Class to handle Extractor Process |  | Prepara y envía los paquetes de datos del extractor y graba el resultado en el log de aplicación (ZONE_CONNECT). |

<a id="fugr"></a>

## Grupos de funciones

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONFG_DATA_LAKE` | Extended Table Maintenance (Generated) | 2 módulos de función | Mantenimiento SM30 de las tablas de customizing de extractores y Data Lake. |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_DATA_LAKE` | Upper-level extended table maintenance | módulo de función | Función generada de entrada a los diálogos de mantenimiento SM30 de ZONFG_DATA_LAKE. |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_DATA_LAKE` | Lower-level extended table maintenance | módulo de función | Función generada de procesamiento de los diálogos de mantenimiento SM30 de ZONFG_DATA_LAKE. |
| `ZONFG_DL_PARAM` | Extended Table Maintenance (Generated) | 2 módulos de función | Mantenimiento SM30 de la tabla de parámetros de extractores ZONTA_DL_PARAM. |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_DL_PARAM` | Actualiz.ampliada tabla, niv.superior | módulo de función | Función generada de entrada al diálogo de mantenimiento SM30 de ZONTA_DL_PARAM. |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_DL_PARAM` | Actualiz.ampliada tabla, niv.inferior | módulo de función | Función generada de procesamiento del diálogo de mantenimiento SM30 de ZONTA_DL_PARAM. |

<a id="tabl"></a>

## Tablas y estructuras

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZJSON_KEY_VALUE` † | Estructura para JSON | Estructura | Par clave-valor que usa la clase JSON ZONCL_EXT_JSON_DOC. |
| `ZONST_BAPIRET2` | Mensaje de retorno de OneConnect | Estructura | Estructura de mensajes de retorno del log de extractores. |
| `ZONST_DATA` | DATA | Estructura | Guarda un string de datos JSON de un paquete en preparación. |
| `ZONST_DELETION` | Deleted rows in change pointers | Estructura |  |
| `ZONST_LOG_EXT` | Log extension fields | Estructura | Línea de log del envío de extractores (proceso, tabla, clave y mensaje). |
| `ZONST_LOG_EXT_ALV` | Estructura de Log para ALV | Estructura |  |
| `ZONST_LOG_EXTU` | Log extension fields | Estructura | Contexto que se graba con cada mensaje del log de aplicación (proceso, tabla, clave y comentarios). |
| `ZONST_METADATA` | Table Metadata | Estructura | Unidad del JSON que se envía a OneConnect: nombre de tabla o extractor, metadatos de campos y datos. |
| `ZONST_PARAMETERS` | Estructura para parámetros | Estructura | Parámetros de ejecución del envío: destino, uso de alias, proceso, clase de objeto e indicadores por tipo de documento. |
| `ZONST_RFC_DB_FLD` | Metadatos de campo de los datos extraídos de OneConnect | Estructura | Metadatos de campo (nombre, longitud, tipo, texto, indicador de clave, decimales) que se envían con los datos del extractor. |
| `ZONST_RSAOT_S_OSFIELD` | Structure for Extractor background mode | Estructura | Lista de campos del DataSource. |
| `ZONTA_CUST_DL` | Configuración General para OneConnect | Tabla, clase de entrega A | Ajustes de Data Lake por proceso: registros por envío, reintentos y espera al verificar bloqueos, y días de vigencia del log. |
| `ZONTA_CUST_DLEXT` | Configuración General para Extractores | Tabla, clase de entrega A | Cantidad de registros por paquete JSON para cada extractor BW (100 si no está configurada). |
| `ZONTA_DATA_LAKE` | Configuración de Módulos para OneConnect | Tabla, clase de entrega A | Tablas y campos por objeto de documentos de modificación y tipo de mensaje, con rol de tabla y estado de sincronización. |
| `ZONTA_DL_ALIAS` | Configuración de Columnas para tablas de OneConnect | Tabla, clase de entrega A | Alias de una tabla o extractor, que se envía como nombre de entidad cuando los alias están activos. |
| `ZONTA_DL_COLUMNS` | Configuración de Columnas para tablas de OneConnect | Tabla, clase de entrega A | Alias de campos por tabla o extractor, que se aplican cuando los alias están activos. |
| `ZONTA_DL_EXTFILT` | Filtros para Extractores de OneConnect | Tabla, clase de entrega A | Campo y tipo de filtro (fecha o periodo fiscal) por extractor. |
| `ZONTA_DL_EXTKEY` | Llaves Extractores para OneConnect | Tabla, clase de entrega A | Campos clave por extractor, que se marcan como clave en los datos enviados. |
| `ZONTA_DL_PARAM` | Configuración de Parámetros para OneConnect | Tabla, clase de entrega A | Parámetros del envío de extractores, como RFC_DESTINATION y USE_ALIAS. |

<a id="ttyp"></a>

## Tipos de tabla

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZJSON_KEY_VALUE_T` † |  | tipo de línea ZJSON_KEY_VALUE | Tabla de pares clave-valor que usa la clase JSON ZONCL_EXT_JSON_DOC. |
| `ZON_TRSDSSELOPT` | Select options for OneConnect | tipo de línea RSDSSELOPT |  |
| `ZONTA_TT_ALIAS` | Alias for OneConnect | tipo de línea ZONTA_DL_COLUMNS |  |
| `ZONTA_TT_DATA_LAKE` | Table type for DATA LAKE | tipo de línea ZONTA_DATA_LAKE |  |
| `ZONTA_TT_DL_COLUMNS` | Table type for DL_COLUMNS | tipo de línea ZONTA_DL_COLUMNS |  |
| `ZONTT_BAPIRET2_T` | OneConnect return messages | tipo de línea ZONST_BAPIRET2 |  |
| `ZONTT_DATA` |  | tipo de línea  | Tabla de strings de datos JSON de un envío. |
| `ZONTT_LOG_EXT` |  | tipo de línea ZONST_LOG_EXT | Tabla de líneas de log del envío de extractores. |
| `ZONTT_MARD` | Table type MARD | tipo de línea MARD |  |
| `ZONTT_METADATA` | Table metadata List | tipo de línea ZONST_METADATA |  |
| `ZONTT_RFC_DB_FLD` | field list table type | tipo de línea ZONST_RFC_DB_FLD |  |
| `ZONTT_VTTK` | Table type VTTK | tipo de línea VTTK |  |

<a id="dtel"></a>

## Elementos de datos

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZON_EXTR` | Nombre del Extractor | dominio ROOSOURCED |  |
| `ZON_TYPE` | Tipo parámetro | dominio ZONDO_TIPOP | Tipo de filtro (fecha o periodo fiscal) de un campo de filtro del extractor. |
| `ZONDE_ALIASF` | Alias Campo |  |  |
| `ZONDE_ALIAST` | Alias Tabla |  |  |
| `ZONDE_CHECKT` | Num. de veces a verificar objeto bloqueado | dominio NUMC4 |  |
| `ZONDE_COMMENTS` | Comments | dominio CHAR120 |  |
| `ZONDE_DESC_OBJECT` | Tipo de objeto Data lake |  |  |
| `ZONDE_DESCRIP` | Description | dominio CHAR150 |  |
| `ZONDE_EXPLOG` | Número de días para expiración de log | dominio NUMC4 |  |
| `ZONDE_KEY` | Key | dominio CHAR20 |  |
| `ZONDE_LABST_TOT` | Stock valorado de libre utilización por Planta | dominio MENG13V |  |
| `ZONDE_LASTSYNCH` | Fecha de última sincronización | dominio DATS |  |
| `ZONDE_LGORT` | Almacen_llave | dominio LGORT |  |
| `ZONDE_MATNR` | Material_llave | dominio MATNR |  |
| `ZONDE_NUM30` | Documento | dominio ZONDO_NUM30 |  |
| `ZONDE_PRIORITY` | Prioridad | dominio ZONDO_PRIORITY |  |
| `ZONDE_PROCESO` | Proceso | dominio CHAR40 |  |
| `ZONDE_QUERY` | Query | dominio CHAR300 |  |
| `ZONDE_REGISTROS` | Número de Registros | dominio NUMC4 |  |
| `ZONDE_SWO_PARENT` | Tp.objeto | dominio ZOND_OJ_NAME |  |
| `ZONDE_SYNCH` | Fecha de última sincronización | dominio BOOLEAN |  |
| `ZONDE_TIPO` | Tipo de datos | dominio ZONDO_TIPO |  |
| `ZONDE_WAIT` | Segundos de espera antes de checar el bloqueo | dominio NUMC4 |  |
| `ZONDE_WERKS` | Centro_llave | dominio WERKS |  |

<a id="doma"></a>

## Dominios

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZOND_OJ_NAME` | Tipo de objeto | CHAR 10 |  |
| `ZONDO_NUM30` | Prioridad | NUMC 30 |  |
| `ZONDO_PRIORITY` | Prioridad | NUMC 2 | Rol de una tabla en un objeto Data Lake: principal, secundaria o datos enlazados como precios, cliente o material. |
| `ZONDO_RAW5` | Raw5 | RAW 5 |  |
| `ZONDO_TIPO` | Tipo de Datos | CHAR 1 | Tipo de datos (valores D y T) de un objeto Data Lake y de la lista de entidades del Data Modeler. |
| `ZONDO_TIPOP` | Tipo de Parámetro | CHAR 1 | Tipo de filtro de un campo de filtro del extractor: fecha o periodo fiscal. |

<a id="type"></a>

## Grupos de tipos

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONEC` | OneConnect type pool |  | Constantes y tipos del envío y del log de extractores (objeto de log, clase de mensajes, roles de tabla). |

<a id="msag"></a>

## Clases de mensajes

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZON_CL_DL` |  | 17 mensajes | Mensajes del envío de extractores BW: resultado del envío, creación de jobs, falta de customizing de filtros y actualización de alias. |

<a id="tobj"></a>

## Objetos de mantenimiento de tablas

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONTA_CUST_DLEXTS` | Customizing for OneConnect Extractor | grupo de funciones ZONFG_DATA_LAKE | Diálogo de mantenimiento SM30 de la tabla ZONTA_CUST_DLEXT. |
| `ZONTA_CUST_DLS` | General Customizing for OneConnect | grupo de funciones ZONFG_DATA_LAKE | Diálogo de mantenimiento SM30 de la tabla ZONTA_CUST_DL. |
| `ZONTA_DATA_LAKES` | Module Customization for OneConnect | grupo de funciones ZONFG_DATA_LAKE | Diálogo de mantenimiento SM30 de la tabla ZONTA_DATA_LAKE. |
| `ZONTA_DL_ALIASS` | Column Definition for OneConnect | grupo de funciones ZONFG_DATA_LAKE | Diálogo de mantenimiento SM30 de la tabla ZONTA_DL_ALIAS. |
| `ZONTA_DL_COLUMNSS` | Column Definition for OneConnect | grupo de funciones ZONFG_DATA_LAKE | Diálogo de mantenimiento SM30 de la tabla ZONTA_DL_COLUMNS. |
| `ZONTA_DL_EXTFILTS` | Filters for OneConnect Extractor | grupo de funciones ZONFG_DATA_LAKE | Diálogo de mantenimiento SM30 de la tabla ZONTA_DL_EXTFILT. |
| `ZONTA_DL_EXTKEYS` | Extractor Key for OneConnect | grupo de funciones ZONFG_DATA_LAKE | Diálogo de mantenimiento SM30 de la tabla ZONTA_DL_EXTKEY. |
| `ZONTA_DL_PARAMS` | Parameter Customizing for OneConnect | grupo de funciones ZONFG_DL_PARAM | Diálogo de mantenimiento SM30 de la tabla ZONTA_DL_PARAM. |

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP y el logo de SAP son marcas comerciales de SAP SE o de una empresa afiliada a SAP en Alemania y otros países. Onibex es una empresa independiente y no está respaldada ni patrocinada por SAP SE, ni afiliada a ella.
