# Plantillas de correo de Supabase Auth

Archivos listos para pegar en **Supabase Dashboard → Authentication → Email Templates**:

- `email-template-magic-link.html` → plantilla **Magic Link**.
- `email-template-confirmation.html` → plantilla **Confirm signup**.

Ambas conservan las variables de Supabase `{{ .ConfirmationURL }}` y `{{ .SiteURL }}`, usan tablas y CSS inline, e incluyen modo claro/oscuro.

## Estado actual del proyecto

- `mailer_autoconfirm = true`: el registro con contraseña **no envía correo de confirmación**. Por eso la plantilla de confirmación queda lista, pero hoy no se usa.
- El flujo de magic link (`signInWithOtp`) **sí usa** la plantilla **Magic Link**.

## Aplicación manual (recomendada)

1. Abre `https://supabase.com/dashboard/project/rkcvbgjsmdbbmhskrgdq/auth/templates`.
2. En **Magic Link**, pega el contenido de `email-template-magic-link.html`.
   - Asunto sugerido: `Tu enlace de acceso a la guía`.
3. En **Confirm signup**, pega el contenido de `email-template-confirmation.html`.
   - Asunto sugerido: `Confirma tu correo para continuar`.
4. Guarda y haz una prueba real enviando un magic link a tu correo.

## Aplicación por API (opcional)

Requiere un token de acceso de Supabase con permisos de Management API. **No guardes el token en el repositorio.**

```bash
export SUPABASE_ACCESS_TOKEN="tu-token-aqui"
export PROJECT_REF="rkcvbgjsmdbbmhskrgdq"

MAGIC_HTML="$(cat supabase/email-template-magic-link.html)"
CONFIRM_HTML="$(cat supabase/email-template-confirmation.html)"

curl -X PATCH "https://api.supabase.com/v1/projects/$PROJECT_REF/config/auth" \
  -H "Authorization: Bearer $SUPABASE_ACCESS_TOKEN" \
  -H "Content-Type: application/json" \
  -d "$(jq -n \
        --arg magic "$MAGIC_HTML" \
        --arg confirm "$CONFIRM_HTML" \
        '{mailer_subjects_magic_link:"Tu enlace de acceso a la guía",
          mailer_templates_magic_link_content:$magic,
          mailer_subjects_confirmation:"Confirma tu correo para continuar",
          mailer_templates_confirmation_content:$confirm}')"
```

## Limitación conocida

Algunos proveedores de correo escanean los enlaces automáticamente (por ejemplo, Safe Links) y pueden consumir el enlace de un solo uso antes de que lo abra la persona. Si ocurre, Supabase devuelve `Token has expired or is invalid`. Documentación oficial: https://supabase.com/docs/guides/auth/auth-email-templates#email-prefetching
