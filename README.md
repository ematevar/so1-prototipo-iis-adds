# Portal Académico Siempre Disponible (SI-682 Sistemas Operativos I · Unidad III)

Implementación y validación empírica de alta disponibilidad en Windows Server 2022 sobre virtualización anidada Hyper-V (`Standard_D4s_v3` en Azure), integrando clúster NLB en IIS, controladores de dominio redundantes (`DC01`, `DC02`), DNS integrado, DHCP Failover (`DHCP-HA` 50/50) y replicación DFS-R (`PortalWeb`).

- **Sitio web (GitHub Pages):** https://ematevar.github.io/so1-prototipo-iis-adds/ (dominio personalizado: http://so1.ematevar.com/)
- **Integrantes:** Emanuel Atencio Vargas, Julio Samuel Cortez Mamani, Camilo Llampazo Chiroque, Ariana Neciosup Vargas
- **Docente:** Mtro. Renzo Alberto Taco Coayla

## Estructura del Repositorio

- `investigacion/`: Informe final (`informe.pdf`), matriz de revisión (`matriz_revision.csv`) y catálogo de fuentes.
- `diseno/`: Diagramas PlantUML, figuras de arquitectura/red/seguridad/despliegue, requerimientos y artículo IMRD.
- `implementacion/`: Código ASP.NET (`Default.aspx`, `estado.aspx`), scripts, configuraciones y evidencias medidas (`metricas_completas.csv`, `resultados_completos.txt`, capturas).
- `manuales/`: Manual de usuario (`usuario/manual_usuario.pdf`) y manual técnico de despliegue (`tecnico/manual_despliegue.pdf`).
- `presentacion/`: Diapositivas de sustentación (`Presentacion_Unidad_III.pptx`).
- `docs/`: Sitio web publicado en GitHub Pages junto con los 91 archivos PDF descargables.

## Resultados Medidos (287 muestras)

- **Disponibilidad global:** 87,80 % (92,31 % excluyendo la prueba destructiva P5 con ambos nodos web apagados).
- **Latencia HTTP promedio:** 107,2 ms (mediana 98,0 ms, percentil 95 de 143,9 ms).
- **Failover validado:** Conmutación automática de `WEB02` a `WEB01` (~7 s) y failover DNS/LDAP hacia `DC02` con 0 s de corte HTTP.
