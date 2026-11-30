[English](../../../en/04-reference/06-object-list/zonibex-oneconnect-rap-event.md) · **Español** | [↑ Lista de objetos](README.md) | [Índice de la documentación](../../README.md) | [README del repositorio](../../../../README.md)

# Lista de objetos: `ZONIBEX_ONECONNECT_RAP_EVENT`

Los objetos de desarrollo del paquete, agrupados por tipo. *Descripción en SAP* es el texto breve que tiene el sistema, con el nombre del producto escrito OneConnect; *Para qué sirve* explica la función del objeto.

| Tipo de objeto | Cantidad |
|---|---:|
| [Transacciones](#tran) | 1 |
| [Programas](#prog) | 3 |
| [Clases](#clas) | 78 |
| [Interfaces](#intf) | 1 |
| [Tablas y estructuras](#tabl) | 3 |
| [Elementos de datos](#dtel) | 1 |
| [Ayudas de búsqueda](#shlp) | 1 |

<a id="tran"></a>

## Transacciones

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONT_RAPOE` | RAP - Orchestration Events | programa ZONRE_OC_CONF_RAP_EO | Mantiene las reglas de orquestación RAP y las supresiones, las carga desde Excel y limpia el log de eventos. |

<a id="prog"></a>

## Programas

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONRE_OC_CONF_RAP_EO` | RAP - Orchestration | Ejecutable | Programa de la transacción ZONT_RAPOE: mantiene las reglas de orquestación RAP y las supresiones, las carga desde Excel y limpia el log de eventos. |
| `ZONRE_OC_CONF_RAP_EO_I01` |  | Include | Include con las acciones de volver y salir de la pantalla de orquestación RAP. |
| `ZONRE_OC_CONF_RAP_EO_SPLIT_O01` |  | Include | Include que muestra las reglas seleccionadas en el ALV dividido de la pantalla de orquestación RAP. |

<a id="clas"></a>

## Clases

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONCL_ATP_SP_RAPEVENTS_HANDLER` | RAP EVENT FROM Supply Protection |  | Envía a OneConnect los eventos RAP de protección de suministro (I_SUPPLYPROTECTIONTP) según las reglas de orquestación: Created, Changed. |
| `ZONCL_CA_SIT_REO_HDL` | RAP EVENT FROM Situation Instances |  | Envía a OneConnect los eventos RAP de instancias de situación (C_SITNINSTANCETP) según las reglas de orquestación: Created, Changed, Completed, Deleted. |
| `ZONCL_CORE_CC_REO_HDL` | RAP EVENT FROM Classification Characteristic |  | Envía a OneConnect los eventos RAP de características de clasificación (I_CLFNCHARCFORKEYDATETP) según las reglas de orquestación: Created, Changed, Deleted. |
| `ZONCL_CORE_CCL_REO_HDL` | RAP EVENT FROM Classification Class |  | Envía a OneConnect los eventos RAP de clases de clasificación (I_CLFNCLASSFORKEYDATETP) según las reglas de orquestación: Created, Changed, Deleted. |
| `ZONCL_FI_AB_RAPEVENTS_HANDLER` | RAP EVENT FROM ACCOUNTING BILLING |  | Envía a OneConnect en tiempo real los eventos RAP de documentos de facturación (R_BILLINGDOCUMENTTP): Created, Changed, Canceled. |
| `ZONCL_FI_BCT_REO_HDL` | RAP EVENT FROM QM CLEARING BROKER ALL TRANSACTIONS |  | Envía a OneConnect los eventos RAP de compensación de conciliación de corredores (C_BRKRRECNCLNCLRGBRKRTRANSALL) según las reglas de orquestación: ProcessMatched. |
| `ZONCL_FI_BP_RAPEVENTS_HANDLER` | RAP EVENT FROM BUSINESS PARTNER |  | Envía a OneConnect en tiempo real los eventos RAP de interlocutores comerciales (I_BUSINESSPARTNERTP_2): Created, Changed. |
| `ZONCL_FI_BPUE_REO_HDL` | RAP EVENT FROM FI BUSINESS USER EVENT |  | Envía a OneConnect los eventos RAP de usuarios empresariales (C_BUSINESSUSEREVENT) según las reglas de orquestación: Created, Deleted. |
| `ZONCL_LE_CRD_RAPEVENTS_HANDLER` | RAP EVENT FROM CUSTOMER RETURNS DELIVERY |  | Envía a OneConnect en tiempo real los eventos RAP de entregas de devolución de cliente (R_CUSTOMERRETURNSDELIVERYTP): Created, Changed, Deleted. |
| `ZONCL_LE_INB_RAPEVENTS_HANDLER` | RAP EVENT FROM INBOUND DELIVERY |  | Envía a OneConnect en tiempo real los eventos RAP de entregas entrantes (R_INBOUNDDELIVERYTP): Created, Changed, Deleted. |
| `ZONCL_LE_JDC_RAPEVENTS_HANDLER` | RAP EVENT FROM JIT DELIVERY CONFIRMATION |  | Envía a OneConnect en tiempo real los eventos RAP de confirmaciones de entrega JIT (R_JITDELIVCONFTP): Created. |
| `ZONCL_LE_JTI_RAPEVENTS_HANDLER` | RAP EVENT FROM JUST IN TIME INBOUND CALL |  | Envía a OneConnect en tiempo real los eventos RAP de llamadas de entrada JIT (R_JITINBOUNDCALLTP): Created, Changed. |
| `ZONCL_LE_JTO_RAPEVENTS_HANDLER` | RAP EVENT FROM OUTBOUND DELIVERY |  | Envía a OneConnect en tiempo real los eventos RAP de entregas de salida (R_OUTBOUNDDELIVERYTP): Created, Changed, Deleted. |
| `ZONCL_MM_INV_RAPEVENTS_HANDLER` | RAP EVENT FROM PHYSICAL INVENTORY |  | Envía a OneConnect los eventos RAP de documentos de inventario físico (R_PHYSICALINVENTORYDOCUMENTTP) según las reglas de orquestación: Created, Changed, Deleted, StockCounted, Posted. |
| `ZONCL_MM_MB_RAPEVENTS_HANDLER` | RAP EVENT FROM MATERIAL BOM |  | Envía a OneConnect en tiempo real los eventos RAP de listas de materiales de mantenimiento (R_MAINTBILLOFMATERIALTP): Created, Changed. |
| `ZONCL_MM_MD_RAPEVENTS_HANDLER` | RAP Events From Material Document BDEF |  | Envía a OneConnect en tiempo real los eventos RAP de documentos de material (R_MATERIALDOCUMENTTP): Created, Canceled. |
| `ZONCL_MM_PC_RAPEVENTS_HANDLER` | RAP EVENT FROM PURCHASE CONTRACT |  | Envía a OneConnect en tiempo real los eventos RAP de contratos de compras (R_PURCHASECONTRACTTP): Created, Changed. |
| `ZONCL_MM_PIN_RAPEVENTS_HANDLER` | RAP EVENT FROM PURCHASING INFO RECORD |  | Envía a OneConnect en tiempo real los eventos RAP de registros info de compras (R_PURCHASINGINFORECORDTP): Created, Changed. |
| `ZONCL_MM_PO_RAPEVENTS_HANDLER` | RAP EVENT FROM PURCHASE ORDER |  | Envía a OneConnect en tiempo real los eventos RAP de pedidos de compra (R_PURCHASEORDERTP): Created, Changed, Approved (con el tipo de objeto R_PURCHASEORDERAP), ApprovalRejected, ItemChanged, ItemDeleted. |
| `ZONCL_MM_PR_RAPEVENTS_HANDLER` | RAP EVENT FROM PURCHASE REQUISITION |  | Envía a OneConnect en tiempo real los eventos RAP de solicitudes de pedido (R_PURCHASEREQUISITIONTP): Created, Changed, Approved, Rejected. |
| `ZONCL_MM_PRO_RAPEVENTS_HANDLER` | RAP EVENT FROM MATERIAL MASTER |  | Envía a OneConnect en tiempo real los eventos RAP del maestro de productos (R_PRODUCTTP): Created, Changed. |
| `ZONCL_MM_PSL_REO_HDL` | RAP EVENT FROM Purchasing Source List |  | Envía a OneConnect los eventos RAP de libros de pedidos (R_PURCHASINGSOURCELISTTP) según las reglas de orquestación: Created, Changed, Deleted. |
| `ZONCL_MM_RES_RAPEVENTS_HANDLER` | RAP EVENT FROM RESERVATION |  | Envía a OneConnect en tiempo real los eventos RAP de reservas (R_RESERVATIONDOCUMENTHEADERTP): Created, Changed, Deleted. |
| `ZONCL_MM_SA_RAPEVENTS_HANDLER` | RAP EVENT FROM SCHEDULING AGREEMENT |  | Envía a OneConnect en tiempo real los eventos RAP de planes de entregas de compras (R_SCHEDGAGRMTHDRTP): Created, Changed, Released. |
| `ZONCL_MM_SES_RAPEVENTS_HANDLER` | RAP EVENT FROM SERVICE ENTRY SHEET |  | Envía a OneConnect en tiempo real los eventos RAP de hojas de entrada de servicios (R_SERVICEENTRYSHEETTP): Created, Changed. |
| `ZONCL_MM_SL_RAPEVENTS_HANDLER` | RAP EVENT FROM SUPPLIER LIST |  | Envía a OneConnect en tiempo real los eventos RAP de listas de proveedores (R_SUPPLIERLISTTP): Activated, Deactivated. |
| `ZONCL_MM_SLS_RAPEVENTS_HANDLER` | RAP EVENT FROM SOURCING SUPPLIER LIST |  | Envía a OneConnect en tiempo real los eventos RAP de listas de proveedores de abastecimiento (R_SOURCINGSUPPLIERLISTTP): Approved, ApprovalRejected. |
| `ZONCL_MM_SP_RAPEVENTS_HANDLER` | RAP EVENT FROM SOURCING PROJECT |  | Envía a OneConnect en tiempo real los eventos RAP de proyectos de abastecimiento (R_SOURCINGPROJECTTP): Created, Changed, Published, Completed, Canceled, Deleted. |
| `ZONCL_MM_SQ_RAPEVENTS_HANDLER` | RAP EVENT FROM SUPPLIER QUOTATION |  | Envía a OneConnect en tiempo real los eventos RAP de ofertas de proveedor (R_SUPPLIERQUOTATIONTP): Submitted, Awarded, SuccssrDocCrted. |
| `ZONCL_OC_RAP_EO` | OneConnect - RAP Event Orchestration |  | Motor de orquestación: decide si se envía un evento RAP orquestado aplicando las reglas y supresiones, y registra cada evento. |
| `ZONCL_OC_RAP_EO_MGMT` | Management - RAP Event Orchestration Rec |  | Graba las reglas de orquestación y supresiones cargadas desde Excel y borra entradas antiguas del log de eventos RAP. |
| `ZONCL_PLM_CM_REO_HDL` | RAP EVENT FROM Change Master |  | Envía a OneConnect los eventos RAP de maestros de modificaciones (I_CHANGEMASTERTP) según las reglas de orquestación: Created, Changed, Deleted. |
| `ZONCL_PLM_CR_REO_HDL` | RAP EVENT FROM PLM CHANGE RECORD |  | Envía a OneConnect los eventos RAP de registros de modificación (A_CHANGERECORD) según las reglas de orquestación: Created, Changed. |
| `ZONCL_PLM_PSNH_REO_HDL` | RAP EVENT FROM Pure Substance Non Historic |  | Envía a OneConnect los eventos RAP de sustancias puras no históricas (R_PURESUBSTANCENONHISTORICTP) según las reglas de orquestación: Created, Changed, Deleted. |
| `ZONCL_PLM_R_REO_HDL` | RAP EVENT FROM Recipe |  | Envía a OneConnect los eventos RAP de recetas (R_RECIPETP) según las reglas de orquestación: Created, Changed, Deleted. |
| `ZONCL_PM_EQP_RAPEVENTS_HANDLER` | RAP EVENT FROM EQUIPMENT MASTER |  | Envía a OneConnect los eventos RAP de equipos (A_EQUIPMENT) según las reglas de orquestación: Created, Changed. |
| `ZONCL_PM_EQUI_REO_HDL` | RAP EVENT FROM EQUIPMENT MASTER |  | Envía a OneConnect los eventos RAP de equipos (A_EQUIPMENT) según las reglas de orquestación: creación, modificación, montaje y desmontaje. |
| `ZONCL_PM_FL_RAPEVENTS_HANDLER` | RAP EVENT FROM FUNCTIONAL LOCATION |  | Envía a OneConnect en tiempo real los eventos RAP de ubicaciones técnicas (R_FUNCTIONALLOCATIONTP): Created, Changed. |
| `ZONCL_PM_MAP_RAPEVENTS_HANDLER` | RAP EVENT FROM MEASURING POINT |  | Envía a OneConnect en tiempo real los eventos RAP de puntos de medida (R_MEASURINGPOINTTP): Created, Changed, Deleted. |
| `ZONCL_PM_MB_RAPEVENTS_HANDLER` | RAP EVENT FROM MAINTENANCE BOM |  | Envía a OneConnect en tiempo real los eventos RAP de listas de materiales de mantenimiento (R_MAINTBILLOFMATERIALTP): Created, Changed. |
| `ZONCL_PM_MC_RAPEVENTS_HANDLER` | RAP EVENT FROM MAINT ORDER CONFIRMATION |  | Envía a OneConnect en tiempo real los eventos RAP de confirmaciones de órdenes de mantenimiento (R_MAINTORDERCONFIRMATIONTP): Created, Canceled. |
| `ZONCL_PM_MD_RAPEVENTS_HANDLER` | RAP EVENT FROM MEASUREMENT DOCUMENT |  | Envía a OneConnect en tiempo real los eventos RAP de documentos de medición (R_MEASUREMENTDOCUMENTTP): Created, Changed. |
| `ZONCL_PM_MI_RAPEVENTS_HANDLER` | RAP EVENT FROM MAINTENANCE ITEM |  | Envía a OneConnect en tiempo real los eventos RAP de posiciones de mantenimiento (R_MAINTENANCEITEMTP): Created, Changed. |
| `ZONCL_PM_MOR_RAPEVENTS_HANDLER` | RAP EVENT FROM MAINTENANCE ORDER |  | Envía a OneConnect en tiempo real los eventos RAP de órdenes de mantenimiento (R_MAINTENANCEORDERTP): Approved, Rejected, Closed. |
| `ZONCL_PM_MP_RAPEVENTS_HANDLER` | RAP EVENT FROM MAINTENANCE PLANT |  | Envía a OneConnect en tiempo real los eventos RAP de planes de mantenimiento (R_MAINTENANCEPLANTP): Created, Changed. |
| `ZONCL_PM_NOT_RAPEVENTS_HANDLER` | RAP EVENT FROM MAINTENANCE NOTIFICATION |  | Envía a OneConnect en tiempo real los eventos RAP de avisos de mantenimiento (R_MAINTENANCENOTIFICATIONTP): Created, SetToInProcess, Completed. |
| `ZONCL_PM_TL_RAPEVENTS_HANDLER` | RAP EVENT FROM MAINTENANCE TASK LIST |  | Envía a OneConnect en tiempo real los eventos RAP de hojas de ruta de mantenimiento (R_MAINTENANCETASKLISTTP): Created, Changed. |
| `ZONCL_PP_INP_RAPEVENTS_HANDLER` | RAP EVENT FROM ENTERPRISE PROJECT |  | Envía a OneConnect los eventos RAP de proyectos empresariales (I_ENTERPRISEPROJECTTP_2) según las reglas de orquestación: creación, modificación y borrado de proyectos y elementos de proyecto. |
| `ZONCL_PP_KCC_RAPEVENTS_HANDLER` | RAP EVENT FROM KANBAN CONTROL CYCLE |  | Envía a OneConnect en tiempo real los eventos RAP de ciclos de control kanban (R_KANBANCONTROLCYCLETP): Created, Changed, Deleted. |
| `ZONCL_PP_MRH_RAPEVENTS_HANDLER` | RAP EVENT FROM MASTER RECIPE NON HISTORIC |  | Envía a OneConnect en tiempo real los eventos RAP de recetas maestras (I_MASTERRECIPENONHISTORICHDRTP): Created, Changed, Deleted. |
| `ZONCL_PP_POR_RAPEVENTS_HANDLER` | RAP EVENT FROM PROCESS ORDER |  | Envía a OneConnect en tiempo real los eventos RAP de órdenes de proceso (R_PROCESSORDERTP): Created, Changed. |
| `ZONCL_PP_PRO_RAPEVENTS_HANDLER` | RAP EVENT FROM PRODUCTION ORDER |  | Envía a OneConnect en tiempo real los eventos RAP de órdenes de fabricación (R_PRODUCTIONORDERTP): Created, Changed. |
| `ZONCL_PP_WOR_RAPEVENTS_HANDLER` | RAP EVENT FROM WORKCENTER |  | Envía a OneConnect en tiempo real los eventos RAP de puestos de trabajo (R_WORKCENTERTP): Created, Changed, Deleted. |
| `ZONCL_PS_PD_RAPEVENTS_HANDLER` | RAP EVENT FROM PROJECT DEFINITION |  | Envía a OneConnect en tiempo real los eventos RAP de proyectos (R_PROJECTTP_2): creación, modificación y borrado de definiciones de proyecto, elementos PEP e hitos. |
| `ZONCL_PS_PDE_RAPEVENTS_HANDLER` | RAP EVENT FROM PROJECT DEMAND |  | Envía a OneConnect en tiempo real los eventos RAP de demandas de proyecto (I_PROJECTDEMANDTP): creación, modificación y borrado. |
| `ZONCL_PS_PN_RAPEVENTS_HANDLER` | RAP EVENT FROM PROJECT NETWORK |  | Envía a OneConnect en tiempo real los eventos RAP de grafos de proyecto (R_PROJECTNETWORKTP): creación, modificación y borrado de grafos y sus actividades. |
| `ZONCL_QM_DEF_RAPEVENTS_HANDLER` | RAP EVENT FROM DEFECT |  | Envía a OneConnect en tiempo real los eventos RAP de defectos (R_DEFECTTP): Created, Changed. |
| `ZONCL_QM_ILO_RAPEVENTS_HANDLER` | RAP EVENT FROM INSPECTION LOT |  | Envía a OneConnect en tiempo real los eventos RAP de lotes de inspección (R_INSPECTIONLOTTP): Created, Changed, Canceled. |
| `ZONCL_QM_IP_REO_HDL` | RAP EVENT FROM QM INSPECTION PLAN |  | Envía a OneConnect los eventos RAP de planes de inspección (A_INSPECTIONPLAN) según las reglas de orquestación: Created, Changed, Deleted. |
| `ZONCL_QM_QN_RAPEVENTS_HANDLER` | RAP EVENT FROM QUALITY NOTIFICATION |  | Envía a OneConnect en tiempo real los eventos RAP de avisos de calidad (R_QLTYNOTIFICATIONTP): Created, Changed. |
| `ZONCL_QM_QP_RAPEVENTS_HANDLER` | RAP EVENT FROM QUALITY IN PROCUREMENT |  | Envía a OneConnect en tiempo real los eventos RAP de calidad en aprovisionamiento (R_QUALITYINPROCUREMENTTP): Created, Changed. |
| `ZONCL_QM_QP_REO_HDL` | RAP EVENT FROM QM A_QUALITYIN PROCUREMENT |  | Envía a OneConnect los eventos RAP de calidad en aprovisionamiento (A_QUALITYINPROCUREMENT) según las reglas de orquestación: Created, Changed. |
| `ZONCL_QM_QT_RAPEVENTS_HANDLER` | RAP EVENT FROM QUALITY TASK |  | Envía a OneConnect en tiempo real los eventos RAP de tareas de calidad (R_QUALITYTASKTP): Created, Changed, Completed. |
| `ZONCL_SD_CM_RAPEVENTS_HANDLER` | RAP EVENT FROM CUSTOMER MATERIAL |  | Envía a OneConnect en tiempo real los eventos RAP de registros info cliente-material (R_CUSTOMERMATERIALTP): Created, Changed, Deleted. |
| `ZONCL_SD_CMR_RAPEVENTS_HANDLER` | RAP EVENT FROM CREDIT MEMO REQUEST |  | Envía a OneConnect en tiempo real los eventos RAP de solicitudes de abono (R_CREDITMEMOREQUESTTP): Created, Changed, Deleted. |
| `ZONCL_SD_CR_RAPEVENTS_HANDLER` | RAP EVENT FROM CUSTOMER RETURN |  | Envía a OneConnect en tiempo real los eventos RAP de devoluciones de cliente (R_CUSTOMERRETURNTP): Created, Changed, Deleted. |
| `ZONCL_SD_DMR_RAPEVENTS_HANDLER` | RAP EVENT FROM DEBIT MEMO REQUEST |  | Envía a OneConnect en tiempo real los eventos RAP de solicitudes de cargo (R_DEBITMEMOREQUESTTP): Created, Changed, Deleted. |
| `ZONCL_SD_IND_RAPEVENTS_HANDLER` | RAP EVENT FROM INBOUND DELIVERY |  | Envía a OneConnect en tiempo real los eventos RAP de entregas entrantes (R_INBOUNDDELIVERYTP): Created, Changed, Deleted. |
| `ZONCL_SD_PCR_RAPEVENTS_HANDLER` | RAP EVENT FROM CONDITION RECORD FOR PRICING IN PURCHASING |  | Envía a OneConnect en tiempo real los eventos RAP de registros de condición de precio de compras (R_PURGPRCGCONDITIONRECORDTP): Created, Changed, Deleted. |
| `ZONCL_SD_PCRS_RAPEVENT_HANDLER` | RAP EVENT FROM CONDITION RECORD FOR PRICING IN SALES |  | Envía a OneConnect en tiempo real los eventos RAP de registros de condición de precio de ventas (R_SLSPRCGCONDITIONRECORDTP): Created, Changed, Deleted. |
| `ZONCL_SD_SBR_RAPEVENTS_HANDLER` | RAP EVENT FROM SALES BILLING DOCUMENT REQUEST |  | Envía a OneConnect en tiempo real los eventos RAP de solicitudes de documento de facturación (R_BILLINGDOCUMENTREQUESTTP): Created, Rejected, Deleted. |
| `ZONCL_SD_SC_RAPEVENTS_HANDLER` | RAP EVENT FROM SALES CONTRACT |  | Envía a OneConnect en tiempo real los eventos RAP de contratos de ventas (R_SALESCONTRACTTP): Created, Changed, Deleted. |
| `ZONCL_SD_SIN_RAPEVENTS_HANDLER` | RAP EVENT FROM SALES INQUIRY |  | Envía a OneConnect en tiempo real los eventos RAP de peticiones de oferta de ventas (R_SALESINQUIRYTP): Created, Changed, Deleted. |
| `ZONCL_SD_SO_REO_HDL` | RAP EVENT FROM SALES ORDER |  | Envía a OneConnect los eventos RAP de pedidos de cliente (R_SALESORDERTP) según las reglas de orquestación: 23 eventos de cabecera y posición, incluidos cambios de estado. |
| `ZONCL_SD_SOM_RAPEVENTS_HANDLER` | RAP EVENT FROM SALES DOCUMENT MASS CHANGE REQUEST |  | Envía a OneConnect en tiempo real los eventos RAP de solicitudes de modificación masiva de documentos de ventas (R_SLSDOCMASSCHGREQUESTTP): Completed. |
| `ZONCL_SD_SOW_RAPEVENTS_HANDLER` | RAP EVENT FROM SALES ORDER WITHOUT CHARGE |  | Envía a OneConnect en tiempo real los eventos RAP de pedidos sin cargo (R_SALESORDERWITHOUTCHARGETP): Created, Changed, Deleted. |
| `ZONCL_SD_SQ_RAPEVENTS_HANDLER` | RAP EVENT FROM SALES QUOTATION |  | Envía a OneConnect en tiempo real los eventos RAP de ofertas de ventas (R_SALESQUOTATIONTP): Created, Changed, Deleted. |
| `ZONCL_SD_SSA_RAPEVENTS_HANDLER` | RAP EVENT FROM SALES SCHEDULING AGREEMENT |  | Envía a OneConnect en tiempo real los eventos RAP de planes de entregas de ventas (R_SALESSCHEDGAGRMTTP): Created, Changed, Deleted. |

<a id="intf"></a>

## Interfaces

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONIF_OC_RAP_EVENTS` | Interface - RAP Events |  | Tipos de datos para cargar reglas de orquestación y supresiones desde Excel. |

<a id="tabl"></a>

## Tablas y estructuras

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONTA_OC_RAP_R` | OneConnect - RAP Events Rules | Tabla, clase de entrega C | Reglas de orquestación: para cada behavior y evento RAP, el tipo de objeto de OneConnect que se envía y si la regla está activa. |
| `ZONTA_OC_RAP_RL` | OneConnect - RAP Events Log | Tabla, clase de entrega A | Log de eventos RAP orquestados, con clave de negocio, fecha y hora, usuario y estado (procesado para envío o suprimido). |
| `ZONTA_OC_RAP_RS` | OneConnect - RAP Events Rules - Suppressions | Tabla, clase de entrega C | Reglas de supresión: eventos posteriores de un behavior, que se marcan como suprimidos si el evento raíz ya se registró para la misma instancia. |

<a id="dtel"></a>

## Elementos de datos

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONDE_OC_RAP_EVT` | RAP Event | dominio CHAR40 |  |

<a id="shlp"></a>

## Ayudas de búsqueda

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONSH_BDEF` | Class Names |  | Ayuda de búsqueda que lista las definiciones de behavior RAP para el campo behavior de las reglas de orquestación. |

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP y el logo de SAP son marcas comerciales de SAP SE o de una empresa afiliada a SAP en Alemania y otros países. Microsoft y Excel son marcas comerciales del grupo de empresas Microsoft. Onibex es una empresa independiente y no está respaldada ni patrocinada por SAP SE ni por Microsoft Corporation, ni afiliada a ellas.
