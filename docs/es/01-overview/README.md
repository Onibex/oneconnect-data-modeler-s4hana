[English](../../en/01-overview/README.md) · **Español** | [↑ Índice de la documentación](../README.md) | [README del repositorio](../../../README.md)

# Visión general

Qué es el OneConnect Data Modeler, cómo se relacionan los cinco paquetes de este repositorio y qué requieren del sistema SAP.

## Qué es el OneConnect Data Modeler

**OneConnect** es *the Real-Time Data Bridge for SAP S/4HANA*: lleva los datos de SAP a destinos en la nube en tres fases, descritas en el centro de documentación de OneConnect, [`Onibex/oneconnect-docs`](https://github.com/Onibex/oneconnect-docs):

```
Fase 1: Model      →  Fase 2: Activate  →  Fase 3: Connect
Data Modeler          Smart Gateway         Conectores Apache Kafka
```

El **OneConnect Data Modeler** es la Fase 1, *Model*: una herramienta visual, de bajo código, instalada dentro de su sistema SAP. En ella se diseñan los **SAP Data Products**: entidades de negocio como Cliente, Pedido de venta o Entrega, que se arman uniendo tablas de SAP y vistas CDS alrededor de una tabla raíz, con los campos que se envían, alias con nombres de negocio y filtros. Después, el Data Modeler envía los datos y la metadata de esas entidades al **Smart Gateway** de OneConnect (Fase 2), que los convierte en tópicos de [Apache Kafka®](https://kafka.apache.org/) y esquemas Apache Avro para los destinos de la Fase 3.

Este repositorio contiene el código fuente ABAP del OneConnect Data Modeler para **SAP S/4HANA**. Dentro del sistema SAP, el código:

- **Modela entidades.** La transacción `ZONT_ONECM` crea y mantiene las entidades: sus tablas y uniones, las columnas y sus alias, los filtros y variantes, las autorizaciones y el evento que dispara cada una. Al generar una entidad se crean sus estructuras de DDIC.
- **Envía por lotes.** Las entidades se ejecutan en jobs de fondo para las cargas iniciales y las actualizaciones programadas; los volúmenes grandes se pueden dividir en jobs paralelos, uno por tabla.
- **Envía en tiempo real.** Las entidades se envían cuando SAP dispara un evento: eventos de workflow de objetos BOR y de clases, eventos de negocio RAP, Business Transaction Events (BTE) de FI e implementaciones de BAdI en procesos estándar.
- **Arma y envía JSON.** Cada envío es un mensaje JSON con properties, metadata y body, en formato de tabla (un registro plano por tabla), como un documento anidado por objeto de negocio (KDOC) o en ambos. Se envía por HTTP a través de un destino SM59 de tipo G, con conmutación a un destino secundario si el principal falla.
- **Registra y reprocesa.** Los parámetros globales, el log de aplicación SLG1 y una herramienta para reprocesar envíos con error o repetirlos completan el ciclo.

El uso diario de estas funciones está en los [manuales de uso](../03-user-manuals/README.md). Lo que contiene cada paquete, objeto por objeto, está en la [referencia](../04-reference/README.md).

## Los paquetes y cómo se relacionan

El código está dividido en cinco paquetes ABAP, una carpeta cada uno dentro de [`abap/`](../../../abap):

| Paquete | Qué hace | Objetos |
|---|---|---:|
| [`ZONIBEX_ONECONNECT`](../04-reference/01-zonibex-oneconnect.md) | El núcleo del OneConnect Data Modeler: modelado de entidades, motor de envío, envío por lotes y en tiempo real, parámetros, logs y reproceso | 367 |
| [`ZONIBEX_BW`](../04-reference/05-zonibex-bw.md) | Customizing de los extractores BW y del Data Lake, y objetos de diccionario y mensajes que usa el núcleo | 95 |
| [`ZONIBEX_ONECONNECT_BOR_EVENT`](../04-reference/03-zonibex-oneconnect-bor-event.md) | Tipos de objeto BOR y eventos propios para objetos de negocio que el estándar de SAP no publica | 23 |
| [`ZONIBEX_BTE`](../04-reference/04-zonibex-bte.md) | Eventos de FI en tiempo real mediante Business Transaction Events | 1 (un grupo de funciones con 11 módulos de función) |
| [`ZONIBEX_ONECONNECT_RAP_EVENT`](../04-reference/02-zonibex-oneconnect-rap-event.md) | Envío en tiempo real desde los eventos de negocio RAP de SAP S/4HANA; su subpaquete `ZONIBEX_ONECONNECT_RAP_EO` decide, con reglas configurables, qué eventos se envían | 97 (85 + 12 del subpaquete) |

En total, 583 objetos de desarrollo y 34 módulos de función. La [lista de objetos](../04-reference/06-object-list/README.md) los describe paquete por paquete.

```mermaid
flowchart LR
  subgraph SAP["Sistema SAP S/4HANA"]
    BOR["ZONIBEX_ONECONNECT_BOR_EVENT<br/>eventos BOR propios"]
    RAP["ZONIBEX_ONECONNECT_RAP_EVENT<br/>eventos de negocio RAP"]
    BTE["ZONIBEX_BTE<br/>business transaction events de FI"]
    CORE["ZONIBEX_ONECONNECT<br/>núcleo del Data Modeler"]
    BW["ZONIBEX_BW<br/>customizing de extractores BW y Data Lake"]
  end
  SG["Smart Gateway de OneConnect"]
  BOR -->|"enlace de eventos (SWE2)"| CORE
  RAP -->|"motor de envío"| CORE
  BTE -->|"motor de envío"| CORE
  BW -->|"objetos de diccionario y mensajes"| CORE
  CORE -->|"JSON por HTTP (SM59, tipo G)"| SG
```

Cómo dependen los paquetes entre sí:

- **`ZONIBEX_ONECONNECT` es el núcleo** y los paquetes de eventos se apoyan en él. Ahí están las entidades, sus parámetros y el motor de envío (`ZONCL_FETCH_DATA`).
- **`ZONIBEX_ONECONNECT` usa `ZONIBEX_BW`.** El núcleo usa la clase de mensajes `ZON_CL_DL` y algunos objetos de diccionario de `ZONIBEX_BW` (por ejemplo `ZONDE_TIPO` y `ZONDE_PROCESO`). Los dos paquetes se importan uno después del otro y se activan juntos.
- **`ZONIBEX_BTE`** lee las entidades y los parámetros globales del núcleo (`ZONTA_OBJ_OC`, `ZONTA_OC_PARAM`) y llama a su motor de envío.
- **`ZONIBEX_ONECONNECT_RAP_EVENT`** llama al motor de envío del núcleo (`ZONCL_FETCH_DATA`, `ZONCL_FETCH_DATA_V2`) y a su fábrica de eventos RAP (`ZONCL_RAPEVENT_FACTORY`).
- **`ZONIBEX_ONECONNECT_BOR_EVENT`** dispara eventos BOR, que llegan al núcleo por el enlace de tipos de evento (SWE2), cuyo receptor es el módulo de función del núcleo `ZONFM_QUEUE_MANAGER`. Una de sus estructuras usa elementos de datos del núcleo.

Por eso `ZONIBEX_ONECONNECT` se importa primero y `ZONIBEX_BW` justo después. El orden completo está en [Importación de los paquetes con abapGit](../02-installation/01-import-with-abapgit.md).

## Requisitos de SAP

- **Release de SAP.** Esta versión se desarrolló y exportó en SAP S/4HANA 2023: `SAP_BASIS` 758 y `S4CORE` 108, support package 02. Usa funciones de SAP S/4HANA como los eventos de negocio RAP, las vistas CDS y un procedimiento de base de datos gestionado por ABAP (AMDP) sobre SAP HANA.
- **Otros releases.** Para SAP S/4HANA 2021, SAP ECC o releases de SAP más antiguos, hay otras versiones del OneConnect Data Modeler disponibles en Onibex: [contact@onibex.com](mailto:contact@onibex.com).
- **Objetos estándar de SAP.** Los paquetes implementan BAdIs y ampliaciones de procesos estándar y usan objetos estándar de SAP como tipos de objeto BOR, el log de aplicación, rangos de números y procesamiento en fondo. Cada [página de paquete](../04-reference/README.md) lista los objetos estándar que usa.
- **abapGit.** Los paquetes se instalan con abapGit, el report `ZABAPGIT_STANDALONE` o la versión de desarrollo. Se exportaron con abapGit 1.121.0, en su formato nativo.
- **Idioma.** El idioma original de los objetos es el inglés. Inicie sesión en inglés para importarlos.
- **Autorizaciones y transporte.** Necesita autorización para crear objetos de desarrollo y una orden de transporte de workbench.
- **Conexión con OneConnect.** Los datos se envían al Smart Gateway por un destino SM59 de tipo G. Su configuración es parte de los [pasos posteriores a la importación](../02-installation/02-post-installation.md).

← Anterior: [Índice de la documentación](../README.md) · Siguiente: [Instalación](../02-installation/README.md) →

---

Copyright (c) 2026 Onibex, LLC. All rights reserved.

Apache Kafka, Apache Avro y el logo de Kafka son marcas comerciales de la Apache Software Foundation. SAP, SAP S/4HANA, SAP HANA, SAP ECC, ABAP y el logo de SAP son marcas comerciales de SAP SE o de una empresa afiliada a SAP en Alemania y otros países. Onibex es una empresa independiente y no está respaldada ni patrocinada por la Apache Software Foundation ni por SAP SE, ni afiliada a ellas.
