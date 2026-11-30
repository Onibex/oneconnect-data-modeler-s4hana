# Security policy · Política de seguridad

**English** · [Español](#política-de-seguridad-español)

The OneConnect Data Modeler runs inside SAP systems and sends their data to external destinations. We take vulnerability reports seriously and appreciate responsible disclosure.

## Reporting a vulnerability

**Do not open a public issue for security problems.**

Use GitHub's private vulnerability reporting: go to the repository's **Security** tab → **Report a vulnerability**. Reports go directly and privately to the maintainers.

Please include: the affected package and object (for example `ZONIBEX_ONECONNECT`, class `ZONCL_FETCH_DATA`), the SAP release (`SAP_BASIS` and `S4CORE`), the steps to reproduce it and the impact you believe it has. Do not include data from a productive system.

## Scope

- `abap/**`: the ABAP source code of the five packages.
- `docs/**`: a documentation error is a normal issue, not a security report, unless following the documentation would itself expose a system.

Out of scope: vulnerabilities in SAP standard software (report those to SAP), and problems caused by a system configuration that the documentation advises against.

## Supported versions

Security fixes land on `main` and ship in the next release. Every published version is supported.

| Version | Supported |
|---|---|
| 1.0.0 and later | Yes |

## Response

We aim to acknowledge reports within 5 business days. If private reporting is unavailable, write to support@onibex.com with the subject "Security".

---

## Política de seguridad (español)

El OneConnect Data Modeler se ejecuta dentro de sistemas SAP y envía sus datos a destinos externos. Tomamos en serio los reportes de vulnerabilidades y agradecemos que se informen de forma responsable.

### Cómo reportar una vulnerabilidad

**No abra un issue público para un problema de seguridad.**

Use el reporte privado de vulnerabilidades de GitHub: en la pestaña **Security** del repositorio → **Report a vulnerability**. El reporte llega directa y privadamente a los responsables del repositorio.

Incluya: el paquete y el objeto afectados (por ejemplo `ZONIBEX_ONECONNECT`, clase `ZONCL_FETCH_DATA`), el release de SAP (`SAP_BASIS` y `S4CORE`), los pasos para reproducirlo y el impacto que cree que tiene. No incluya datos de un sistema productivo.

### Alcance

- `abap/**`: el código fuente ABAP de los cinco paquetes.
- `docs/**`: un error de documentación es un issue normal, no un reporte de seguridad, salvo que seguir la documentación exponga un sistema.

Fuera del alcance: vulnerabilidades del software estándar de SAP (repórtelas a SAP) y problemas causados por una configuración del sistema que la documentación desaconseja.

### Versiones con soporte

Las correcciones de seguridad se integran en `main` y salen en la siguiente versión. Todas las versiones publicadas tienen soporte.

| Versión | Con soporte |
|---|---|
| 1.0.0 y posteriores | Sí |

### Respuesta

Procuramos acusar recibo de los reportes en un plazo de 5 días hábiles. Si el reporte privado no está disponible, escriba a support@onibex.com con el asunto "Security".
