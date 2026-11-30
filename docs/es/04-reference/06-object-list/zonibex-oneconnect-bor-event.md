[English](../../../en/04-reference/06-object-list/zonibex-oneconnect-bor-event.md) · **Español** | [↑ Lista de objetos](README.md) | [Índice de la documentación](../../README.md) | [README del repositorio](../../../../README.md)

# Lista de objetos: `ZONIBEX_ONECONNECT_BOR_EVENT`

Los objetos de desarrollo del paquete, agrupados por tipo. *Descripción en SAP* es el texto breve que tiene el sistema, con el nombre del producto escrito OneConnect; *Para qué sirve* explica la función del objeto.

| Tipo de objeto | Cantidad |
|---|---:|
| [Programas](#prog) | 7 |
| [Clases](#clas) | 2 |
| [Grupos de funciones](#fugr) | 1 |
| [Tipos de objeto BOR](#sobj) | 6 |
| [Implementaciones de ampliación](#enho) | 2 |
| [Implementaciones de BAdI clásicas](#sxci) | 1 |
| [Proyectos de ampliación](#cmod) | 1 |

<a id="prog"></a>

## Programas

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZBUS0015` |  | Subroutine pool | Programa de implementación del tipo de objeto BOR ZBUS0015 (centro de beneficio). |
| `ZBUS1011` |  | Subroutine pool | Programa de implementación del tipo de objeto BOR ZBUS1011 (banco). |
| `ZBUS1031_2` |  | Subroutine pool | Programa de implementación del tipo de objeto BOR ZBUS1031_2 (clase de actividad). |
| `ZBUSBOM` |  | Subroutine pool | Programa de implementación del tipo de objeto BOR ZBUSBOM (lista de materiales). |
| `ZBUSMAITEM` |  | Subroutine pool | Programa de implementación del tipo de objeto BOR ZBUSMAITEM (posición de mantenimiento). |
| `ZBUSMEADOC` |  | Subroutine pool | Programa de implementación del tipo de objeto BOR ZBUSMEADOC (documento de medición). |
| `ZXAISU05` |  | Include | Include de user exit del maestro de activos fijos que dispara el evento BOR BUS1022 CREATED del activo. |

<a id="clas"></a>

## Clases

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZCL_IM_ONIMPROJDEF_UPDATE` | Imp. class for BAdI imp. ZONIMPROJDEF_UPDATE |  | Dispara el evento BOR BUS2001 CREATED o CHANGED al grabar una definición de proyecto, para que llegue a OneConnect. |
| `ZONCL_CENTRAL_BOR_EVENT` | Central Point for BOR Event |  | Dispara los eventos BOR CREATED y CHANGED de activos fijos (BUS1022), documentos de medición (ZBUSMEADOC) y definiciones de proyecto (BUS2001). |

<a id="fugr"></a>

## Grupos de funciones

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONFG_SWE` | Event Manager | 1 módulo de función | Grupo de funciones del módulo de tipo de objeto para eventos de documentos de modificación. |
| &nbsp;&nbsp;&#8627; `ZONFM_SWE_CD_OBJTYPE_FB` | Object type interface for change document events (no processing) | módulo de función | Interfaz de módulo de tipo de objeto (SWEC) para eventos de documentos de modificación; no cambia el tipo de objeto. |

<a id="sobj"></a>

## Tipos de objeto BOR

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZBUS0015` | Profit center | eventos: CHANGED, CREATED | Tipo de objeto BOR de centro de beneficio (subtipo de BUS0015) con eventos CREATED y CHANGED, para enviar centros de beneficio a OneConnect. |
| `ZBUS1011` | Bank | eventos: CHANGED, CREATED | Tipo de objeto BOR de banco (subtipo de BUS1011) con eventos CREATED y CHANGED; el banco se envía sin el país en su clave. |
| `ZBUS1031_2` | Activity Type | eventos: CHANGED, CREATED | Tipo de objeto BOR de clase de actividad, independiente de BUS1031, con eventos CREATED y CHANGED, para enviar clases de actividad a OneConnect. |
| `ZBUSBOM` | Material BOM | eventos: CHANGED, CREATED, DELETED | Tipo de objeto BOR de lista de materiales con eventos CREATED, CHANGED y DELETED. |
| `ZBUSMAITEM` | Maintenance Item | eventos: CHANGED, CREATED | Tipo de objeto BOR de posición de mantenimiento con eventos CREATED y CHANGED. |
| `ZBUSMEADOC` | Measurement Document | eventos: CHANGED, CREATED | Tipo de objeto BOR de documento de medición con eventos CREATED y CHANGED, que se disparan al grabar documentos de medición. |

<a id="enho"></a>

## Implementaciones de ampliación

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONEI_ASSET_BOR` | BOR EVENT | HOOK_IMPL | Ampliación de la actualización de activos fijos de SAP (RA_ASSET_MODIFIKATION) que dispara el evento BOR BUS1022 CREATED o CHANGED por cada activo. |
| `ZONIE_BOR_IK11_12` | BOR Event IK | HOOK_IMPL | Ampliación de la actualización de documentos de medición de SAP (TABLE_IMRG_UPDATE) que dispara ZBUSMEADOC CREATED o CHANGED por cada documento. |

<a id="sxci"></a>

## Implementaciones de BAdI clásicas

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZONIMPROJDEF_UPDATE` | PROJECTDEF_UPDATE | BAdI PROJECTDEF_UPDATE | Implementación de la BAdI de SAP PROJECTDEF_UPDATE que dispara eventos de definición de proyecto (BUS2001) para OneConnect. |

<a id="cmod"></a>

## Proyectos de ampliación

| Objeto | Descripción en SAP | Detalles | Para qué sirve |
|---|---|---|---|
| `ZON_BORE` |  | ampliaciones: AIST0002 | Proyecto de ampliación que activa el user exit de SAP del maestro de activos fijos (AIST0002). |

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

SAP y el logo de SAP son marcas comerciales de SAP SE o de una empresa afiliada a SAP en Alemania y otros países. Onibex es una empresa independiente y no está respaldada ni patrocinada por SAP SE, ni afiliada a ella.
