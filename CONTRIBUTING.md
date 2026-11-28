# Cómo contribuir

Gracias por querer mejorar la Guía de Recuperación de Cuenta Ubisoft.

La guía ya está publicada y hay personas usándola. Por eso **ningún cambio se aplica automáticamente**: todo pasa por revisión del autor antes de llegar a `main` o a la versión oficial.

## Antes de empezar

- Lee la [guía publicada](https://guia-recuperacion-ubisoft.vercel.app) y comprueba si el problema ya está corregido.
- Revisa los [issues abiertos](https://github.com/FranDev24/guia-recuperacion-de-cuentas/issues) para no duplicar reportes.
- Para preguntas generales, usa [Discussions](https://github.com/FranDev24/guia-recuperacion-de-cuentas/discussions).

## Reportar un error o sugerir una mejora

Abre un issue usando una de las plantillas:

- **Reportar un error**: pasos para reproducirlo, comportamiento esperado y observado.
- **Sugerir una mejora**: problema, solución propuesta y alcance.

No incluyas correos reales, contraseñas, tokens, claves API ni datos personales. El repositorio es público.

## Proponer un cambio de código

1. Haz *fork* del repositorio.
2. Crea una rama desde `main` con un nombre claro, por ejemplo `mejora-checklist`.
3. Haz el cambio **en un solo tema** y mantén el español neutro del proyecto.
4. Prueba en local antes de proponerlo. El proyecto es estático: sirve la carpeta con un servidor local y abre `index.html`.
5. Abre un *pull request* hacia `main` explicando:
   - qué cambiaste,
   - por qué,
   - cómo lo probaste,
   - si afecta a la versión publicada.
6. Espera la revisión. El autor puede pedir ajustes o decidir no integrarlo.

## Reglas

- No hagas *push* directo a `main`: la rama está protegida y requiere pull request.
- Un cambio por pull request; si son varios, separa los pull requests.
- No subas secretos ni IDs de analítica reales.
- No cambies la configuración de Supabase, Vercel ni variables de entorno desde un PR.
- No despliegues desde un pull request: el autor decide cuándo publicar.
- Respeta el diseño claro/oscuro, la accesibilidad y el comportamiento responsive.

## Checklist antes de abrir el PR

- [ ] Probé el cambio en local.
- [ ] No rompí el modo claro ni el modo oscuro.
- [ ] No dejé errores en la consola del navegador.
- [ ] No incluí datos personales ni secretos.
- [ ] El cambio es de un solo tema.
- [ ] Explicué cómo probarlo.

Si no estás seguro, abre primero un issue o una discusión. Es mejor preguntar que adivinar.
