[English](../../../en/04-reference/06-object-list/zonibex-bte.md) · **Español** | [↑ Lista de objetos](README.md) | [Índice de la documentación](../../README.md) | [README del repositorio](../../../../README.md)

# Lista de objetos: `ZONIBEX_BTE`

Los objetos de desarrollo del paquete, agrupados por tipo. *Descripción en SAP* es el texto breve que tiene el sistema, con el nombre del producto escrito OneConnect; *Para qué sirve* explica la función del objeto.

| Tipo de objeto | Cantidad |
|---|---:|
| [Grupos de funciones](#fugr) | 1 |

<a id="fugr"></a>

## Grupos de funciones

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONFG_OC_BTE` | BTE function group | 11 módulos de función | Grupo de funciones con los módulos BTE (producto ZOCBTE de FIBF) que envían a OneConnect en tiempo real documentos FI y datos maestros. |
| &nbsp;&nbsp;&#8627; `ZONFM_BTE_PROCESS` | BTE process | módulo de función | Envía los datos de la entidad del cliente, proveedor o tipo de cambio recibido de una BTE al grabar la transacción. |
| &nbsp;&nbsp;&#8627; `ZONFM_BTE_PROCESS_ACCTDOC` | BTE process | módulo de función | Envía los datos de la entidad de cada documento FI contabilizado al grabar la contabilización. |
| &nbsp;&nbsp;&#8627; `ZONFM_BTE_PROCESS_GL` | BTE process | módulo de función | Envía los datos de la entidad de una cuenta de mayor, por cuenta y sociedad, al grabar la cuenta. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00001030` | OneConnect: send FI documents when they are posted (BTE 00001030) | módulo de función | Módulo de la BTE 00001030: envía a OneConnect los documentos FI al contabilizarlos. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00001050` | OneConnect: send FI documents of the accounting interface (BTE 00001050) | módulo de función | Módulo de la BTE 00001050: envía los documentos FI contabilizados por la interfaz contable, con la entidad del evento 00001030. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00001320` | OneConnect: send customer master data (BTE 00001320) | módulo de función | Módulo de la BTE 00001320: envía a OneConnect los datos maestros de clientes al grabarlos. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00001421` | OneConnect: send vendor master data (BTE 00001421) | módulo de función | Módulo de la BTE 00001421: envía a OneConnect los datos maestros de proveedores al grabarlos. |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_00002310` | OneConnect: send G/L account master data (BTE 00002310) | módulo de función | Módulo de la BTE 00002310: envía a OneConnect los datos maestros de cuentas de mayor al grabar una cuenta (FS01, FS02). |
| &nbsp;&nbsp;&#8627; `ZONFM_PROCESS_RBUS1093` | OneConnect: send exchange rates (BTE RBUS1093) | módulo de función | Módulo de la BTE RBUS1093: envía a OneConnect los tipos de cambio (TCURR) al crearlos, modificarlos o borrarlos. |

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP y el logo de SAP son marcas comerciales de SAP SE o de una empresa afiliada a SAP en Alemania y otros países. Onibex es una empresa independiente y no está respaldada ni patrocinada por SAP SE, ni afiliada a ella.
