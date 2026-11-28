# Aplicar la apertura de comunidad (solo tras aprobación)

Este documento deja todo preparado para abrir el repositorio a la comunidad **sin que ningún cambio se publique sin tu aceptación**.

**No ejecutaré nada de lo que aparece aquí hasta que lo apruebes explícitamente.**

## Estado verificado antes de preparar esto

Consultado con GitHub CLI autenticado como `FranDev24`:

| Ajuste | Estado real |
|---|---|
| Issues | Activados (`has_issues: true`) |
| Discussions | Desactivados (`has_discussions: false`) |
| Wiki | Activada (`has_wiki: true`) |
| Rama por defecto | `main` |
| Visibilidad | Público |
| Forks | Permitidos |
| Protección de `main` | **No activa** (`GET .../branches/main/protection` devolvió 404) |
| GitHub CLI | `gh` 2.103.3, autenticado con scopes `repo`, `gist`, `read:org` |

## Archivos preparados localmente

- `.github/ISSUE_TEMPLATE/bug_report.md` — plantilla de errores.
- `.github/ISSUE_TEMPLATE/feature_request.md` — plantilla de mejoras.
- `.github/ISSUE_TEMPLATE/config.yml` — enlaces de contacto; deshabilita issues en blanco.
- `.github/CODEOWNERS` — `@FranDev24` como dueño del código.
- `.github/branch-protection.json` — configuración propuesta de protección de `main`.
- `CONTRIBUTING.md` — reglas para la comunidad.
- `README.md` — nuevo apartado “Contribuir”.
- `COMUNIDAD-APLICAR.md` — este documento.

## Qué hace la protección propuesta

- Obliga a que los cambios lleguen por **pull request** a `main`.
- Pide **1 aprobación** en los PR de colaboradores; como tú eres el único con acceso de escritura, eso significa que tú decides.
- Impide borrar `main`, hacer *force push* y mergear con conversaciones sin resolver.
- `enforce_admins: false`: tú, como administrador, conservas la capacidad de saltarte la protección si lo necesitas. Los colaboradores no.
- `require_code_owner_reviews: false`: evita que tus propios PR queden bloqueados por ser el único *code owner*.
- No añade checks de CI porque el proyecto no tiene `package.json` ni build step.

## Orden recomendado tras tu aprobación

### 1. Publicar los archivos en el repo

```powershell
git add .github CONTRIBUTING.md README.md COMUNIDAD-APLICAR.md
git commit -m "Add community contribution workflow"
git push origin main
```

### 2. Activar Discussions

Issues ya están activos; solo falta Discussions, que es donde apunta la plantilla de contacto.

```powershell
gh repo edit FranDev24/guia-recuperacion-de-cuentas --enable-issues --enable-discussions
```

### 3. Aplicar la protección de `main`

```powershell
gh api -X PUT repos/FranDev24/guia-recuperacion-de-cuentas/branches/main/protection --input .github/branch-protection.json
```

### 4. Verificar

```powershell
gh api repos/FranDev24/guia-recuperacion-de-cuentas --jq '{has_issues,has_discussions,default_branch,private}'
gh api repos/FranDev24/guia-recuperacion-de-cuentas/branches/main/protection --jq '{required_pull_request_reviews,allow_force_pushes,allow_deletions,required_conversation_resolution,enforce_admins}'
```

Resultado esperado: `has_issues: true`, `has_discussions: true`, `required_pull_request_reviews` con `required_approving_review_count: 1`, `allow_force_pushes: false`, `allow_deletions: false`, `required_conversation_resolution: true`.

## Reversión (si decides volver atrás)

```powershell
gh api -X DELETE repos/FranDev24/guia-recuperacion-de-cuentas/branches/main/protection
gh repo edit FranDev24/guia-recuperacion-de-cuentas --enable-discussions=false
```

Los archivos locales seguirían en el repo; para quitarlos habría que hacer otro commit.

## Importante

- Estos comandos **no despliegan** la app: solo cambian ajustes de GitHub.
- La versión oficial en `https://guia-recuperacion-ubisoft.vercel.app` sigue igual hasta que tú hagas merge de un PR (o hasta que Vercel detecte un push a `main`, si está conectado así).
- No se crean API keys, créditos ni credenciales nuevas.
- No se toca Supabase, Vercel ni el PC Dell.
