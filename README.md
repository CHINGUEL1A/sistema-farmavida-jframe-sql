# FarmaVida · Farmacia y bienestar

Página de presentación comercial para una farmacia llamada FarmaVida. Incluye portada, categorías, productos de muestra, información del negocio y contacto.

## GitHub Pages

1. Sube todo el contenido de este ZIP al repositorio, incluida la carpeta `.github`.
2. En **Settings → Pages**, selecciona **GitHub Actions**.
3. Haz commit a la rama `main`. La acción compila el proyecto Astro y publica el sitio.

El ZIP también incluye `index.html`, `styles.css`, `script.js` y `favicon.svg` en la raíz para abrir una vista estática directa.

## Antes de publicar

- En `src/pages/index.astro` y `index.html`, reemplaza el teléfono, WhatsApp o dirección en la sección de contacto.
- Los productos y precios visibles son datos de muestra tomados del SQL inicial del proyecto; confirma los precios y la disponibilidad antes de usarlos como información comercial.
- Actualiza el nombre, logo e información de contacto si tu farmacia usa otros datos.

Para editar el proyecto Astro localmente, se requiere Node.js 22.23.4 o superior:

```sh
npm install
npm run dev
```
