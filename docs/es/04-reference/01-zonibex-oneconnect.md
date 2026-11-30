[English](../../en/04-reference/01-zonibex-oneconnect.md) · **Español** | [↑ Referencia](README.md) | [Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# ZONIBEX_ONECONNECT — Núcleo del OneConnect Data Modeler

`ZONIBEX_ONECONNECT` es el paquete principal del OneConnect Data Modeler. En su customizing se modelan *entidades* (un conjunto de tablas de SAP o vistas CDS unidas alrededor de una tabla raíz, con las columnas que se envían), y su motor lee los datos, arma los mensajes JSON (properties, metadata y body) y los envía por HTTP, a través de un destino SM59, al Smart Gateway de OneConnect. Las entidades se envían por lotes, con jobs de fondo, o en tiempo real cuando SAP dispara un evento: eventos de workflow y de clase, BAdIs, y los eventos BTE y RAP de los paquetes complementarios. Los parámetros globales, el log de aplicación SLG1 y una herramienta de reproceso completan el ciclo.

## Qué hace

- **Modelado de entidades.** En el Data Modeler (`ZONT_ONECM`) se crean, modifican, clonan, transportan y descargan las entidades: sus tablas y joins, columnas y alias, filtros, autorizaciones y el evento que las dispara. Al generar una entidad se crean sus estructuras DDIC, y los ID de entidades y columnas salen de los rangos de números `ZONR_ENTIT` y `ZONR_COL_A`. La lógica de las pantallas está en `ZONCL_OC_CUSTOMIZING`, y el modelo se guarda en `ZONTA_OBJ_OC`, `ZONTA_RELATIONS`, `ZONTA_OC_COL_ALL`, `ZONTA_OC_ENDP`, `ZONTA_OC_AUTH` y `ZONTA_OC_DDIC`.
- **Variantes y filtros.** Las variantes de ejecución (`ZONT_VARIANT`, `ZONCL_VARIANTS`) guardan selecciones fijas o dinámicas por entidad. Las fechas relativas, las variables de selección de fecha y hora de SAP y las variables de TVARVC las resuelve `ZONCL_DYNAMIC_INTERPRETER` al momento de la ejecución.
- **Motor de envío.** `ZONCL_FETCH_DATA` es el punto de entrada principal: lo llaman el Data Modeler, los jobs de fondo y los disparadores de tiempo real. Las clases handler leen los datos, incluidas vistas CDS y tablas cluster, y arman el JSON según el medio de transmisión de cada endpoint: `ZONCL_OC_TABLE_HANDLER` (T, JSON plano por tabla), `ZONCL_OC_KDOC_HANDLER` (K, un documento anidado por objeto de negocio) o ambos (B), sobre la base común `ZONCL_OC_BASE_HANDLER`. `ZONCL_OC_ANY_HANDLER` envía las entidades ANY por paquetes y con workers en paralelo. El JSON se envía a destinos SM59 de tipo G, con failover a un destino secundario. `ZONCL_FETCH_DATA_V2`, una versión autónoma del motor, sigue atendiendo los flujos de RR. HH. y de condiciones de precio y los programas propios.
- **Envío por lotes.** Ejecutar una entidad en fondo desde `ZONT_ONECM` crea jobs `OC_<entidad>` (`ZONPG_ONECONNECT_BATCH`), cuyo seguimiento queda en `ZONTA_OC_BATCH`. Para volúmenes grandes, `ZONT_BATCH_ENTITY` programa un job ejecutor (`ZONPG_OC_ANY_ENTITY`) que reparte la ejecución en jobs worker paralelos, uno por tabla (`ZONPG_OC_ANY_WORKER`).
- **Envío en tiempo real.** Los disparadores estándar de SAP llaman al motor: eventos de workflow de tipos de objeto BOR y de clases (receptores `ZONFM_QUEUE_MANAGER` y `ZONCL_QUEUE_MANAGER`), mensajes de salida (rutina `JSON_SEND` del include `ZON_OC_NASTEDF0`, para un programa de procesamiento propio) e implementaciones de BAdI o de ampliación para condiciones de precio, infotipos de RR. HH. y órdenes internas. El paquete trae sus propios tipos de objeto BOR (`ZBUSONEPR`, `ZBUS2075`). `ZONTA_OC_EVENTS` es el catálogo de eventos soportados, y `ZONRE_OC_CONFIG_EVENT_CHECK` revisa la configuración de cada uno y puede crear los vínculos que falten. Los eventos de FI llegan a través de [`ZONIBEX_BTE`](04-zonibex-bte.md) y los eventos de negocio RAP a través de [`ZONIBEX_ONECONNECT_RAP_EVENT`](02-zonibex-oneconnect-rap-event.md). Una entidad también puede ejecutar su propia clase que implemente `ZONIF_CODE` (plantilla `ZONCL_SAMPLE_CODE`).
- **Parámetros y customizing.** `ZONT_OC_PARAM` mantiene los parámetros globales (`ZONTA_OC_PARAM`): destinos principal, secundario y de observabilidad, medio de transmisión, uso de alias, tamaño y empaquetado de los mensajes, interruptores de guardado de JSON y de log, y tags de sistema. Los dominios de negocio (`ZONTA_DOMAINS`) agrupan las entidades, y la clasificación de data products (`ZONTA_DATAPRODC`) forma parte de la metadata enviada. `ZONT_INTCUST` muestra el customizing interno; el resto de las tablas se mantiene en SM30.
- **Logs.** El motor escribe en el log de aplicación (SLG1, objeto `ZONI_OC`, un subobjeto por dominio de negocio), que se consulta con `ZONT_OC_LOG`. Opcionalmente, el JSON enviado también se graba en el log (`ZONCL_JSON_SAVE_LOG`) y los errores se envían como JSON a un destino de observabilidad (`RFC_OTEL`).
- **Reproceso.** Cada evento o envío se registra con su estado (`ZONTA_OC_FETCH_R`), y el JSON enviado se guarda (`ZONTA_OC_FETCHRP`) cuando el guardado de JSON está activo o el envío falla. `ZONT_REPRO` lista esos registros para previsualizarlos, reenviarlos (también a otro destino) o borrarlos, y puede correr en fondo para reprocesar los errores.
- **Herramientas y administración.** `ZONT_OC_SYNCH_META` arma el JSON de metadata de las entidades seleccionadas; `ZONT_A_TABLE` registra o envía tablas de condiciones de precio; `ZONT_REGEN_ALL` regenera las estructuras DDIC de las entidades en una orden de transporte; `ZONT_OC_CONVERT` migra el modelo anterior de columnas; `ZONT_OC_DELMEM` limpia los restos de las ejecuciones en fondo; `ZONT_DELETE` y `ZONPG_ONECONNECT_DELSING` borran entidades; `ZONT_REORG` cambia el sistema original de los objetos de repositorio.
- **Programas propios y ejemplos.** Los programas ABAP propios pueden enviar tablas Z o tablas internas mediante `ZONCL_FETCH_DATA` o `ZONCL_FETCH_DATA_V2`. `Z_PROGRAM_CUD_ZTABLES` (tablas `ZONTA_SO_H`, `ZONTA_SO_ITEM`) es un ejemplo.

## Puntos de entrada

| Transacción o programa | Propósito |
|---|---|
| `ZONT_ONECM` (`ZONPG_ONECONNECT_CUST_EXE`) | Data Modeler: modelar, generar, ejecutar, transportar, clonar y descargar entidades; acceso por menú al log, a los jobs (SM37), a los parámetros y a la metadata. |
| `ZONT_VARIANT` (`ZONPG_ONECONNECT_CUST_EXE`) | Entrada al Data Modeler por la pantalla de selección de variantes. |
| `ZONT_OC_PARAM` (SM30) | Parámetros globales (`ZONTA_OC_PARAM`). |
| `ZONT_INTCUST` (SM34) | Visualización del customizing interno: dominios, entidades, relaciones, columnas, alias, autorizaciones, parámetros y palabras reservadas. |
| SM30 | Mantenimiento del catálogo de eventos (`ZONTA_OC_EVENTS`), formatos de clave de eventos de clase (`ZONTA_OC_OTY_STR`), endpoints (`ZONTA_OC_ENDP`), clasificación de data products (`ZONTA_DATAPRODC`), variables dinámicas de fecha (`ZONTA_OC_VARDYN`) y otras tablas con diálogo de mantenimiento. |
| Jobs `OC_<entidad>` (`ZONPG_ONECONNECT_BATCH`) | Ejecución en fondo de una entidad lanzada desde `ZONT_ONECM`. |
| `ZONT_BATCH_ENTITY` (`ZONPG_OC_ANY_UI`) | Envía una entidad por lotes, repartida en jobs paralelos por tabla. |
| Job `ZOC_EXEC_*` (`ZONPG_OC_ANY_ENTITY`) | Ejecutor: calcula las claves raíz y lanza los jobs worker. |
| Jobs `ZOC_ANY_<tabla>_*` (`ZONPG_OC_ANY_WORKER`) | Worker: envía una tabla de la entidad para un paquete de claves. |
| Include `ZON_OC_NASTEDF0`, form `JSON_SEND` | Rutina que envía a OneConnect un mensaje de salida (NAST); se usa desde un programa de procesamiento propio que declare `NAST` y aporte el form `FILL_NAST_PROTOCOL`. |
| `ZONRE_OC_CONFIG_EVENT_CHECK` (SE38) | Monitor de configuración de eventos: revisa cada evento soportado y puede crear los vínculos que falten. |
| `ZONT_OC_LOG` (`ZONRE_OC_DISPLAY_LOG`) | Visor del log de aplicación (objeto `ZONI_OC`). |
| `ZONT_REPRO` (`ZONRE_OC_FETCH_REPRO`) | Revisión y reproceso de los eventos registrados y su JSON; puede correr en fondo para reprocesar errores. |
| `ZONT_OC_SYNCH_META` (`ZONRE_OC_SYNCH_METADATA`) | JSON de metadata de las entidades, para descargar o previsualizar. |
| `ZONT_A_TABLE` (`ZONPG_ONECONNECT_A_TABLES`) | Registrar tablas de condiciones de precio (`A<nnn>`) en la entidad ANY, o enviarlas. |
| `ZONT_REGEN_ALL` (`ZONPG_REGENERATE_ALL`) | Regenerar las estructuras DDIC de las entidades en una orden de transporte. |
| `ZONT_OC_CONVERT` (`ZONPG_CONVERT_COLUMNS`) | Migrar las definiciones de columnas de `ZONTA_OC_COLUMNS` a `ZONTA_OC_COL_ALL`. |
| `ZONT_OC_DELMEM` (`ZONPG_ONECONNECT_DELETE_MEM`) | Borrar los filtros guardados para las ejecuciones en fondo y cerrar sus entradas de control de jobs. |
| `ZONT_DELETE` (`ZONPG_ONECONNECT_DELALL`) | Borrar todas las entidades (pide confirmación). |
| `ZONPG_ONECONNECT_DELSING` (SE38) | Borrar las entidades seleccionadas. |
| `ZONT_REORG` (`ZONPG_ONECONNECT_REORG`) | Cambiar el sistema original y el responsable de objetos de repositorio. |
| `Z_PROGRAM_CUD_ZTABLES` (SE38) | Programa de ejemplo que envía tablas Z propias. |

## Tablas

| Tabla | Función | Tipo |
|---|---|---|
| `ZONTA_OBJ_OC` | Cabecera de la entidad: dominio, nombre, tipo de datos (maestro, transaccional, configuración), disparador (tipo de objeto BOR o de clase, objeto de documentos de modificación, clase de mensaje o evento BTE), clase propia, tipo de log y tags del JSON. | configuración (modelo de entidad) |
| `ZONTA_RELATIONS` | Tablas de cada entidad y cómo se unen; la secuencia 1 es la tabla raíz. | configuración (modelo de entidad) |
| `ZONTA_OC_COL_ALL` | Columnas de cada tabla de la entidad con alias, marcas de clave, selección y descripción, y posición. | configuración (modelo de entidad) |
| `ZONTA_OC_COLUMNS` | Configuración de columnas por dominio y entidad; la lee `ZONCL_FETCH_DATA_V2`. Ver también `ZONTA_OC_COL_ALL`. | configuración |
| `ZONTA_OC_CONV` | Nombres técnicos más cortos para los nombres de campo de más de 27 caracteres. | configuración (generada) |
| `ZONTA_OC_DDIC` | Estructuras y tipos tabla DDIC generados para cada entidad; se usan para verificarlos, regenerarlos, transportarlos y borrarlos. | configuración (generada) |
| `ZONTA_OC_ENDP` | Endpoints de cada entidad: destino SM59, medio de transmisión (T tabla, K KDOC, B ambos) y tipo de endpoint (REST o [Apache Kafka®](https://kafka.apache.org/)). | configuración |
| `ZONTA_OC_AUTH` | Objeto de autorización y valores que se verifican al abrir una entidad en el Data Modeler. | configuración |
| `ZONTA_OC_PARAM` | Parámetros globales con el formato de TVARVC: destinos (`RFC_DESTINATION`, `RFC_SECONDARY`, `RFC_OTEL`), transmisión y alias, volumen y empaquetado, guardado de JSON y log, tags de sistema. | configuración (contenido base) |
| `ZONTA_DOMAINS` | Dominios de negocio que agrupan entidades (finanzas, order to cash, procure to pay, ANY...); cada uno es además un subobjeto SLG1 de `ZONI_OC`. | configuración (contenido base) |
| `ZONTA_DATAPRODC` | Clasificación de data products por proceso (módulo y submódulo, escenario E2E, línea de negocio), que forma parte de la metadata enviada. | configuración (contenido base) |
| `ZONTA_OC_EVENTS` | Catálogo de eventos que pueden disparar entidades: tipos de objeto BOR, eventos de clase, objetos de negocio RAP y eventos BTE. | configuración (contenido base) |
| `ZONTA_OC_OTY_STR` | Para eventos de clase, la estructura DDIC con la que se divide la clave del evento en los campos clave de la tabla raíz. | configuración |
| `ZONTA_OC_RESERV` | Palabras clave SQL que no se permiten como alias. | configuración (contenido base) |
| `ZONTA_OC_ANYALIA` | Alias de las tablas que se envían mediante entidades ANY y de las tablas de condiciones. | configuración |
| `ZONTA_OC_VARIANT` | Líneas de variante por entidad, tabla y campo, con valores fijos o dinámicos. | configuración (variantes) |
| `ZONTA_OC_VAR_IT` | Valores de las líneas dinámicas de variante. | configuración (variantes) |
| `ZONTA_OC_FILTERS` | Condiciones de filtro fijas por variante y tabla. | configuración (variantes) |
| `ZONTA_OC_FRANGES` | Valores de filtro en forma de rango por variante, tabla y campo. | configuración (variantes) |
| `ZONTA_OC_VARDYN` | Variables dinámicas de fecha y hora de SAP que se ofrecen en las variantes. | configuración (contenido base) |
| `ZONTA_OC_BATCH` | Jobs de fondo lanzados para ejecutar entidades, con su estado (R en curso, F terminado, E error). | log / control de jobs |
| `ZONTCONNECTBATCH` | Tabla cluster que pasa los filtros de una ejecución en fondo al job batch. | temporal |
| `ZONTA_OC_FETCH_R` | Cabecera por evento o envío: objeto emisor, evento, dominio, entidad, destino y estado. | log / reproceso |
| `ZONTA_OC_FETCHRP` | JSON enviado por cabecera, con código de retorno, mensaje y estado (P procesado, E error, R reprocesado). | log / reproceso |
| `ZONTA_SO_H`, `ZONTA_SO_ITEM` | Cabecera y posiciones de pedido de venta de ejemplo, para mostrar cómo enviar tablas Z con una entidad ANY. | datos de aplicación (ejemplo) |

## Objetos estándar de SAP utilizados

| Objeto SAP | Tipo | Cómo se usa |
|---|---|---|
| `SD_COND_SAVE_A` | BAdI clásica | La implementación `ZON_COND_SAVE` envía en tiempo real los registros de condiciones de precio grabados (tablas `A<nnn>`) mediante `ZONFM_OC_PRICE_EVENT`. |
| `HRPAD00INFTY` | BAdI clásica | La implementación `ZONIM_HRPAD00INFTY` envía los registros de infotipos de PA al grabarlos o borrarlos (`ZONFM_ONE_CONNECT_HCM`). |
| `HRBAS00INFTY` | BAdI clásica | La implementación `ZONIM_HRBAS00INFTY` envía los registros de infotipos de PD al actualizarlos o borrarlos (`ZONFM_ONE_CONNECT_ORG`). |
| `SAPMKAUF`, form `SICHERN` | Punto de ampliación implícito | `ZONEI_INTERNAL_ORDER` dispara `ZBUS2075` `CREATED_Z` al grabar una orden interna. |
| `BUS2075` | Tipo de objeto BOR | `BUS2075` (orden interna) es el supertipo de `ZBUS2075`. |
| `SWE_EVENT_CREATE` | Módulo de funciones | Dispara los eventos BOR de las implementaciones de BAdI y de ampliación anteriores. |
| Vínculo de tipos de evento (SWE2 / SWETYPV), interfaz de receptor `SWETYPECOU`, `BI_EVENT_HANDLER_STATIC` | Eventos de workflow | Receptores: `ZONFM_QUEUE_MANAGER` para tipos de objeto BOR, `ZONCL_QUEUE_MANAGER` para eventos de clase y `ZONFM_COND_PRICE` para `ZBUSONEPR`. |
| `SWO_QUERY_KEYFIELDS` | Módulo de funciones | Lee los campos clave de un tipo de objeto BOR para dividir la clave del evento. |
| `CL_MDM_PRD_EVENTS`, `CL_MMIM_MATDOC_EVENT`, `CL_PP_WORK_CENTER_EVENT` | Clases de eventos | Eventos de clase: las dos primeras tienen un tratamiento específico en el motor; los formatos de clave `ZONST_MKPF` y `ZONST_CRHD` corresponden a las dos últimas y se aplican mediante `ZONTA_OC_OTY_STR`. |
| `CDPOS` | Tabla | Detecta borrados a partir del documento de modificación del evento. |
| Determinación de mensajes (NAST, NACE) | Procesamiento de mensajes | El form `JSON_SEND` del include `ZON_OC_NASTEDF0` envía un mensaje de salida desde un programa de procesamiento propio y llama a `ZONFM_OC_EVENTSEND`. |
| `SWFDEVTYP`, `SWFDEVENA`, `SWECDOBJ`, `TOJTB`, `SWOTLV`, `SEOCOMPO`, `VSEOCLASS`, `TBE34` | Tablas | Las lee `ZONRE_OC_CONFIG_EVENT_CHECK` para revisar, por cada evento soportado, los vínculos de eventos, los eventos por documentos de modificación (SWEC), los tipos BOR (SWO1), las clases y las BTE (producto `ZOCBTE`). |
| `KONH`, `KONP`, tablas de condiciones `A<nnn>` | Tablas | Condiciones de precio que envían `ZONFM_OC_PRICE_EVENT`, `ZONFM_COND_PRICE` y `ZONT_A_TABLE`; `KONH` (`KNUMH`) es además la clave del tipo BOR `ZBUSONEPR`. |
| `AUFK` | Tabla | Clave del tipo BOR `ZBUS2075` (`AUFNR`). |
| Tablas de infotipos de RR. HH. `PA<nnnn>` y `HRP<nnnn>` | Tablas | Registros de infotipos que envían los flujos de RR. HH. |
| Destinos SM59 (tipo G), `RFCDES` | Conectividad | Destinos de `ZONTA_OC_PARAM` (`RFC_DESTINATION`, `RFC_SECONDARY`, `RFC_OTEL`) y de `ZONTA_OC_ENDP`; su existencia y su tipo se validan en `RFCDES`. |
| `CL_HTTP_CLIENT` / `IF_HTTP_CLIENT` | Clases | POST HTTP del JSON al destino. |
| `/UI2/CL_JSON` | Clase | JSON del log de errores de observabilidad. |
| `CL_ABAP_GZIP` | Clase | Compresión de los JSON guardados. |
| `BAL_LOG_CREATE`, `BAL_LOG_MSG_ADD`, `BAL_DB_SAVE`, `BAL_DB_SEARCH`, `BAL_DB_LOAD`, `BAL_LOG_HDR_READ`, `BAL_LOG_MSG_READ` | Log de aplicación | Escritura y consulta del log SLG1, objeto `ZONI_OC`, con los dominios de negocio como subobjetos. |
| `XCO_CP_BAL` / `IF_XCO_CP_BAL_LOG` | Librería XCO | Logs SLG1 del JSON enviado y del reproceso. |
| `DDIF_FIELDINFO_GET`, `DDIF_TABL_GET`, `DDIF_TTYP_GET`, `DD02L` | Diccionario | Metadata de tablas y campos, detección de tablas cluster y ayuda de búsqueda de nombres de tabla. |
| `DDIF_TABL_PUT`, `DDIF_TABL_ACTIVATE`, `DDIF_TTYP_PUT`, `DDIF_TTYP_ACTIVATE`, `RS_DD_DELETE_OBJ`, `TR_TADIR_INTERFACE`, `RS_CORR_INSERT`, `TRINT_ORDER_CHOICE`, `TR_APPEND_TO_COMM_OBJS_KEYS`, `ENQUEUE_E_TRKORR`, `TRINT_TADIR_UPDATE` | Diccionario y sistema de transporte | Generan, activan y borran las estructuras DDIC de una entidad, las registran en un paquete y una orden de transporte, y actualizan TADIR en `ZONT_REORG`. |
| `CL_SADL_ENTITY_FACTORY`, `CL_DD_DDL_FIELD_TRACKER`, `DDL_OBJECT_NAMES` | Vistas CDS | Elementos clave, campos base y vista SQL de las vistas CDS que se usan en las entidades. |
| `NUMBER_GET_NEXT` (SNUM) | Rangos de números | ID de entidades y columnas (`ZONR_ENTIT`, `ZONR_COL_A`). |
| `AUTHORITY_CHECK` | Módulo de funciones | Verifica el objeto de autorización y los valores de `ZONTA_OC_AUTH`. |
| `FREE_SELECTIONS_INIT`, `FREE_SELECTIONS_DIALOG` | Módulos de funciones | Diálogo de filtros al ejecutar una entidad y en `ZONT_BATCH_ENTITY`. |
| `TVARVC`, `RP_CALC_DATE_IN_INTERVAL`, `RP_LAST_DAY_OF_MONTHS`, `RS_VARI_V_INIT`, `RS_VARI_V_INIT_TIME`, `RS_VARI_V_SAVE`, `RS_TIME_INPUT` | Tabla y módulos de funciones | Variables, fechas relativas y variables de selección de fecha y hora de las variantes dinámicas; `TVARVC` es además el formato de `ZONTA_OC_PARAM`. |
| `JOB_OPEN`, `JOB_CLOSE`, `BP_START_DATE_EDITOR`, `GET_JOB_RUNTIME_INFO`, `TBTCO`, SM37 | Procesamiento en fondo | Jobs `OC_<entidad>` y ANY, control de estado de los jobs y visualización de jobs desde el Data Modeler. |
| `INDX` | Tabla cluster | Pasa selecciones y paquetes de claves a los jobs ANY; formato de `ZONTCONNECTBATCH`. |
| `GUI_UPLOAD`, `F4_FILENAME`, `CL_GUI_FRONTEND_SERVICES`, `CL_FDT_XL_SPREADSHEET`, Excel por OLE | Archivos locales | Cargas (listas de objetos; el libro de reglas de orquestación RAP, `ZONCL_OC_UTILITY`) y descargas (JSON de metadata, Excel). |
| `CL_DEMO_OUTPUT`, `CL_SALV_TABLE`, `REUSE_ALV_GRID_DISPLAY` | Visualización | Vista previa del JSON, resumen del envío y listas ALV. |
| SM30 / SM34 | Mantenimiento de tablas | Diálogos de mantenimiento generados y cluster de vistas `ZONT_INTCUST`. |

## Manuales de uso relacionados

Los artículos del Help Center están en inglés.

- Creación de entidades y customizing principal: [documentación de OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/01-Entity_Creation_and_Main_Customizing.md) · [Help Center de Onibex](https://help.onibex.com/portal/en/kb/articles/sap-modeler-main-customizing-and-entity-creation)
- Carga de entidades preempaquetadas: [documentación de OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/02-Uploading_Prepackaged_Entities.md) (función reservada para el [producto completo](README.md))
- Actualización masiva de campos de entidades con Excel: [documentación de OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/03-Mass_Updating_Entity_Fields.md) · [Help Center de Onibex](https://help.onibex.com/portal/en/kb/articles/sap-data-modeler-mass-updating-entity-fields-excel) (función reservada para el [producto completo](README.md))
- Ejecución de entidades en modo batch: [documentación de OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/04-Entity_Execution_Batch_Mode.md) · [Help Center de Onibex](https://help.onibex.com/portal/en/kb/articles/sap-modeler-batch)
- Trabajo con la entidad ANY: [documentación de OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/05-Working_Entity_ANY.md) · [Help Center de Onibex](https://help.onibex.com/portal/en/kb/articles/sap-data-modeler-any-entity)
- Parámetros de customizing: [documentación de OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/06-Customizing_Parameters.md) · [Help Center de Onibex](https://help.onibex.com/portal/en/kb/articles/sap-data-modeler-customizing-parameters)
- Configuración y revisión de logs: [documentación de OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/07-Configuring_and_Reviewing_Logs.md) · [Help Center de Onibex](https://help.onibex.com/portal/en/kb/articles/sap-data-modeler-logs)
- Trabajo con variantes: [documentación de OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/09-Working_with_Variants.md) · [Help Center de Onibex](https://help.onibex.com/portal/en/kb/articles/sap-data-modeler-working-with-variants)
- Configuración de rangos de ID: [documentación de OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/10-Configuring_ID_Ranges.md) · [Help Center de Onibex](https://help.onibex.com/portal/en/kb/articles/sap-data-modeler-configuring-id-ranges)
- Alta disponibilidad (endpoint secundario): [documentación de OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/11-SetUp_High_Availability_for_OneConnect.md) · [Help Center de Onibex](https://help.onibex.com/portal/en/kb/articles/sap-data-modeler-set-up-high-availability-for-one-connect-for-sap)
- Reproceso de registros: [documentación de OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/12-Reprocessing_Records.md) · [Help Center de Onibex](https://help.onibex.com/portal/en/kb/articles/sap-data-modeler-reprocess-records)
- Envío de tablas Z desde un programa propio: [GitHub, ABAP RAP](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/13-Sending_Z_Tables_ABAP_RAP.md) · [GitHub, ABAP clásico](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/14-Sending_Z_Tables_Classic_ABAP.md) · [Help Center de Onibex](https://help.onibex.com/portal/en/kb/articles/sending-z-tables-via-sap-data-modeler-and-custom-z-program-for-classic-abap)
- Guía de envío de datos por RFC con `ZONCL_FETCH_DATA_V2`: [Help Center de Onibex](https://help.onibex.com/portal/en/kb/articles/rfc-data-sending-guide-zoncl-fetch-data-v2)
- Configuración del endpoint en SM59: [documentación de OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/15-Endpoint_Customization_SM59.md)
- Transacciones y roles de SAP: [documentación de OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/16-SAP_Transactions_and_Roles.md)
- Clases de mensaje como disparador de tiempo real (NACE): [Help Center de Onibex](https://help.onibex.com/portal/en/kb/articles/output-types-configuration-alternative-for-bor-and-rap-events) (función reservada para el [producto completo](README.md))
- Resumen de eventos de negocio (BOR y RAP): [documentación de OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/Business_Events_Overview.md)
- Creación y configuración de eventos de workflow (PFTC): [Help Center de Onibex](https://help.onibex.com/portal/en/kb/articles/pfct-create-and-configure-workflow-events)
- Cómo agregar nuevos eventos RAP al Data Modeler: [Help Center de Onibex](https://help.onibex.com/portal/en/kb/articles/how-to-add-new-rap-events-to-the-data-modeler)
- [Lista de objetos de este paquete](06-object-list/zonibex-oneconnect.md)

← Anterior: [Referencia](README.md) · Siguiente: [ZONIBEX_ONECONNECT_RAP_EVENT](02-zonibex-oneconnect-rap-event.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

Apache Kafka y el logo de Kafka son marcas comerciales de la Apache Software Foundation. SAP, ABAP y el logo de SAP son marcas comerciales de SAP SE o de una empresa afiliada a SAP en Alemania y otros países. Microsoft y Excel son marcas comerciales del grupo de empresas Microsoft. Onibex es una empresa independiente y no está respaldada ni patrocinada por la Apache Software Foundation, por SAP SE ni por Microsoft Corporation, ni afiliada a ellas.
