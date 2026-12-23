# lab-agile-planning

This repository is a sandbox environment created to practice Agile project management workflows as part of an IBM Scrum course.

It contains no application code. The primary focus of this lab was to explore and configure Kanban boards, manage product backlogs, and simulate sprint planning using GitHub Projects and issue templates.

**Purpose:** Hands-on practice with Agile planning tools and methodologies.
**Course:** IBM Agile / Scrum Certification track.
**Contents:** GitHub Issue templates and configuration files.

<!-- instalador -->

<!-- demo -->
## Así se ve

La plantilla de **historia de usuario** que aparece al crear un *issue* nuevo en GitHub (`New issue → User Story`):

<img src="docs/media/01-plantilla-historia-de-usuario.png" alt="Plantilla de historia de usuario" width="560">

Se llena con rol, necesidad y beneficio, los detalles y los criterios de aceptación en formato Gherkin (Dado / Cuando / Entonces).
<!-- /demo -->

## Instalación en una PC nueva (sin Claude ni nada previo)

1. Descarga el repositorio (`Code` → `Download ZIP`, descomprime) o clónalo con `git clone`.
2. Haz doble clic en **`Instalar.bat`**.
3. Espera a que termine: prepara el entorno (Python/Node y librerías si hacen falta) y deja el proyecto listo para usarse.

Si algo falla, el instalador copia solo un **diagnóstico** al portapapeles (versión, sistema y registro de la instalación, sin datos personales). Pégalo en el chat para que te ayuden. El registro completo queda en `instalacion.log`.

Requisitos: Windows 10/11 con internet. Todo lo demás lo instala el propio `Instalar.bat` (usa `winget`).

<!-- readme-completo -->

## Requisitos

- Windows 10 u 11 con conexión a internet (para la primera instalación).

## Uso

Es documentación: abre `README.md` y la carpeta `.github`.

## Cómo funciona (diagrama)

```mermaid
flowchart LR
  A[Backlog] --> B[Sprint planning] --> C[Sprint] --> D[Revision] --> A
```

## Estructura del repositorio

```text
├── .github/
│   └── ISSUE_TEMPLATE/
├── .gitignore
├── Instalar.bat
├── LICENSE
└── README.md
```

## Pruebas

No aplica (documentación).

## Solución de problemas

- Si `Instalar.bat` falla, pega en el chat el diagnóstico que quedó en el portapapeles (o abre `instalacion.log`).
- Vuelve a ejecutar `Instalar.bat`: es seguro repetirlo, no duplica nada.

## Diagnóstico

El instalador guarda un registro en `instalacion.log` (versión de Windows, pasos y errores) y, si algo falla, lo copia al portapapeles listo para pegar. No incluye contraseñas ni datos personales.

## Licencia

MIT, ver [`LICENSE`](LICENSE).
