# Publicación y entrega

Portal: https://ematevar.github.io/so1-prototipo-iis-adds/
Repositorio: https://github.com/ematevar/so1-prototipo-iis-adds

## Mantener la publicación actual

1. Sube a la raíz del repositorio el contenido de esta carpeta, incluidos los archivos ocultos `.gitignore`, `.gitattributes` y `.github/`.
2. Conserva **Settings → Pages → Deploy from a branch → main → /docs**. Deja Custom domain vacío. El sitio estático funciona sin ejecutar los workflows del paquete.
3. Reemplaza `docs/downloads/informe.pdf` al actualizar el documento. Tras el despliegue, descarga el archivo desde el portal para revisar que sea la nueva versión.
4. Las pruebas CI requieren subir `.github/workflows/checks.yml`. Comprueba su resultado en Actions antes de presentarlo como aprobado; la ejecución local no demuestra que CI haya terminado.
5. El workflow `pages.yml` permite cambiar a despliegue con GitHub Actions si se desea. Selecciona una sola modalidad para publicar.
6. Para entregar, adjunta el PDF y el vínculo al portal. Si el docente exige Drive/OneDrive, crea y comprueba ese enlace por separado: todavía no se ha proporcionado.

## Alcance de la evidencia

GitHub Pages aloja documentación, el importador CSV y archivos exportados. La PoC Python se ejecuta con `python demo/server.py` en el equipo local. IIS/ARR y AD DS/DNS necesitan las VMs Windows de la universidad y su propia evidencia.

No publiques `lab.local.json`, credenciales, inventarios institucionales sin anonimizar, instaladores, VDI o los PDFs de terceros de FUENTES. Revisa la identidad de los autores antes de publicar el informe. La licencia de redistribución sigue pendiente de decisión del equipo.
