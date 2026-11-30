[English](../../../en/04-reference/06-object-list/zonibex-oneconnect.md) · **Español** | [↑ Lista de objetos](README.md) | [Índice de la documentación](../../README.md) | [README del repositorio](../../../../README.md)

# Lista de objetos: `ZONIBEX_ONECONNECT`

Los objetos de desarrollo del paquete, agrupados por tipo. *Descripción en SAP* es el texto breve que tiene el sistema, con el nombre del producto escrito OneConnect; *Para qué sirve* explica la función del objeto. Los objetos marcados con † son componentes de terceros; vea [THIRD-PARTY-NOTICES.md](../../../../THIRD-PARTY-NOTICES.md).

| Tipo de objeto | Cantidad |
|---|---:|
| [Transacciones](#tran) | 14 |
| [Programas](#prog) | 37 |
| [Clases](#clas) | 20 |
| [Interfaces](#intf) | 3 |
| [Grupos de funciones](#fugr) | 8 |
| [Tablas y estructuras](#tabl) | 56 |
| [Tipos de tabla](#ttyp) | 25 |
| [Elementos de datos](#dtel) | 96 |
| [Dominios](#doma) | 22 |
| [Ayudas de búsqueda](#shlp) | 6 |
| [Clases de mensajes](#msag) | 1 |
| [Objetos de rango de números](#nrob) | 2 |
| [Objetos de mantenimiento de tablas](#tobj) | 19 |
| [Clusters de vistas](#vcls) | 1 |
| [Tipos de objeto BOR](#sobj) | 2 |
| [Implementaciones de ampliación](#enho) | 1 |
| [Implementaciones de BAdI clásicas](#sxci) | 3 |
| [Valores de propuesta de autorización](#sush) | 3 |

<a id="tran"></a>

## Transacciones

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONT_A_TABLE` | OneConnect Send A Tables | programa ZONPG_ONECONNECT_A_TABLES | Carga una lista de tablas de condiciones (Axxx) para registrarlas en la entidad ANY o enviarlas con KONH y KONP. |
| `ZONT_BATCH_ENTITY` | Send Entity in Batch | programa ZONPG_OC_ANY_UI | Envía una entidad en batch: pide las selecciones y programa un job de fondo que reparte el envío en jobs paralelos. |
| `ZONT_DELETE` | Delete all entities | programa ZONPG_ONECONNECT_DELALL | Borra, previa confirmación, todas las entidades del Data Modeler con su customizing y, opcionalmente, sus estructuras generadas. |
| `ZONT_INTCUST` | Internal Customization | /*SM34 VCLDIR-VCLNAME=ZONT_INTCUST;SHOW=X; | Muestra el customizing interno de entidades, relaciones, columnas, parámetros y dominios (cluster de vistas, SM34). |
| `ZONT_OC_CONVERT` | Convert Columns to new Table | programa ZONPG_CONVERT_COLUMNS | Migra las definiciones de columnas de las entidades de la tabla antigua ZONTA_OC_COLUMNS a ZONTA_OC_COL_ALL. |
| `ZONT_OC_DELMEM` | Delete memory areas | programa ZONPG_ONECONNECT_DELETE_MEM | Limpia los filtros guardados de jobs batch ya inactivos y las entradas antiguas de control de jobs. |
| `ZONT_OC_LOG` | Visualiar Log OneConnect | programa ZONRE_OC_DISPLAY_LOG | Muestra el log de aplicación de OneConnect, filtrado por dominio, entidad, tabla, clave, fecha, usuario y tipo de mensaje. |
| `ZONT_OC_PARAM` | Parameter table | /*SM30 UPDATE=X;VIEWNAME=ZONTA_OC_PARAM; | Mantiene los parámetros globales de OneConnect (destino RFC, endpoint secundario, medio de transmisión, uso de alias, etc.). |
| `ZONT_OC_SYNCH_META` | Synch Metadata | programa ZONRE_OC_SYNCH_METADATA | Arma el JSON de metadatos de las entidades seleccionadas y lo descarga como archivo o muestra una vista previa. |
| `ZONT_ONECM` | OneConnect Main transaction | programa ZONPG_ONECONNECT_CUST_EXE | Transacción principal del Data Modeler: crear, generar, ejecutar, transportar, clonar y descargar entidades; acceso a logs, jobs y parámetros. |
| `ZONT_REGEN_ALL` | Regenerate all entities | programa ZONPG_REGENERATE_ALL | Regenera las estructuras DDIC de las entidades seleccionadas y las registra en una orden de transporte. |
| `ZONT_REORG` | Reorganization of objects | programa ZONPG_ONECONNECT_REORG | Cambia el sistema original y el responsable (TADIR) de los objetos de repositorio listados en un archivo cargado. |
| `ZONT_REPRO` | OneConnect Json Reprocess | programa ZONRE_OC_FETCH_REPRO | Revisa los eventos registrados con su JSON para previsualizarlos, reprocesarlos, cambiarles el destino o borrarlos, sobre todo los que están en error. |
| `ZONT_VARIANT` | OneConnect Main transaction | programa ZONPG_ONECONNECT_CUST_EXE | Abre el Data Modeler en la pantalla para seleccionar y grabar variantes de ejecución. |

<a id="prog"></a>

## Programas

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `Z_PROGRAM_CUD_ZTABLES` | send table to any | Ejecutable | Programa de ejemplo que crea, modifica o borra registros en las tablas demo ZONTA_SO_H y ZONTA_SO_ITEM y los envía mediante una entidad ANY. |
| `ZON_OC_NASTEDF0` | Include ZON_NASTEDF0 | Include | Rutina de procesamiento de mensajes (JSON_SEND) que envía a OneConnect en tiempo real el registro de salida (NAST). |
| `ZONECONNECT_PRICE_CONDITIONS` | Program for object type ZBUSONEPR : Price Conditions | Subroutine pool | Programa del tipo de objeto BOR ZBUSONEPR (condiciones de precio). |
| `ZONIN_OC_ANY_ENTITY_F01` | Include ZONPG_OC_ANY_EXECUTOR_F01 | Include | Parte de los programas de envío batch de entidades: selecciones, claves raíz, lectura por tabla y creación de jobs. |
| `ZONIN_OC_ANY_ENTITY_TOP` | Include ZONPG_OC_ANY_EXECUTOR_TOP | Include | Pantalla de selección (dominio, entidad, destino) y datos globales de los programas de envío batch de entidades. |
| `ZONIN_OC_ANY_WORKER_F01` | Include ZONIN_OC_ANY_WORKER_F01 | Include | Parte del programa worker: lee una tabla para las claves recibidas y la envía. |
| `ZONIN_OC_ANY_WORKER_TOP` | Include ZONIN_OC_ANY_WORKER_TOP | Include | Parámetros y datos globales del programa worker ZONPG_OC_ANY_WORKER. |
| `ZONIN_OC_SYNCH_METADATA_FORMS` |  | Include | Parte del programa de metadatos: arma el JSON de metadatos de cada entidad y lo descarga o muestra una vista previa. |
| `ZONIN_OC_SYNCH_METADATA_TOP` |  | Include | Pantalla de selección (dominio, entidad, archivo o vista previa) y datos globales del programa de metadatos. |
| `ZONPG_CONVERT_COLUMNS` | Conversión de tabla de Columnas | Ejecutable | Copia las definiciones de columnas de las entidades de la tabla antigua ZONTA_OC_COLUMNS a ZONTA_OC_COL_ALL, por dominio y entidad. |
| `ZONPG_OC_ANY_ENTITY` | Entity send by ANY | Ejecutable | Ejecutor batch que lee la tabla principal de una entidad y lanza jobs paralelos por tabla para enviar los datos. |
| `ZONPG_OC_ANY_UI` | Send Entity in Batch mode | Ejecutable | Programa de ZONT_BATCH_ENTITY: pide las selecciones de la entidad y programa el envío batch como job de fondo. |
| `ZONPG_OC_ANY_WORKER` | Worker program to send Entity by Any | Ejecutable | Job worker que envía los datos de una tabla de la entidad para las claves que recibe. |
| `ZONPG_ONECONNECT_A_TABLES` | OneConnect A Tables (Pricing) | Ejecutable | Carga una lista de tablas de condiciones (Axxx) y las registra en la entidad ANY o las envía con KONH y KONP. |
| `ZONPG_ONECONNECT_BATCH` | OneConnect Execution in Batch | Ejecutable | Programa de fondo de los jobs OC_: envía una entidad con sus filtros guardados o su variante y actualiza el control de jobs. |
| `ZONPG_ONECONNECT_BATCH_F01` |  | Include | Parte del programa de jobs batch: resuelve los valores de filtro de una variante guardada. |
| `ZONPG_ONECONNECT_CUS_EXE_CLS` |  | Include | Clases locales del programa del Data Modeler: eventos ALV, arrastrar y soltar, variantes y lista de salida. |
| `ZONPG_ONECONNECT_CUS_EXE_TOP` |  | Include | Datos globales y constantes del programa del Data Modeler, incluidos los objetos de rango de números. |
| `ZONPG_ONECONNECT_CUST_EXE` |  | Module pool | Programa del Data Modeler (ZONT_ONECM): interfaz para modelar entidades a partir de tablas y vistas CDS, generarlas y ejecutarlas. |
| `ZONPG_ONECONNECT_CUST_EXE_F01` |  | Include | Rutinas del Data Modeler: grabar customizing, joins, columnas, filtros, generación de estructuras, ejecución, transporte, descarga a Excel y clonado. |
| `ZONPG_ONECONNECT_CUST_EXE_PAI` |  | Include | Procesamiento de entrada (comandos de usuario y validaciones) de las pantallas del Data Modeler. |
| `ZONPG_ONECONNECT_CUST_EXE_PBO` |  | Include | Preparación de salida (status GUI, ALV y pantalla) de las pantallas del Data Modeler. |
| `ZONPG_ONECONNECT_DELALL` | Deletion of Entities | Ejecutable | Borra todas las entidades con su customizing y, opcionalmente, sus estructuras generadas. |
| `ZONPG_ONECONNECT_DELETE_MEM` | Delete Memory areas for Not active jobs | Ejecutable | Borra los filtros guardados de jobs batch ya inactivos y depura las entradas antiguas de control de jobs. |
| `ZONPG_ONECONNECT_DELSING` | Deletion of Entities | Ejecutable | Programa (sin transacción) que borra entidades seleccionadas con su customizing y, opcionalmente, sus estructuras generadas. |
| `ZONPG_ONECONNECT_REORG` | Reorganization of objects | Ejecutable | Actualiza el sistema original y el responsable en TADIR de los objetos listados en un archivo cargado. |
| `ZONPG_REGENERATE_ALL` | Regenerate all Active Entities | Ejecutable | Borra y regenera las estructuras DDIC de las entidades seleccionadas y las agrega a una orden de transporte. |
| `ZONPG_REGENERATE_ALL_F01` |  | Include | Parte del programa de regeneración: regenera cada entidad y maneja la orden de transporte. |
| `ZONRE_OC_CONFIG_EVENT_CHECK` | Monitor to Check OneConnect Events | Ejecutable | Revisa la configuración de cada evento en tiempo real (BOR, documentos de modificación, vínculo de eventos, BTE, RAP, entidad) y puede crear los vínculos faltantes. |
| `ZONRE_OC_DISPLAY_LOG` | Reporte de Log OneConnect | Ejecutable | Programa de ZONT_OC_LOG: muestra el log de aplicación de OneConnect en un ALV con filtros. |
| `ZONRE_OC_DISPLAY_LOG_CLASS` |  | Include | Manejo de los comandos de usuario del ALV del programa de visualización del log. |
| `ZONRE_OC_DISPLAY_LOG_F01` | Include ZONRE_ONI_DISPLAY_LOG_F01 | Include | Parte del programa de visualización del log: busca y lee el log, lo muestra en un ALV y ofrece ayudas de búsqueda. |
| `ZONRE_OC_DISPLAY_LOG_SEL` | Include ZONRE_ONI_DISPLAY_LOG_SEL | Include | Pantalla de selección del programa de visualización del log (objeto de log, entidad, fecha, tabla, clave, usuario, tipo de mensaje). |
| `ZONRE_OC_DISPLAY_LOG_TOP` | Declaración variables para Log OneConnect | Include | Datos globales del programa de visualización del log. |
| `ZONRE_OC_FETCH_REPRO` | Report - Repro Fetch Records | Ejecutable | Programa de ZONT_REPRO: lista los eventos registrados con su JSON para previsualizarlos y reprocesarlos; en fondo reprocesa los errores. |
| `ZONRE_OC_SYNCH_METADATA` | Synch Metadata | Ejecutable | Programa de ZONT_OC_SYNCH_META: arma el JSON de metadatos de las entidades seleccionadas y lo descarga o muestra una vista previa. |
| `ZRBUS2075` | Program for object type ZBUS2075 : Internal Order SUB | Subroutine pool | Programa del tipo de objeto BOR ZBUS2075 (orden interna), cuyos eventos dispara la ampliación ZONEI_INTERNAL_ORDER. |

<a id="clas"></a>

## Clases

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZCL_IM_ON_COND_SAVE` | Imp. class for BAdI imp. ZON_COND_SAVE |  | Envía a OneConnect en tiempo real los registros de condiciones de precio al grabarlos (BAdI SD_COND_SAVE_A). |
| `ZCL_IM_ONIM_HRBAS00INFTY` | Imp. class for BAdI imp. ZONIM_HRBAS00INFTY |  | Envía a OneConnect en tiempo real los registros de infotipos de planificación de personal (PD) modificados o borrados (BAdI HRBAS00INFTY). |
| `ZCL_IM_ONIM_HRPAD00INFTY` | Imp. class for BAdI imp. ZONIM_HRPAD00INFTY |  | Envía a OneConnect en tiempo real los registros de infotipos de datos maestros de personal (PA) modificados o borrados (BAdI HRPAD00INFTY). |
| `ZONCL_DYNAMIC_INTERPRETER` | OneConnect Dynamic Interpreter |  | Resuelve los valores dinámicos de las variantes (fechas relativas, variables de selección, variables TVARVC) en los filtros que se aplican a la entidad. |
| `ZONCL_FETCH_DATA` | Main class OneConnect |  | Motor principal de OneConnect: ejecuta las entidades, atiende los eventos en tiempo real y los mensajes de salida, y genera las estructuras de la entidad. |
| `ZONCL_FETCH_DATA_V2` | OneConnect |  | Versión independiente del motor de extracción y envío, que aún usan los flujos de HR, de condiciones de precio y de tablas propias. |
| `ZONCL_GENERIC_LOG` | Generic Log |  | Escribe mensajes de texto libre en el log de aplicación de OneConnect (SLG1, objeto ZONI_OC); lo usa el reproceso de JSON. |
| `ZONCL_JSON_SAVE_LOG` | Save json in log SAP |  | Graba cada JSON enviado en el log de aplicación (SLG1) cuando el parámetro JSON_TO_LOG está activo. |
| `ZONCL_OC_ANY_HANDLER` | KDOC Handler for OneConnect |  | Handler de entidades ANY: envía cualquier tabla, vista CDS, tabla de condiciones o de HR sin modelado previo, por paquetes o en jobs paralelos. |
| `ZONCL_OC_BASE_HANDLER` | Base Class for OneConnect procedure |  | Motor base: aplica filtros y variantes, lee los datos, arma y envía el JSON con failover, ejecuta jobs batch y escribe los logs. |
| `ZONCL_OC_CUSTOMIZING` | Customizing objects for OneConnect |  | Da soporte a las pantallas del Data Modeler: campos y claves, joins, filtros, validación de alias y exportación de la metadata a JSON o Excel. |
| `ZONCL_OC_KDOC_HANDLER` | KDOC Handler for OneConnect |  | Handler del medio de transmisión KDOC: envía o borra un documento JSON anidado por objeto de negocio, con sus tablas relacionadas. |
| `ZONCL_OC_LOG_MSG` | Process message to Log |  | Guarda los JSON enviados (si JSON_TO_DB está activo) y los fallidos, con su estado, para reprocesarlos con ZONT_REPRO. |
| `ZONCL_OC_TABLE_HANDLER` | KDOC Handler for OneConnect |  | Handler del medio de transmisión Table: envía los datos de la entidad como un JSON plano por tabla, incluidos los borrados. |
| `ZONCL_OC_UTILITY` | OC - Utility |  | Utilidad de Excel para seleccionar y cargar archivos .xlsx; la usa el programa de configuración de eventos de orquestación RAP. |
| `ZONCL_QUEUE_MANAGER` | Event Queue Manager |  | Receptor de eventos de workflow que pasa cada evento de SAP vinculado a OneConnect para el envío en tiempo real. |
| `ZONCL_RAPEVENT_FACTORY` | Class Factory to get data form Rap event |  | Configuración y validaciones comunes del log de eventos RAP y de JSON, y de los tipos de objeto configurados como entidad. |
| `ZONCL_SAMPLE_CODE` | OneConnect Sample Code |  | Plantilla que muestra cómo la clase ABAP propia de una entidad selecciona y envía sus datos; se copia al crear clases propias. |
| `ZONCL_UI2_CL_JSON` † | JSON converter |  | Convierte datos ABAP a JSON y viceversa para armar los mensajes de OneConnect. |
| `ZONCL_VARIANTS` | Variants |  | Gestiona las variantes de ejecución y los filtros de las entidades, incluidas las variables de selección y su ayuda de búsqueda. |

<a id="intf"></a>

## Interfaces

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONIF_CODE` | OneConnect |  | Interfaz que implementa la clase ABAP propia de una entidad para seleccionar y enviar sus datos. |
| `ZONIF_OC_DATA_HANDLER` | Interface for OneConnect |  | Interfaz común de los handlers de datos (base, Table, KDOC, ANY) para leer, enviar y borrar los datos de la entidad. |
| `ZONIF_OC_LOG_MSG` | Interface - Log Message |  | Constantes y tipos del log de envío de JSON, como los estados de registro que se usan en el reproceso. |

<a id="fugr"></a>

## Grupos de funciones

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZFG_OC_OTY_STR` | Extended Table Maintenance (Generated) | 2 módulos de función | Mantenimiento de tabla (SM30) de ZONTA_OC_OTY_STR, la estructura de clave por tipo de objeto para eventos de clase. |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZFG_OC_OTY_STR` | Upper-level extended table maintenance | módulo de función | Módulo generado de mantenimiento SM30 (nivel superior) de ZONTA_OC_OTY_STR. |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZFG_OC_OTY_STR` | Lower-level extended table maintenance | módulo de función | Módulo generado de mantenimiento SM30 (nivel inferior) de ZONTA_OC_OTY_STR. |
| `ZONFG_DOMAINS` | Function group for Domain View | 2 módulos de función | Mantenimiento de tabla (SM30) de ZONTA_DATAPRODC (clasificación de data products). |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_DOMAINS` | Upper-level extended table maintenance | módulo de función | Módulo generado de mantenimiento SM30 (nivel superior) de ZONTA_DATAPRODC. |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_DOMAINS` | Lower-level extended table maintenance | módulo de función | Módulo generado de mantenimiento SM30 (nivel inferior) de ZONTA_DATAPRODC. |
| `ZONFG_OC_FETCH` | Extended Table Maintenance (Generated) | 2 módulos de función | Mantenimiento de tabla (SM30) de ZONTA_OC_FETCH_R (eventos recibidos y su estado). |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_OC_FETCH` | Upper-level extended table maintenance | módulo de función | Módulo generado de mantenimiento SM30 (nivel superior) de ZONTA_OC_FETCH_R. |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_OC_FETCH` | Lower-level extended table maintenance | módulo de función | Módulo generado de mantenimiento SM30 (nivel inferior) de ZONTA_OC_FETCH_R. |
| `ZONFG_OC_FUNCTIONS` | Function Group for OneConnect | 2 módulos de función, 1 RFC | Módulos de función para el envío por mensajes de salida (NAST) y el envío en tiempo real de condiciones de precio. |
| &nbsp;&nbsp;&#8627; `ZONFM_OC_EVENTSEND` | Envía JSON OneConnect | módulo de función | Envía a OneConnect la entidad relacionada con un mensaje de salida (NAST); lo llama la rutina de salida JSON_SEND. |
| &nbsp;&nbsp;&#8627; `ZONFM_OC_PRICE_EVENT` | PRICE CONDITION REAL TIME | módulo de función, RFC | Envía una tabla de condiciones de precio (Axxx) con sus registros de KONH y KONP, al grabar o cargar condiciones. |
| `ZONFG_ONE_CONNECT_BATCH` | OneConnect Batch Process | 3 módulos de función, 2 RFC | Módulos de función para el envío batch y para recibir los eventos de SAP que inician el envío en tiempo real. |
| &nbsp;&nbsp;&#8627; `ZONFM_COND_PRICE` | Send price condition records (event receiver) to OneConnect | módulo de función, RFC | Recibe eventos de condiciones de precio y envía la tabla de condiciones (Axxx) relacionada. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_BATCH` | One Connec batch process | módulo de función | Envía una entidad o una tabla individual con los filtros recibidos; lo llama el programa de jobs batch. |
| &nbsp;&nbsp;&#8627; `ZONFM_QUEUE_MANAGER` | Send business object events (event receiver) to OneConnect | módulo de función, RFC | Recibe eventos de SAP mediante el vínculo de eventos, detecta borrados e inicia el envío en tiempo real. |
| `ZONFG_ONE_CONNECT_HCM` | OneConnect HCM | 2 módulos de función | Módulos de función que envían registros de infotipos de personal (PA) y de gestión de organización, llamados desde las BAdIs de HR. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_HCM` | OneConnect HCM | módulo de función | Envía a OneConnect un registro modificado de infotipo de personal; lo llama la BAdI HRPAD00INFTY. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_ORG` | OneConnect HCM | módulo de función | Envía a OneConnect un registro modificado de gestión de organización; lo llama la BAdI HRBAS00INFTY. |
| `ZONFG_ONE_CONNECT_OPENCURS` | OneConnect OPEn Cursor | 3 módulos de función, 2 RFC | Envía cada paquete de datos de una entidad ANY cuando se lee por paquetes. |
| &nbsp;&nbsp;&#8627; `ZONFM_ONE_CONNECT_CURSOR_UPDAT` | OneConnect open cursor in separate task | módulo de función | Envía un paquete JSON mientras una entidad ANY se envía por paquetes. |
| `ZONFG_ONECONNECT` | Extended Table Maintenance (Generated) | 2 módulos de función | Mantenimiento de tabla (SM30) de las tablas de customizing del Data Modeler (entidades, relaciones, columnas, parámetros, endpoints, eventos, variantes y otras). |
| &nbsp;&nbsp;&#8627; `TABLEFRAME_ZONFG_ONECONNECT` | Upper-level extended table maintenance | módulo de función | Módulo generado de mantenimiento SM30 (nivel superior) de las tablas de customizing del Data Modeler. |
| &nbsp;&nbsp;&#8627; `TABLEPROC_ZONFG_ONECONNECT` | Lower-level extended table maintenance | módulo de función | Módulo generado de mantenimiento SM30 (nivel inferior) de las tablas de customizing del Data Modeler. |

<a id="tabl"></a>

## Tablas y estructuras

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONST_AUTH_ALV` | Structure for Authorizations in ALV | Estructura |  |
| `ZONST_COLUMNS_ALV` | Structure for Columns in ALV | Estructura |  |
| `ZONST_COLUMNS_ALV_EXT` | Structure for Columns in ALV | Estructura |  |
| `ZONST_CRHD` | Structure for key of CL_PP_WORK_CENTER_EVENT | Estructura | Formato de clave con tipo e ID de objeto. |
| `ZONST_FIELD50` | Structure Field 50 char | Estructura |  |
| `ZONST_LOG_OTEL` | Structure - Log OTEL | Estructura | Registro de error con formato estilo OpenTelemetry (servicio, severidad, mensaje, detalles, contexto, metadatos) que se envía como JSON al destino RFC_OTEL. |
| `ZONST_LOG_OTEL_CONTEXT` | Structure - Log OTEL - Segment Context | Estructura |  |
| `ZONST_LOG_OTEL_CORR` | Correlation IDs | Estructura |  |
| `ZONST_LOG_OTEL_DETAILS` | Structure - Log OTEL - Segment Details | Estructura |  |
| `ZONST_LOG_OTEL_METADATA` | Structure - Log OTEL - Segment Metadata | Estructura |  |
| `ZONST_LOG_OTEL_SERVICE` | Structure - Log OTEL - Segment Service | Estructura |  |
| `ZONST_MKPF` | Structure for key of CL_MMIM_MATDOC_EVENT | Estructura | Formato de clave con ejercicio y documento de material. |
| `ZONST_OC_BTE` | BTE structure | Estructura | Parámetros que se pasan al procesamiento de eventos BTE: dominio, entidad, modo KDOC o tabla, destino, endpoints y opciones de alias. |
| `ZONST_OC_DATE` | Date from/to | Estructura |  |
| `ZONST_OC_EVENTID` | Structure for Eventid | Estructura | Campos de ID de evento y tags (TAG1 a TAG5) que se agregan a los registros del JSON si la entidad los activa. |
| `ZONST_OC_EXCEL_TABLELINE` | Excel table line | Estructura | Celda (fila, columna, valor, hoja) de un archivo Excel. |
| `ZONST_OC_FETCH` | for output alv send again json | Estructura |  |
| `ZONST_OC_LOG_EXT` | Log extension fields | Estructura | Campos extendidos de log por envío (entidad, tabla, clave, mensaje, endpoint, ID de JSON) para el log de aplicación de OneConnect. |
| `ZONST_OC_LOG_EXT_ALV` | Estructura de Log para ALV | Estructura |  |
| `ZONST_OC_LOG_EXTU` | Log extension fields | Estructura | Contexto que se adjunta a cada mensaje del log de OneConnect (entidad, tabla, clave, comentarios, endpoint) y que muestra el visor de log. |
| `ZONST_OC_RSPARAMS` | Parámetro de selección de OneConnect | Estructura | Línea de parámetro de selección con nombre de tabla (basada en la estructura SAP RSPARAMS) que se usa para guardar y pasar los valores de variante de una entidad. |
| `ZONST_OC_VAR` | OneConnect variant structure | Estructura |  |
| `ZONST_OC_VARIANT` | Structure to show variant information | Estructura |  |
| `ZONST_POSITIONS` | Structure to store positions in join | Estructura |  |
| `ZONST_RESULT` | Execution Results | Estructura |  |
| `ZONST_RSDS_WHERE` | Structure RSDS_WHERE | Estructura |  |
| `ZONST_TABLES_ALV` | Structure to show table data in ALV | Estructura |  |
| `ZONST_VARIANT_VTYPE` | Structure for VTYPE | Estructura |  |
| `ZONST_WTABLE` | Structure for where | Estructura |  |
| `ZONTA_DATAPRODC` | Valores de Dominio | Tabla, clase de entrega A | Catálogo de clasificación de data products (módulo, submódulo, escenario E2E, línea de negocio, grupo de procesos), que se ofrece como ayuda de búsqueda del tag TAG5 de la entidad. |
| `ZONTA_DOMAINS` | Valores de Dominio | Tabla, clase de entrega A | Dominios de negocio (áreas funcionales como finanzas u order to cash) que agrupan las entidades; cada uno es además un subobjeto del log. |
| `ZONTA_OBJ_OC` | Object Customizing for OneConnect. | Tabla, clase de entrega A | Cabecera de la entidad: dominio, nombre, tipo de datos, disparador (tipo de objeto, documento de modificación, clase de mensaje o evento BTE), clase propia, tipo de log y tags. |
| `ZONTA_OC_ANYALIA` | Alias for Any Tables | Tabla, clase de entrega A | Alias de las tablas que se envían mediante entidades ANY y mediante el envío de tablas de condiciones (tablas A). |
| `ZONTA_OC_AUTH` | Authorization object per Entity | Tabla, clase de entrega A | Objeto de autorización y valores de campo por entidad, que se verifican para el usuario al abrir la entidad en el Data Modeler. |
| `ZONTA_OC_BATCH` | Batch information to create jobs for OneConnect | Tabla, clase de entrega A | Seguimiento de los jobs de fondo que ejecutan entidades: job padre e hijo, programa, variante, periodicidad y estado. |
| `ZONTA_OC_COL_ALL` | Configuración de Columnas para tablas de OneConnect | Tabla, clase de entrega A | Columnas de cada tabla de la entidad (campo, alias, marcas de clave, selección y descripción, posición); el modelo de columnas vigente con el que se arma el JSON. |
| `ZONTA_OC_COLUMNS` | Configuración de Columnas para tablas de OneConnect | Tabla, clase de entrega A | Configuración de columnas por dominio y entidad; la lee ZONCL_FETCH_DATA_V2. Ver también ZONTA_OC_COL_ALL. |
| `ZONTA_OC_CONV` | Configuración de Columnas para tablas de OneConnect | Tabla, clase de entrega A | Nombres técnicos más cortos para los nombres de campo de la entidad de más de 27 caracteres, usados en las estructuras generadas y en el JSON. |
| `ZONTA_OC_DDIC` | Tabla de variables de variantes (específico mandante) | Tabla, clase de entrega A | Objetos DDIC (estructuras y tipos tabla) generados para cada entidad; se usan para verificarlos, regenerarlos, transportarlos y borrarlos. |
| `ZONTA_OC_ENDP` | Valores de Dominio | Tabla, clase de entrega A | Endpoints de cada entidad (destino SM59, medio de transmisión, tipo REST o [Apache Kafka®](https://kafka.apache.org/)); la entidad se envía a cada uno. |
| `ZONTA_OC_EVENTS` | Events for OneConnect | Tabla, clase de entrega A | Catálogo de eventos que pueden disparar entidades (tipos de objeto BOR o de clase, objetos de negocio RAP, eventos BTE), que revisa el monitor de eventos. |
| `ZONTA_OC_FETCH_R` | Fetch Records for OneConnect | Tabla, clase de entrega A | Registro de cabecera por evento o envío (objeto emisor, evento, dominio, entidad, destino, estado), base del reproceso de JSON en ZONT_REPRO. |
| `ZONTA_OC_FETCHRP` | Items for Json | Tabla, clase de entrega A | Posiciones de ZONTA_OC_FETCH_R: cada JSON enviado, con su resultado y estado, que se guarda si JSON_TO_DB está activo o el envío falla. |
| `ZONTA_OC_FILTERS` | Tabla de variables de variantes (específico mandante) | Tabla, clase de entrega A | Filtros fijos por variante y tabla de la entidad, que se aplican al ejecutar la entidad con esa variante. |
| `ZONTA_OC_FRANGES` | Filters in ranges form for OneConnect | Tabla, clase de entrega A | Valores de filtro en forma de rango (signo, opción, desde, hasta) por variante, tabla y campo de la entidad. |
| `ZONTA_OC_OTY_STR` | Structure definition to Object Type for OneConnect | Tabla, clase de entrega A | Por tipo de objeto de evento de clase, la estructura que lleva la clave del evento a la clave de la tabla raíz de la entidad. |
| `ZONTA_OC_PARAM` | Configuración de Parámetros para OneConnect | Tabla, clase de entrega A | Parámetros globales de OneConnect: destinos, medio de transmisión, uso de alias, límites de tamaño y de paquete, guardado de JSON, depuración y manejo de errores. |
| `ZONTA_OC_RESERV` | Reserved words | Tabla, clase de entrega A | Palabras reservadas (palabras clave SQL) que no pueden usarse como alias; el Data Modeler agrega un sufijo a los alias que coinciden. |
| `ZONTA_OC_VAR_IT` | OneConnect variant table | Tabla, clase de entrega A | Valores numéricos (signo, opción, desde, hasta) de las líneas dinámicas de variante, vinculados a ZONTA_OC_VARIANT. |
| `ZONTA_OC_VARDYN` | Dynamic Values for Dates OneConnect | Tabla, clase de entrega A | Variables dinámicas de fecha y hora de SAP que se ofrecen al definir variantes dinámicas, con su número de parámetros de desplazamiento. |
| `ZONTA_OC_VARIANT` | OneConnect variant table | Tabla, clase de entrega A | Definición de variantes por entidad, tabla y campo: valores fijos o dinámicos (variable de TVARVC o cálculo de fecha y hora). |
| `ZONTA_RELATIONS` | Valores de Dominio | Tabla, clase de entrega C | Tablas de cada entidad y sus joins (tabla padre, campos de unión, tipo de join, secuencia, nivel, alias); la secuencia 1 es la raíz. |
| `ZONTA_SO_H` | header sales order | Tabla, clase de entrega A | Tabla de ejemplo con cabeceras de pedido de venta que muestra cómo se envían tablas propias con una entidad ANY. |
| `ZONTA_SO_ITEM` | sales order item | Tabla, clase de entrega A | Tabla de ejemplo con posiciones de pedido de venta, hija de ZONTA_SO_H, usada en el mismo ejemplo de tablas propias. |
| `ZONTCONNECTBATCH` | INDX-Like Database Table | Tabla, clase de entrega A | Tabla clúster (tipo INDX) que guarda los filtros de selección de los jobs de fondo de las entidades. |
| `ZONTRSDSWHERE` | Línea larga de condición WHERE de OneConnect | Estructura | Línea larga de condición de selección (1.024 caracteres, basada en la estructura SAP RSDSWHERE) con la que se pasan selecciones dinámicas en OneConnect. |

<a id="ttyp"></a>

## Tipos de tabla

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZON_OC_TRSDSSELOPT` | Select options for OneConnect | tipo de línea RSDSSELOPT |  |
| `ZONTA_TT_VAR_IT` | Table type of zonta_oc_var_it | tipo de línea ZONTA_OC_VAR_IT |  |
| `ZONTA_TT_VARIANT` | Table type for zonta_oc_variant | tipo de línea ZONTA_OC_VARIANT |  |
| `ZONTT_COL_ALL` | Columns Table type | tipo de línea ZONTA_OC_COL_ALL |  |
| `ZONTT_COLUMNS` | Columns Table type | tipo de línea ZONTA_OC_COLUMNS |  |
| `ZONTT_COLUMNS_ALV_EXT` | Table type for ALV | tipo de línea ZONST_COLUMNS_ALV_EXT |  |
| `ZONTT_DD03P` | Table type dd03p  for OneConnect | tipo de línea DD03P |  |
| `ZONTT_E071` | Table type for E071 | tipo de línea E071 |  |
| `ZONTT_FILTERS` | Filters Table type | tipo de línea ZONTA_OC_FILTERS |  |
| `ZONTT_LOG_OTEL_CORR` | Correlation IDs | tipo de línea ZONST_LOG_OTEL_CORR |  |
| `ZONTT_OC_BTE` | Table type | tipo de línea ZONST_OC_BTE | Tabla de parámetros del procesamiento de eventos BTE. |
| `ZONTT_OC_COLUMNS` | Table type - ZONTA_OC_COLUMNS | tipo de línea ZONTA_OC_COLUMNS |  |
| `ZONTT_OC_DATE` | Date table | tipo de línea ZONST_OC_DATE |  |
| `ZONTT_OC_DDIC` | Table type for DDIC objects | tipo de línea ZONTA_OC_DDIC |  |
| `ZONTT_OC_ENDP` | Table type | tipo de línea ZONTA_OC_ENDP | Tabla de endpoints de la entidad (filas de ZONTA_OC_ENDP). |
| `ZONTT_OC_LOG_EXT` | Table type | tipo de línea ZONST_OC_LOG_EXT | Tabla de entradas de log extendido que se recogen durante un envío para el log de aplicación de OneConnect. |
| `ZONTT_OC_RSDS_SELOPT_T` | Table type for ranges | tipo de línea RSDSSELOPT |  |
| `ZONTT_OC_RSPARAMS_TT` | Table type for Variants | tipo de línea ZONST_OC_RSPARAMS |  |
| `ZONTT_POSITIONS` | Table to store positions | tipo de línea ZONST_POSITIONS |  |
| `ZONTT_RANGES` | Type table of ranges | tipo de línea ZONTA_OC_FRANGES |  |
| `ZONTT_RELATIONS` | Table type for Relations table | tipo de línea ZONTA_RELATIONS |  |
| `ZONTT_RESULT` | Execution Results | tipo de línea ZONST_RESULT |  |
| `ZONTT_RSDS_WHERE` | Table type RSDS_WHERE | tipo de línea ZONST_RSDS_WHERE |  |
| `ZONTT_WTABLE` | Table type for where | tipo de línea ZONST_WTABLE |  |
| `ZONTTRSDSWHERE` | Where Conditions | tipo de línea ZONTRSDSWHERE |  |

<a id="dtel"></a>

## Elementos de datos

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZABAP_BOOLEAN` | Truth Value: True/False | dominio ZABAP_BOOLEAN |  |
| `ZOND_STRING` | String |  |  |
| `ZOND_XSTRING` | XString | dominio RAWSTRING |  |
| `ZONDE_ALIAS` | Use Alias | dominio CHAR1 |  |
| `ZONDE_ALIASFLD` | Alias Campo | dominio ZONDO_ALIASFLD |  |
| `ZONDE_ALIASTAB` | Alias Tabla | dominio CHAR54 |  |
| `ZONDE_COUNTER` | Counter. | dominio INT3 |  |
| `ZONDE_CREATEAT` | Creation Time | dominio TIMEST |  |
| `ZONDE_DE_RAW` | ID único global para objeto de Dictionary ABAP | dominio ZONDO_RAW |  |
| `ZONDE_DESCFLD` | Descripción Campo | dominio CHAR120 |  |
| `ZONDE_DESCRIPTION` | Description | dominio CHAR150 |  |
| `ZONDE_DESCRIPTIONS` | Description | dominio ZONDO_DESCRIPTIONS |  |
| `ZONDE_DESCTAB` | Descripción Tabla | dominio CHAR120 |  |
| `ZONDE_DOMAIN` | Dominio | dominio CHAR50 | Dominio de negocio (área funcional, por ejemplo finanzas) que agrupa entidades; también es el subobjeto del log de OneConnect. |
| `ZONDE_E2E` | Solución E2E | dominio CHAR100 |  |
| `ZONDE_EVENTIDACTN` | Event ID Active | dominio XFELD |  |
| `ZONDE_FIELD50` | Field 50 Char | dominio CHAR50 |  |
| `ZONDE_FIELDM` | Campo Principal | dominio CHAR120 | Campo de unión de la tabla padre en una relación de la entidad (ZONTA_RELATIONS). |
| `ZONDE_FIELDNAME_LONG` | Nombre de campo | dominio CHAR120 |  |
| `ZONDE_FIELDNAME1` | Nombre de campo, parte 1 | dominio FDNAME | Primeros 27 caracteres de un nombre de campo largo, usados para armar un nombre técnico más corto (ZONTA_OC_CONV). |
| `ZONDE_FIELDNAME2` | Nombre de campo, parte 2 | dominio CHAR100 | Resto de un nombre de campo largo después de sus primeros 27 caracteres (ZONTA_OC_CONV). |
| `ZONDE_FIELDS` | Campo Secundario | dominio CHAR120 | Campo de unión de la tabla hija en una relación de la entidad (ZONTA_RELATIONS). |
| `ZONDE_ID` | ID | dominio ZONDO_ID | ID del Data Modeler de una entidad o de su conjunto de columnas, tomado de los rangos de números ZONR_ENTIT y ZONR_COL_A. |
| `ZONDE_IDJ` | ID Job | dominio CHAR20 | ID de ejecución de una corrida de fondo de una entidad (fecha, hora y sufijo), clave del seguimiento de jobs y de los filtros guardados. |
| `ZONDE_INDEX` | ID | dominio NUM3 |  |
| `ZONDE_JOINTYP` | Tipo Unión | dominio ZONDO_JOINT |  |
| `ZONDE_JSON_ID` | JSON ID | dominio NUMC10 |  |
| `ZONDE_KEYFLAG` | Campo llave | dominio XFELD |  |
| `ZONDE_LEVEL` | Level | dominio NUM2 |  |
| `ZONDE_LOB` | Línea de Negocio(LoB) | dominio CHAR100 |  |
| `ZONDE_MEMORY` | Memory Deleted | dominio BOOLEAN |  |
| `ZONDE_MODULE` | Dominio | dominio CHAR10 | Código del módulo SAP principal en la clasificación de data products (ZONTA_DATAPRODC). |
| `ZONDE_OC_CDOBJECTCL` | Change doc. Object | dominio OBJECTCL |  |
| `ZONDE_OC_COMMENTS` | Comments | dominio CHAR88 |  |
| `ZONDE_OC_DESCRIPTION` | Description | dominio CHAR250 |  |
| `ZONDE_OC_DURATION` | Duration in Secs | dominio ZONDO_OC_NUM30 |  |
| `ZONDE_OC_ENDP_TYPE` | EndPoint Type | dominio ZONDO_OC_ENDP_TYPE |  |
| `ZONDE_OC_EVENTID` | EventID | dominio CHAR80 |  |
| `ZONDE_OC_KEY` | Key | dominio CHAR20 |  |
| `ZONDE_OC_LEVEL` | Proceso | dominio NUM3 | Nivel de anidamiento de una tabla en la jerarquía de joins de una entidad (ZONTA_RELATIONS). |
| `ZONDE_OC_LOG_TYPE` | Log Type | dominio ZONDO_OC_LOG_TYPE |  |
| `ZONDE_OC_LOGID` | Execution ID | dominio INT10 |  |
| `ZONDE_OC_MODE` | Execution mode | dominio ZONDO_OC_MODE |  |
| `ZONDE_OC_NUM30` | Num30 | dominio ZONDO_OC_NUM30 |  |
| `ZONDE_OC_REQ` | Número de Req. | dominio ZONDO_OC_NUM30 |  |
| `ZONDE_OC_RSVARSVAR` | Variable type | dominio ZONDO_OC_RSVARSVAR |  |
| `ZONDE_OC_RSVARSVARS` | Variable type | dominio ZONDO_OC_RSVARSVARS |  |
| `ZONDE_OC_SAPVAR` | SAP Variable | dominio CHAR50 |  |
| `ZONDE_OC_SIBFTYPEID` | Object Type | dominio SIBFTYPEID |  |
| `ZONDE_OC_SIZE` | Size of JSON sent | dominio ZONDO_OC_NUM30 |  |
| `ZONDE_OC_STATUS` | Status send json | dominio ZOND_OC_STATUS |  |
| `ZONDE_OC_STATUS_HEADER` | Status send json | dominio ZOND_OC_STATUS |  |
| `ZONDE_OC_TABNAME` | Nombre de tabla | dominio AS4TAB |  |
| `ZONDE_OC_TABNAME_CONV` | Nombre de tabla | dominio AS4TAB |  |
| `ZONDE_OC_TAG_DATA` | Tag Data | dominio XFELD | Marca de la entidad para agregar los tags TAG1 a TAG5 a la sección properties del JSON. |
| `ZONDE_OC_TAG_METADATA` | Tag MetaData | dominio XFELD | Marca de la entidad para agregar los tags TAG1 a TAG5 y los campos de ID de evento a cada registro de datos del JSON. |
| `ZONDE_OC_TAG1` | Tag1 | dominio ZONDO_OC_TAG |  |
| `ZONDE_OC_TAG2` | Tag2 | dominio ZONDO_OC_TAG | Tag libre de la entidad que se envía con su JSON. |
| `ZONDE_OC_TAG3` | Tag3 | dominio ZONDO_OC_TAG | Tag libre de la entidad que se envía con su JSON. |
| `ZONDE_OC_TAG4` | Tag4 | dominio ZONDO_OC_TAG | Tag libre de la entidad que se envía con su JSON. |
| `ZONDE_OC_TAG5` | Tag5 | dominio ZONDO_OC_TAG | Tag de la entidad que se envía con su JSON; el Data Modeler lo llena con el prefijo de clasificación de data products. |
| `ZONDE_OC_TRANSMEDIUM` | Transmission Medium | dominio ZONDO_OC_TRANSMEDIUM |  |
| `ZONDE_OC_TRESENAME` | Reserved name | dominio ZONDO_OC_OBJNAME |  |
| `ZONDE_OC_VERSION` | Versión de la entidad | dominio ZONDO_OC_DDPOSITION |  |
| `ZONDE_OFFSET1` | Offset 1 | dominio ZONDO_OFFSET |  |
| `ZONDE_OFFSET2` | Offset 2 | dominio ZONDO_OFFSET |  |
| `ZONDE_OPTIONF` | Option enabled? | dominio XFELD |  |
| `ZONDE_PARENTREL` | Relación Padre | dominio TABNAME |  |
| `ZONDE_PID` | Dominio | dominio NUM3 |  |
| `ZONDE_POSITION` | Position | dominio NUM2 |  |
| `ZONDE_POSNR` | Item Number | dominio POSNR |  |
| `ZONDE_PROCESS` | Proceso | dominio CHAR40 |  |
| `ZONDE_PROCPREF` | Dominio | dominio CHAR12 | Prefijo de proceso (módulo y submódulo) que identifica una clasificación de data products; se guarda en el tag TAG5 de la entidad. |
| `ZONDE_REGISTROSN` | Número de Registros | dominio NUMC4 |  |
| `ZONDE_SELFLAG` | Campo Selección | dominio XFELD |  |
| `ZONDE_SEQUENCE` | Secuencia | dominio INT3 |  |
| `ZONDE_SIGN` | Sign | dominio ZONDO_SIGN |  |
| `ZONDE_SKEYFLAG` | Secondary Key Flag | dominio XFELD |  |
| `ZONDE_SMODULE` | Dominio | dominio CHAR10 | Código del submódulo SAP en la clasificación de data products (ZONTA_DATAPRODC). |
| `ZONDE_SOLPG` | Grupo de Proceso de Soluciones | dominio CHAR100 |  |
| `ZONDE_STRING` | String | dominio STRING |  |
| `ZONDE_SUBMNAME` | Nombre Submódulo | dominio CHAR100 |  |
| `ZONDE_SUBSEQUENCE` | Sub-Secuencia | dominio INT3 |  |
| `ZONDE_TAG1` | Tag1 | dominio STRING |  |
| `ZONDE_TAG2` | Tag2 | dominio STRING |  |
| `ZONDE_TAG3` | Tag3 | dominio STRING |  |
| `ZONDE_TAG4` | Tag4 | dominio STRING |  |
| `ZONDE_TAG5` | Tag5 | dominio STRING |  |
| `ZONDE_TYPE` | Type of data | dominio ZONDO_TIPE |  |
| `ZONDE_UPDATEAT` | Last Changed | dominio TIMEST |  |
| `ZONDE_UPDATEDBY` | Updated By | dominio USNAM |  |
| `ZONDE_UPDATEDON` | Updated on | dominio DATS |  |
| `ZONDE_VDESC` | Campo Principal | dominio CHAR120 |  |
| `ZONDE_VTYPE` | Campo Principal | dominio ZONDO_VTYPE |  |
| `ZONDE_WHERE` | Where Clause |  |  |
| `ZONDE_WINDOW` | Window | dominio ZONDO_WINDOW |  |

<a id="doma"></a>

## Dominios

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZABAP_BOOLEAN` | Truth Value: True/False | CHAR 1 |  |
| `ZOND_OC_STATUS` | Status send json | CHAR 2 |  |
| `ZONDO_ALIASFLD` | Alias Fieldname | CHAR 60 |  |
| `ZONDO_DESCRIPTIONS` | Description | CHAR 60 |  |
| `ZONDO_ID` | ID for OneConnect | NUMC 6 |  |
| `ZONDO_JOINT` | Tipo de Datos | CHAR 10 |  |
| `ZONDO_OC_DDPOSITION` | Posición Versión | NUMC 2 | Número de dos dígitos que se usa para la versión de la entidad. |
| `ZONDO_OC_ENDP_TYPE` | EndPoint Type | CHAR 1 |  |
| `ZONDO_OC_LOG_TYPE` | Log Type | CHAR 1 |  |
| `ZONDO_OC_MODE` | Execution Mode | CHAR 1 |  |
| `ZONDO_OC_NUM30` | Number30 | NUMC 30 |  |
| `ZONDO_OC_OBJNAME` | DD: Domain for SAP object name | CHAR 30 |  |
| `ZONDO_OC_RSVARSVAR` | Variable type | CHAR 1 |  |
| `ZONDO_OC_RSVARSVARS` | Variable type | CHAR 1 |  |
| `ZONDO_OC_TAG` | Tag | CHAR 200 |  |
| `ZONDO_OC_TRANSMEDIUM` | Transmission Medium | CHAR 1 |  |
| `ZONDO_OFFSET` | Offset | INT2 5 | Desplazamiento que se aplica a una variable dinámica de fecha u hora en una variante de la entidad. |
| `ZONDO_RAW` | RAW 3200 | RAW 3200 |  |
| `ZONDO_SIGN` | Sign | CHAR 1 | Signo más o menos que se aplica a un desplazamiento en un valor de variante dinámica. |
| `ZONDO_TIPE` | Type | CHAR 1 | Categoría de datos de una entidad: datos maestros, transaccionales o de configuración. |
| `ZONDO_VTYPE` | Variant type | CHAR 1 |  |
| `ZONDO_WINDOW` | Window | CHAR 1 | Cantidad de parámetros de desplazamiento que toma una variable dinámica de fecha u hora: uno o dos. |

<a id="shlp"></a>

## Ayudas de búsqueda

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONSH_BUS` | Search help for Change doc |  | Ayuda de búsqueda de tipos de objeto de evento (ZONTA_OC_EVENTS), usada en las tablas de eventos del núcleo y del paquete RAP. |
| `ZONSH_CHD` | Search help for Change doc |  | Ayuda de búsqueda del objeto de documentos de modificación y del tipo de objeto de una entidad, basada en ZONTA_OC_EVENTS. |
| `ZONSH_DOMAIN` | Search help for domain |  | Ayuda de búsqueda de dominios de negocio (ZONTA_DOMAINS), usada en las pantallas del Data Modeler. |
| `ZONSH_FETCH_INSTID` | Search Help instid |  | Ayuda de búsqueda de claves de objeto registradas en ZONTA_OC_FETCH_R, usada en el reproceso de eventos (ZONT_REPRO). |
| `ZONSH_FETCH_TYPEID` | Search Help typeid |  | Ayuda de búsqueda de tipos de objeto registrados en ZONTA_OC_FETCH_R, usada en el reproceso de eventos (ZONT_REPRO). |
| `ZONSH_TABNAME` | Search help for Table name |  | Ayuda de búsqueda de nombres de tabla, usada en una pantalla del Data Modeler. |

<a id="msag"></a>

## Clases de mensajes

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZON_CL_OC` |  | 130 mensajes | Clase de mensajes de OneConnect: mensajes de las pantallas del Data Modeler, generación y ejecución de entidades, envío, logs, Excel y variantes. |

<a id="nrob"></a>

## Objetos de rango de números

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONR_COL_A` | ID for columns in ZONTA_OC_COL_ALL | longitud del número según ZONDO_ID; los intervalos no se transportan | Rango de números de los ID de definición de columnas; el intervalo 01 se crea en SNUM. |
| `ZONR_ENTIT` | Entity for OneConnect | longitud del número según ZONDO_ID; los intervalos no se transportan | Rango de números de los ID de las entidades creadas en el Data Modeler; el intervalo 01 se crea en SNUM. |

<a id="tobj"></a>

## Objetos de mantenimiento de tablas

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONT_INTCUSTC` | Internal customization | grupo de funciones  | Objeto de mantenimiento del cluster de vistas de customizing ZONT_INTCUST (SM34). |
| `ZONTA_DATAPRODCS` | Data Product Classification | grupo de funciones ZONFG_DOMAINS | Mantenimiento SM30 de ZONTA_DATAPRODC: clasificación de módulos SAP en solución end-to-end, línea de negocio y grupo de procesos. |
| `ZONTA_DOMAINSS` | Domain | grupo de funciones ZONFG_ONECONNECT | Mantenimiento SM30 de ZONTA_DOMAINS: dominios de negocio usados como primer tag para agrupar entidades. |
| `ZONTA_OBJ_OCS` | Object Customizing for OneConnect. | grupo de funciones ZONFG_ONECONNECT | Mantenimiento SM30 de ZONTA_OBJ_OC, la cabecera de la entidad con su configuración principal. |
| `ZONTA_OC_ANYALIAS` | Alias for Any Tables | grupo de funciones ZONFG_ONECONNECT | Mantenimiento SM30 de ZONTA_OC_ANYALIA: alias de tablas para la entidad ANY. |
| `ZONTA_OC_AUTHS` | Authorization object per Entity | grupo de funciones ZONFG_ONECONNECT | Mantenimiento SM30 de ZONTA_OC_AUTH: objeto de autorización, campos y valores por entidad. |
| `ZONTA_OC_COL_ALLS` | Column Definition for OneConnect. | grupo de funciones ZONFG_ONECONNECT | Mantenimiento SM30 de ZONTA_OC_COL_ALL: columnas, alias y marcas de clave o selección de las tablas de la entidad. |
| `ZONTA_OC_COLUMNSS` | Column Definition for OneConnect. | grupo de funciones ZONFG_ONECONNECT | Mantenimiento SM30 de ZONTA_OC_COLUMNS, la tabla antigua de columnas reemplazada por ZONTA_OC_COL_ALL. |
| `ZONTA_OC_CONVS` | Column Definition for OneConnect. | grupo de funciones ZONFG_ONECONNECT | Mantenimiento SM30 de ZONTA_OC_CONV: definiciones adicionales de columnas por tabla de la entidad, con campos origen y alias. |
| `ZONTA_OC_DDICS` | Table of  DDIC objects per Entity | grupo de funciones ZONFG_ONECONNECT | Mantenimiento SM30 de ZONTA_OC_DDIC: objetos DDIC generados para cada entidad. |
| `ZONTA_OC_ENDPS` | EndPoint data for OneConnect | grupo de funciones ZONFG_ONECONNECT | Mantenimiento SM30 de ZONTA_OC_ENDP: endpoints y medio de transmisión por dominio y entidad. |
| `ZONTA_OC_EVENTSS` | Events for OneConnect | grupo de funciones ZONFG_ONECONNECT | Mantenimiento SM30 de ZONTA_OC_EVENTS: catálogo de eventos soportados, que revisa el monitor de eventos. |
| `ZONTA_OC_FETCH_RS` | Fetch Records for OneConnect | grupo de funciones ZONFG_OC_FETCH | Mantenimiento SM30 de ZONTA_OC_FETCH_R: eventos recibidos y su estado de procesamiento. |
| `ZONTA_OC_OTY_STRS` | Structure definition to Object Type for OneConnect | grupo de funciones ZFG_OC_OTY_STR | Mantenimiento SM30 de ZONTA_OC_OTY_STR: estructura de clave por tipo de objeto para eventos de clase. |
| `ZONTA_OC_PARAMS` | Parameter Customizing for OneConnect | grupo de funciones ZONFG_ONECONNECT | Mantenimiento SM30 de ZONTA_OC_PARAM, los parámetros globales (también disponible con ZONT_OC_PARAM). |
| `ZONTA_OC_RESERVS` | Reserved words | grupo de funciones ZONFG_ONECONNECT | Mantenimiento SM30 de ZONTA_OC_RESERV: palabras reservadas que no se pueden usar como nombres (por ejemplo AND, FROM). |
| `ZONTA_OC_VARDYNS` | Dynamic Values for Dates OneConnect | grupo de funciones ZONFG_ONECONNECT | Mantenimiento SM30 de ZONTA_OC_VARDYN: variables dinámicas de fecha disponibles en las variantes. |
| `ZONTA_OC_VARIANTS` | OneConnect variant table | grupo de funciones ZONFG_ONECONNECT | Mantenimiento SM30 de ZONTA_OC_VARIANT: variantes de ejecución guardadas de las entidades. |
| `ZONTA_RELATIONSS` | Relation table for OneConnect | grupo de funciones ZONFG_ONECONNECT | Mantenimiento SM30 de ZONTA_RELATIONS: tablas y joins de cada entidad. |

<a id="vcls"></a>

## Clusters de vistas

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONT_INTCUST` | Internal customization | objetos: ZONTA_OBJ_OC, ZONTA_RELATIONS, ZONTA_OC_COL_ALL, ZONTA_OC_COLUMNS, ZONTA_OC_PARAM, ZONTA_OC_ANYALIA, ZONTA_DOMAINS, ZONTA_OC_RESERV, ZONTA_OC_AUTH, ZONTA_OC_CONV | Cluster de vistas con el customizing del Data Modeler: entidades, relaciones, columnas, parámetros, alias ANY, dominios, palabras reservadas, autorizaciones y conversiones. |

<a id="sobj"></a>

## Tipos de objeto BOR

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZBUS2075` | Internal Order SUB | eventos: CREATED_Z | Subtipo de BUS2075 (orden interna) con el evento CREATED_Z, que se dispara al grabar una orden interna. |
| `ZBUSONEPR` | Price Conditions | eventos: CREATED, DELETE, UPDATE | Tipo de objeto BOR para registros de condición de precio con eventos CREATED, UPDATE y DELETE, que atiende ZONFM_COND_PRICE mediante los vínculos de eventos de ejemplo. |

<a id="enho"></a>

## Implementaciones de ampliación

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONEI_INTERNAL_ORDER` | Internal order | HOOK_IMPL | Lanza el evento de orden interna (tipo BOR ZBUS2075) al grabar una orden interna, para el envío en tiempo real. |

<a id="sxci"></a>

## Implementaciones de BAdI clásicas

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZON_COND_SAVE` | OneConnect Price Condition Real Time | BAdI SD_COND_SAVE_A | Implementación de BAdI clásica (SD_COND_SAVE_A) que envía a OneConnect los registros de condiciones de precio al grabarlos. |
| `ZONIM_HRBAS00INFTY` | OneConnect | BAdI HRBAS00INFTY | Implementación de BAdI clásica (HRBAS00INFTY) que envía los registros de infotipos de organización (PD) actualizados o borrados. |
| `ZONIM_HRPAD00INFTY` | OneConnect | BAdI HRPAD00INFTY | Implementación de BAdI clásica (HRPAD00INFTY) que envía los registros de infotipos de personal (PA) grabados o borrados. |

<a id="sush"></a>

## Valores de propuesta de autorización

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONFM_COND_PRICE              RF` | Send price condition records (event receiver) to OneConnect |  | Valores de propuesta de autorizaciones (SU24) del módulo RFC ZONFM_COND_PRICE, con el chequeo S_RFC marcado como mantenido. |
| `ZONFM_OC_PRICE_EVENT          RF` | PRICE CONDITION REAL TIME |  | Entrada SU24 del módulo RFC ZONFM_OC_PRICE_EVENT, sin propuestas de autorización. |
| `ZONFM_QUEUE_MANAGER           RF` | Send business object events (event receiver) to OneConnect |  | Valores de propuesta de autorizaciones (SU24) del módulo RFC ZONFM_QUEUE_MANAGER, el receptor de eventos, con el chequeo S_RFC marcado como mantenido. |

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

Apache Kafka y el logo de Kafka son marcas comerciales de la Apache Software Foundation. SAP, ABAP y el logo de SAP son marcas comerciales de SAP SE o de una empresa afiliada a SAP en Alemania y otros países. Microsoft y Excel son marcas comerciales del grupo de empresas Microsoft. Onibex es una empresa independiente y no está respaldada ni patrocinada por la Apache Software Foundation, por SAP SE ni por Microsoft Corporation, ni afiliada a ellas.
