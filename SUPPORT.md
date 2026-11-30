# Getting help · Cómo obtener ayuda

**English** · [Español](#cómo-obtener-ayuda-español)

Where to go depends on what you need. Picking the right one saves you a round trip.

| You want to… | Go to |
|---|---|
| **Understand how the code is organized** | The [documentation](docs/en/README.md), starting with the [overview](docs/en/01-overview/README.md) |
| **Install the packages** | [Importing the packages with abapGit](docs/en/02-installation/01-import-with-abapgit.md) and the [steps after the import](docs/en/02-installation/02-post-installation.md) |
| **Use the Data Modeler day to day** | The [user manuals](docs/en/03-user-manuals/README.md) in `Onibex/oneconnect-docs` and the [Onibex Help Center](https://help.onibex.com/portal/en/kb) |
| **Report a bug** | A [Bug issue](https://github.com/Onibex/oneconnect-data-modeler-s4hana/issues/new?template=bug.yml) |
| **Report something wrong in the documentation** | A [Documentation issue](https://github.com/Onibex/oneconnect-data-modeler-s4hana/issues/new?template=documentation.yml). This counts as a bug, and we treat it as one |
| **Report a vulnerability** | **Not** a public issue. See [SECURITY.md](SECURITY.md) |
| **Use it in production, or ask about licensing** | [contact@onibex.com](mailto:contact@onibex.com) |
| **Contact Onibex support** | [support@onibex.com](mailto:support@onibex.com) |

## Before opening an issue

Two things make a report actionable:

- **What you expected, and what happened instead.** A description of the broken behavior is worth more than the fix you had in mind.
- **Enough to reproduce it.** The SAP release (`SAP_BASIS`, `S4CORE`), the transaction or program, the entity and its trigger, and the messages of the application log (SLG1, object `ZONI_OC`) or the short dump (ST22). **Remove customer names, system names, users and business data** before you paste anything.

## What this repository is not

The OneConnect Data Modeler is **source-available, not open source**. See [`LICENSE`](LICENSE). There is no community support commitment: issues are read by the maintainers and answered as capacity allows. Production use requires a [commercial license](COMMERCIAL-LICENSE.md), and that comes with a support channel that does not depend on this tracker.

---

## Cómo obtener ayuda (español)

Adónde ir depende de lo que necesite. Elegir bien le ahorra una vuelta.

| Usted quiere… | Vaya a |
|---|---|
| **Entender cómo está organizado el código** | La [documentación](docs/es/README.md), empezando por la [visión general](docs/es/01-overview/README.md) |
| **Instalar los paquetes** | [Importación de los paquetes con abapGit](docs/es/02-installation/01-import-with-abapgit.md) y los [pasos posteriores a la importación](docs/es/02-installation/02-post-installation.md) |
| **Usar el Data Modeler en el día a día** | Los [manuales de uso](docs/es/03-user-manuals/README.md) de `Onibex/oneconnect-docs` y el [Help Center de Onibex](https://help.onibex.com/portal/es/kb) |
| **Informar un error** | Un [issue de tipo Bug](https://github.com/Onibex/oneconnect-data-modeler-s4hana/issues/new?template=bug.yml) |
| **Informar algo incorrecto en la documentación** | Un [issue de tipo Documentation](https://github.com/Onibex/oneconnect-data-modeler-s4hana/issues/new?template=documentation.yml). Cuenta como un error y lo tratamos como tal |
| **Reportar una vulnerabilidad** | **No** en un issue público. Vea [SECURITY.md](SECURITY.md) |
| **Usarlo en producción o consultar por la licencia** | [contact@onibex.com](mailto:contact@onibex.com) |
| **Contactar al soporte de Onibex** | [support@onibex.com](mailto:support@onibex.com) |

### Antes de abrir un issue

Dos cosas hacen que un reporte se pueda resolver:

- **Qué esperaba y qué pasó en cambio.** La descripción del comportamiento con error vale más que la corrección que usted tenía en mente.
- **Lo necesario para reproducirlo.** El release de SAP (`SAP_BASIS`, `S4CORE`), la transacción o el programa, la entidad y su disparador, y los mensajes del log de aplicación (SLG1, objeto `ZONI_OC`) o el dump (ST22). **Quite los nombres de clientes y de sistemas, los usuarios y los datos de negocio** antes de pegar nada.

### Qué no es este repositorio

El OneConnect Data Modeler es **source-available, no open source**. Vea [`LICENSE`](LICENSE). No hay un compromiso de soporte a la comunidad: los mantenedores leen los issues y los responden según su disponibilidad. El uso en producción requiere una [licencia comercial](COMMERCIAL-LICENSE.md), que incluye un canal de soporte que no depende de este tracker.
