[English](../../en/04-reference/02-zonibex-oneconnect-rap-event.md) · **Español** | [↑ Referencia](README.md) | [Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# ZONIBEX_ONECONNECT_RAP_EVENT — Eventos de negocio RAP en tiempo real

Este paquete conecta el OneConnect Data Modeler con los eventos de negocio RAP que SAP S/4HANA dispara para sus objetos de negocio estándar, como pedidos de compra, documentos de ventas, entregas, órdenes de mantenimiento y proyectos. Cada clase manejadora se suscribe a un behavior RAP estándar y, cuando SAP dispara uno de sus eventos, le pide al núcleo de OneConnect (paquete [`ZONIBEX_ONECONNECT`](01-zonibex-oneconnect.md)) que envíe en tiempo real las entidades configuradas para ese objeto. Los eventos RAP solo existen en SAP S/4HANA, por lo que este paquete forma parte únicamente de la versión para SAP S/4HANA. Su subpaquete `ZONIBEX_ONECONNECT_RAP_EO` agrega reglas configurables que deciden qué eventos se envían.

## Qué hace

- **Manejadores RAP clásicos.** 58 clases con nombre `ZONCL_<módulo>_<objeto>_RAPEVENTS_HANDLER`, una por behavior de SAP. Envían los datos de todas las entidades cuyo *Object Type* es el nombre del behavior, con el evento como `CREATE`, `CHANGE` o `DELETE` (el manejador de pedidos de compra también usa nombres como `APPROVED` e `ITEMCHANGED`). Ejemplos: `ZONCL_MM_PO_RAPEVENTS_HANDLER` (pedido de compra), `ZONCL_SD_CR_RAPEVENTS_HANDLER` (devolución de cliente), `ZONCL_PM_NOT_RAPEVENTS_HANDLER` (aviso de mantenimiento).
- **Manejadores RAP orquestados.** 18 clases, la mayoría con nombre `ZONCL_<módulo>_<objeto>_REO_HDL`. Las reglas del subpaquete deciden si cada evento se envía y con qué tipo de objeto de OneConnect; el nombre del evento RAP se envía tal cual. Ejemplos: `ZONCL_SD_SO_REO_HDL` (pedido de cliente, 23 eventos de cabecera y posición), `ZONCL_PM_EQUI_REO_HDL` (equipo), `ZONCL_PLM_CM_REO_HDL` (maestro de modificaciones).
- **Cobertura.** 73 behaviors estándar de SAP en Finanzas, ejecución logística (entregas, JIT), compras y gestión de inventario, PLM, mantenimiento, producción, sistema de proyectos, gestión de calidad y ventas, además de clasificación, gestión de situaciones y protección de suministro. La lista completa está en [Objetos estándar de SAP utilizados](#objetos-estándar-de-sap-utilizados).
- **Activación.** El behavior se registra en el catálogo de eventos `ZONTA_OC_EVENTS` (SM30) y se crea en `ZONT_ONECM` una entidad con el nombre del behavior como *Object Type*. Los manejadores orquestados necesitan además una regla activa en `ZONT_RAPOE`; en ese caso la entidad usa el tipo de objeto definido en la regla.
- **Log.** Cada manejador registra lo que procesó en el log de aplicación (SLG1, objeto `ZONI_OC`, subobjeto `RAP_EVENT`), con un ID externo por manejador, por ejemplo `PO` o `RAP_SO`.

### Subpaquete `ZONIBEX_ONECONNECT_RAP_EO` — Orquestación de eventos RAP

El subpaquete agrega una capa de decisión configurable entre un evento RAP y el envío a OneConnect. Los manejadores orquestados le preguntan al motor `ZONCL_OC_RAP_EO` si el behavior y el evento están activos y a qué tipo de objeto de OneConnect corresponden. Las reglas se mantienen con la transacción `ZONT_RAPOE`.

- **Validación de la regla** (`ZONTA_OC_RAP_R`). Tiene que existir una regla activa para el behavior y el evento RAP. Si no, el manejador escribe "Behavior … not configured / not active for event …" en SLG1 y no envía nada.
- **Validación de la entidad.** El tipo de objeto de la regla tiene que ser el *Object Type* de una entidad del Data Modeler. Si no, el log muestra "RAP EVENT: … not configured in the One Connect process" y no se envía nada.
- **Supresiones** (`ZONTA_OC_RAP_RS`). Un evento puede declararse como evento posterior de un evento raíz del mismo behavior. Si el evento raíz de la misma instancia ya está en el log, el evento posterior se registra como suprimido.
- **Log de eventos** (`ZONTA_OC_RAP_RL`). Una fila por instancia y evento, con la clave de negocio, la fecha y hora, el usuario y el estado (procesado para envío o suprimido).
- **Mantenimiento de reglas** (`ZONT_RAPOE`, programa `ZONRE_OC_CONF_RAP_EO`, clase `ZONCL_OC_RAP_EO_MGMT`), con tres modos:
  - *Report*: muestra las reglas de los behaviors seleccionados y, con doble clic, las supresiones de una regla; permite activar o desactivar reglas y agregar supresiones.
  - *Load Excel*: carga reglas y supresiones desde un libro con las hojas "Events" (behavior, evento, tipo de objeto de OneConnect, activo) y "Supress Event" (behavior, evento raíz, evento a suprimir).
  - *Delete Log*: borra las entradas del log más antiguas que la cantidad de segundos indicada.
- **Ayuda de búsqueda.** `ZONSH_BDEF` lista las definiciones de behavior RAP para el campo behavior de las reglas.

## Puntos de entrada

| Transacción o programa | Propósito |
|---|---|
| Eventos de negocio RAP de SAP S/4HANA (sin transacción) | SAP llama a las clases manejadoras cuando un behavior suscrito dispara un evento, por ejemplo al crear un pedido de compra. |
| `ZONT_RAPOE` (`ZONRE_OC_CONF_RAP_EO`) | Mantiene las reglas de orquestación y las supresiones, las carga desde Excel y borra entradas antiguas del log. |
| `ZONT_ONECM` (paquete núcleo) | Crea la entidad cuyo *Object Type* es el behavior RAP o el tipo de objeto de la regla. |
| SM30, tabla `ZONTA_OC_EVENTS` (paquete núcleo) | Registra el behavior RAP en el catálogo de eventos. |
| SLG1, objeto `ZONI_OC`, subobjeto `RAP_EVENT` | Muestra qué eventos procesó cada manejador y por qué un evento orquestado no se envió. |

## Tablas

El paquete no tiene tablas propias; el subpaquete tiene tres. Los manejadores usan además dos tablas del paquete núcleo.

| Tabla | Rol | Tipo |
|---|---|---|
| `ZONTA_OC_RAP_R` (subpaquete) | Reglas de orquestación: behavior y evento RAP → tipo de objeto de OneConnect, indicador activo. | configuración |
| `ZONTA_OC_RAP_RS` (subpaquete) | Reglas de supresión ligadas a una regla raíz. | configuración |
| `ZONTA_OC_RAP_RL` (subpaquete) | Log de eventos RAP orquestados; se limpia con el modo *Delete Log* de `ZONT_RAPOE`. | log |
| `ZONTA_OBJ_OC` (paquete núcleo) | Entidades del Data Modeler; los manejadores buscan una entidad cuyo *Object Type* sea el nombre del behavior o el tipo de objeto de la regla. | configuración |
| `ZONTA_OC_EVENTS` (paquete núcleo) | Catálogo de eventos donde se registra cada behavior RAP antes de usarlo en una entidad. | configuración |

## Objetos estándar de SAP utilizados

Infraestructura y fuentes de datos:

| Objeto SAP | Tipo | Cómo se usa |
|---|---|---|
| Eventos de negocio RAP (`FOR EVENTS OF`, `FOR ENTITY EVENT`) | ABAP RAP | Suscripción de cada clase manejadora a una definición de behavior estándar. |
| `CL_ABAP_BEHAVIOR_EVENT_HANDLER` | Clase | Clase base de los manejadores de eventos. |
| `XCO_CP_BAL` | Clase (biblioteca XCO) | Escribe el log del manejador en el log de aplicación (SLG1). |
| Definiciones de behavior RAP (`BDEF`), `TADIR` | Objetos de repositorio, tabla | Los lista la ayuda de búsqueda `ZONSH_BDEF` para las reglas de orquestación. |

Definiciones de behavior RAP a las que se suscribe el paquete ("orq." = manejador orquestado, que necesita una regla en `ZONT_RAPOE`):

| Objeto SAP | Tipo | Cómo se usa |
|---|---|---|
| `R_BILLINGDOCUMENTTP` | Behavior RAP (FI/SD) | Documento de facturación: Created, Changed, Canceled — `ZONCL_FI_AB_RAPEVENTS_HANDLER` |
| `I_BUSINESSPARTNERTP_2` | Behavior RAP (FI) | Interlocutor comercial: Created, Changed — `ZONCL_FI_BP_RAPEVENTS_HANDLER` |
| `C_BRKRRECNCLNCLRGBRKRTRANSALL` | Behavior RAP (FI) | Compensación de conciliación de corredores: ProcessMatched — `ZONCL_FI_BCT_REO_HDL` (orq.) |
| `C_BUSINESSUSEREVENT` | Behavior RAP (FI) | Eventos de usuario empresarial: Created, Deleted — `ZONCL_FI_BPUE_REO_HDL` (orq.) |
| `R_INBOUNDDELIVERYTP` | Behavior RAP (LE) | Entrega entrante: Created, Changed, Deleted — `ZONCL_LE_INB_RAPEVENTS_HANDLER` y `ZONCL_SD_IND_RAPEVENTS_HANDLER` |
| `R_OUTBOUNDDELIVERYTP` | Behavior RAP (LE) | Entrega de salida: Created, Changed, Deleted — `ZONCL_LE_JTO_RAPEVENTS_HANDLER` |
| `R_CUSTOMERRETURNSDELIVERYTP` | Behavior RAP (LE) | Entrega de devolución de cliente: Created, Changed, Deleted — `ZONCL_LE_CRD_RAPEVENTS_HANDLER` |
| `R_JITDELIVCONFTP` | Behavior RAP (LE) | Confirmación de entrega JIT: Created — `ZONCL_LE_JDC_RAPEVENTS_HANDLER` |
| `R_JITINBOUNDCALLTP` | Behavior RAP (LE) | Llamada de entrada JIT: Created, Changed — `ZONCL_LE_JTI_RAPEVENTS_HANDLER` |
| `R_PURCHASEORDERTP` | Behavior RAP (MM) | Pedido de compra: Created, Changed, Approved, ApprovalRejected, ItemChanged, ItemDeleted — `ZONCL_MM_PO_RAPEVENTS_HANDLER` (Approved se envía con el tipo de objeto `R_PURCHASEORDERAP`) |
| `R_PURCHASEREQUISITIONTP` | Behavior RAP (MM) | Solicitud de pedido: Created, Changed, Approved, Rejected — `ZONCL_MM_PR_RAPEVENTS_HANDLER` |
| `R_PURCHASECONTRACTTP` | Behavior RAP (MM) | Contrato de compras: Created, Changed — `ZONCL_MM_PC_RAPEVENTS_HANDLER` |
| `R_SCHEDGAGRMTHDRTP` | Behavior RAP (MM) | Plan de entregas de compras: Created, Changed, Released — `ZONCL_MM_SA_RAPEVENTS_HANDLER` |
| `R_PURCHASINGINFORECORDTP` | Behavior RAP (MM) | Registro info de compras: Created, Changed — `ZONCL_MM_PIN_RAPEVENTS_HANDLER` |
| `R_PURCHASINGSOURCELISTTP` | Behavior RAP (MM) | Libro de pedidos: Created, Changed, Deleted — `ZONCL_MM_PSL_REO_HDL` (orq.) |
| `R_SUPPLIERLISTTP` | Behavior RAP (MM) | Lista de proveedores: Activated, Deactivated — `ZONCL_MM_SL_RAPEVENTS_HANDLER` |
| `R_SOURCINGSUPPLIERLISTTP` | Behavior RAP (MM) | Lista de proveedores de abastecimiento: Approved, ApprovalRejected — `ZONCL_MM_SLS_RAPEVENTS_HANDLER` |
| `R_SOURCINGPROJECTTP` | Behavior RAP (MM) | Proyecto de abastecimiento: Created, Changed, Published, Completed, Canceled, Deleted — `ZONCL_MM_SP_RAPEVENTS_HANDLER` |
| `R_SUPPLIERQUOTATIONTP` | Behavior RAP (MM) | Oferta de proveedor: Submitted, Awarded, SuccssrDocCrted — `ZONCL_MM_SQ_RAPEVENTS_HANDLER` |
| `R_SERVICEENTRYSHEETTP` | Behavior RAP (MM) | Hoja de entrada de servicios: Created, Changed — `ZONCL_MM_SES_RAPEVENTS_HANDLER` |
| `R_PRODUCTTP` | Behavior RAP (MM) | Maestro de productos: Created, Changed — `ZONCL_MM_PRO_RAPEVENTS_HANDLER` |
| `R_MATERIALDOCUMENTTP` | Behavior RAP (MM) | Documento de material: Created, Canceled — `ZONCL_MM_MD_RAPEVENTS_HANDLER` |
| `R_RESERVATIONDOCUMENTHEADERTP` | Behavior RAP (MM) | Reserva: Created, Changed, Deleted — `ZONCL_MM_RES_RAPEVENTS_HANDLER` |
| `R_PHYSICALINVENTORYDOCUMENTTP` | Behavior RAP (MM) | Documento de inventario físico: Created, Changed, Deleted, StockCounted, Posted — `ZONCL_MM_INV_RAPEVENTS_HANDLER` (orq.) |
| `I_CHANGEMASTERTP` | Behavior RAP (PLM) | Maestro de modificaciones: Created, Changed, Deleted — `ZONCL_PLM_CM_REO_HDL` (orq.) |
| `A_CHANGERECORD` | Behavior RAP (PLM) | Registro de modificación: Created, Changed — `ZONCL_PLM_CR_REO_HDL` (orq.) |
| `R_RECIPETP` | Behavior RAP (PLM) | Receta: Created, Changed, Deleted — `ZONCL_PLM_R_REO_HDL` (orq.) |
| `R_PURESUBSTANCENONHISTORICTP` | Behavior RAP (PLM) | Sustancia pura (no histórica): Created, Changed, Deleted — `ZONCL_PLM_PSNH_REO_HDL` (orq.) |
| `A_EQUIPMENT` | Behavior RAP (PM) | Equipo: Created, Changed, montaje o desmontaje en una ubicación técnica o un equipo superior — `ZONCL_PM_EQUI_REO_HDL` (orq.); Created y Changed también en `ZONCL_PM_EQP_RAPEVENTS_HANDLER` (orq.) |
| `R_FUNCTIONALLOCATIONTP` | Behavior RAP (PM) | Ubicación técnica: Created, Changed — `ZONCL_PM_FL_RAPEVENTS_HANDLER` |
| `R_MAINTBILLOFMATERIALTP` | Behavior RAP (PM) | Lista de materiales de mantenimiento: Created, Changed — `ZONCL_PM_MB_RAPEVENTS_HANDLER` y `ZONCL_MM_MB_RAPEVENTS_HANDLER` |
| `R_MEASURINGPOINTTP` | Behavior RAP (PM) | Punto de medida: Created, Changed, Deleted — `ZONCL_PM_MAP_RAPEVENTS_HANDLER` |
| `R_MEASUREMENTDOCUMENTTP` | Behavior RAP (PM) | Documento de medición: Created, Changed — `ZONCL_PM_MD_RAPEVENTS_HANDLER` |
| `R_MAINTENANCENOTIFICATIONTP` | Behavior RAP (PM) | Aviso de mantenimiento: Created, SetToInProcess, Completed — `ZONCL_PM_NOT_RAPEVENTS_HANDLER` |
| `R_MAINTENANCEORDERTP` | Behavior RAP (PM) | Orden de mantenimiento: Approved, Rejected, Closed — `ZONCL_PM_MOR_RAPEVENTS_HANDLER` |
| `R_MAINTORDERCONFIRMATIONTP` | Behavior RAP (PM) | Confirmación de orden de mantenimiento: Created, Canceled — `ZONCL_PM_MC_RAPEVENTS_HANDLER` |
| `R_MAINTENANCEPLANTP` | Behavior RAP (PM) | Plan de mantenimiento: Created, Changed — `ZONCL_PM_MP_RAPEVENTS_HANDLER` |
| `R_MAINTENANCEITEMTP` | Behavior RAP (PM) | Posición de mantenimiento: Created, Changed — `ZONCL_PM_MI_RAPEVENTS_HANDLER` |
| `R_MAINTENANCETASKLISTTP` | Behavior RAP (PM) | Hoja de ruta de mantenimiento: Created, Changed — `ZONCL_PM_TL_RAPEVENTS_HANDLER` |
| `R_PRODUCTIONORDERTP` | Behavior RAP (PP) | Orden de fabricación: Created, Changed — `ZONCL_PP_PRO_RAPEVENTS_HANDLER` |
| `R_PROCESSORDERTP` | Behavior RAP (PP) | Orden de proceso: Created, Changed — `ZONCL_PP_POR_RAPEVENTS_HANDLER` |
| `R_WORKCENTERTP` | Behavior RAP (PP) | Puesto de trabajo: Created, Changed, Deleted — `ZONCL_PP_WOR_RAPEVENTS_HANDLER` |
| `R_KANBANCONTROLCYCLETP` | Behavior RAP (PP) | Ciclo de control kanban: Created, Changed, Deleted — `ZONCL_PP_KCC_RAPEVENTS_HANDLER` |
| `I_MASTERRECIPENONHISTORICHDRTP` | Behavior RAP (PP) | Receta maestra: Created, Changed, Deleted — `ZONCL_PP_MRH_RAPEVENTS_HANDLER` |
| `R_PROJECTTP_2` | Behavior RAP (PS) | Definición de proyecto, elemento PEP e hito: creación, modificación, borrado — `ZONCL_PS_PD_RAPEVENTS_HANDLER` |
| `R_PROJECTNETWORKTP` | Behavior RAP (PS) | Grafo y actividad de grafo: creación, modificación, borrado — `ZONCL_PS_PN_RAPEVENTS_HANDLER` |
| `I_PROJECTDEMANDTP` | Behavior RAP (PS) | Demanda de proyecto: creación, modificación, borrado — `ZONCL_PS_PDE_RAPEVENTS_HANDLER` |
| `I_ENTERPRISEPROJECTTP_2` | Behavior RAP (PS) | Proyecto empresarial y elemento de proyecto: creación, modificación, borrado — `ZONCL_PP_INP_RAPEVENTS_HANDLER` (orq.) |
| `R_INSPECTIONLOTTP` | Behavior RAP (QM) | Lote de inspección: Created, Changed, Canceled — `ZONCL_QM_ILO_RAPEVENTS_HANDLER` |
| `A_INSPECTIONPLAN` | Behavior RAP (QM) | Plan de inspección: Created, Changed, Deleted — `ZONCL_QM_IP_REO_HDL` (orq.) |
| `R_QLTYNOTIFICATIONTP` | Behavior RAP (QM) | Aviso de calidad: Created, Changed — `ZONCL_QM_QN_RAPEVENTS_HANDLER` |
| `R_DEFECTTP` | Behavior RAP (QM) | Defecto: Created, Changed — `ZONCL_QM_DEF_RAPEVENTS_HANDLER` |
| `R_QUALITYTASKTP` | Behavior RAP (QM) | Tarea de calidad: Created, Changed, Completed — `ZONCL_QM_QT_RAPEVENTS_HANDLER` |
| `R_QUALITYINPROCUREMENTTP` | Behavior RAP (QM) | Calidad en aprovisionamiento: Created, Changed — `ZONCL_QM_QP_RAPEVENTS_HANDLER` |
| `A_QUALITYINPROCUREMENT` | Behavior RAP (QM) | Calidad en aprovisionamiento: Created, Changed — `ZONCL_QM_QP_REO_HDL` (orq.) |
| `R_SALESORDERTP` | Behavior RAP (SD) | Pedido de cliente: 23 eventos de cabecera y posición (Created, Changed, Deleted, ItemCreated, ItemChanged, ItemDeleted y cambios de estado) — `ZONCL_SD_SO_REO_HDL` (orq.) |
| `R_SALESQUOTATIONTP` | Behavior RAP (SD) | Oferta de ventas: Created, Changed, Deleted — `ZONCL_SD_SQ_RAPEVENTS_HANDLER` |
| `R_SALESINQUIRYTP` | Behavior RAP (SD) | Petición de oferta de ventas: Created, Changed, Deleted — `ZONCL_SD_SIN_RAPEVENTS_HANDLER` |
| `R_SALESCONTRACTTP` | Behavior RAP (SD) | Contrato de ventas: Created, Changed, Deleted — `ZONCL_SD_SC_RAPEVENTS_HANDLER` |
| `R_SALESSCHEDGAGRMTTP` | Behavior RAP (SD) | Plan de entregas de ventas: Created, Changed, Deleted — `ZONCL_SD_SSA_RAPEVENTS_HANDLER` |
| `R_SALESORDERWITHOUTCHARGETP` | Behavior RAP (SD) | Pedido sin cargo: Created, Changed, Deleted — `ZONCL_SD_SOW_RAPEVENTS_HANDLER` |
| `R_CUSTOMERRETURNTP` | Behavior RAP (SD) | Devolución de cliente: Created, Changed, Deleted — `ZONCL_SD_CR_RAPEVENTS_HANDLER` |
| `R_CREDITMEMOREQUESTTP` | Behavior RAP (SD) | Solicitud de abono: Created, Changed, Deleted — `ZONCL_SD_CMR_RAPEVENTS_HANDLER` |
| `R_DEBITMEMOREQUESTTP` | Behavior RAP (SD) | Solicitud de cargo: Created, Changed, Deleted — `ZONCL_SD_DMR_RAPEVENTS_HANDLER` |
| `R_BILLINGDOCUMENTREQUESTTP` | Behavior RAP (SD) | Solicitud de documento de facturación: Created, Rejected, Deleted — `ZONCL_SD_SBR_RAPEVENTS_HANDLER` |
| `R_CUSTOMERMATERIALTP` | Behavior RAP (SD) | Registro info cliente-material: Created, Changed, Deleted — `ZONCL_SD_CM_RAPEVENTS_HANDLER` |
| `R_SLSPRCGCONDITIONRECORDTP` | Behavior RAP (SD) | Registro de condición de precio de ventas: Created, Changed, Deleted — `ZONCL_SD_PCRS_RAPEVENT_HANDLER` |
| `R_PURGPRCGCONDITIONRECORDTP` | Behavior RAP (MM/SD) | Registro de condición de precio de compras: Created, Changed, Deleted — `ZONCL_SD_PCR_RAPEVENTS_HANDLER` |
| `R_SLSDOCMASSCHGREQUESTTP` | Behavior RAP (SD) | Solicitud de modificación masiva de documentos de ventas: Completed — `ZONCL_SD_SOM_RAPEVENTS_HANDLER` |
| `I_CLFNCHARCFORKEYDATETP` | Behavior RAP (clasificación) | Característica: Created, Changed, Deleted — `ZONCL_CORE_CC_REO_HDL` (orq.) |
| `I_CLFNCLASSFORKEYDATETP` | Behavior RAP (clasificación) | Clase: Created, Changed, Deleted — `ZONCL_CORE_CCL_REO_HDL` (orq.) |
| `C_SITNINSTANCETP` | Behavior RAP (gestión de situaciones) | Instancia de situación: Created, Changed, Completed, Deleted — `ZONCL_CA_SIT_REO_HDL` (orq.) |
| `I_SUPPLYPROTECTIONTP` | Behavior RAP (ATP) | Protección de suministro: Created, Changed — `ZONCL_ATP_SP_RAPEVENTS_HANDLER` (orq.) |

## Manuales de uso relacionados

Los manuales están en inglés.

- Eventos de negocio (BOR y RAP), visión general: [documentación de OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/Business_Events_Overview.md)
- Entidades y el evento RAP de cada una, por módulo: [FI](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/FI_Module.md) · [MM](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/MM_Module.md) · [PM](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/PM_Module.md) · [PP](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/PP_Module.md) · [QM](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/QM_Module.md) · [SD](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/BOR_and_RAP_Events/SD_Module.md)
- Cómo agregar nuevos eventos RAP al Data Modeler: [Help Center de Onibex](https://help.onibex.com/portal/en/kb/articles/how-to-add-new-rap-events-to-the-data-modeler)
- Creación de entidades y customizing principal (el *Object Type* de la entidad): [documentación de OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/01-Entity_Creation_and_Main_Customizing.md)
- Configuración y revisión de logs: [documentación de OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/07-Configuring_and_Reviewing_Logs.md)
- Identificación de vistas CDS compatibles: [documentación de OneConnect](https://github.com/Onibex/oneconnect-docs/blob/main/SAP_Data_Modeler/Data_Modeler_Manuals/08-Identifying_Compatible_CDS_Views.md)
- Mensajes de salida como alternativa cuando un objeto de negocio no tiene un evento RAP adecuado: [Help Center de Onibex](https://help.onibex.com/portal/en/kb/articles/output-types-configuration-alternative-for-bor-and-rap-events)
- [Lista de objetos de este paquete](06-object-list/zonibex-oneconnect-rap-event.md) (incluye el subpaquete `ZONIBEX_ONECONNECT_RAP_EO`)

← Anterior: [ZONIBEX_ONECONNECT](01-zonibex-oneconnect.md) · Siguiente: [ZONIBEX_ONECONNECT_BOR_EVENT](03-zonibex-oneconnect-bor-event.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP, SAP S/4HANA, ABAP y el logo de SAP son marcas comerciales de SAP SE o de una empresa afiliada a SAP en Alemania y otros países. Microsoft y Excel son marcas comerciales del grupo de empresas Microsoft. Onibex es una empresa independiente y no está respaldada ni patrocinada por SAP SE ni por Microsoft Corporation, ni afiliada a ellas.
