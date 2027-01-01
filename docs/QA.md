# Validación de 1.0.1

## Pruebas automatizadas

La suite pasó con Lua 5.4 mediante Lupa. Para repetirla con Lua 5.4 instalado, ejecutá `lua test.lua` desde la raíz del repositorio.

- Se simularon 12, 15 y 16 categorías. Se comprobó el cálculo ponderado, el total vacío, el 99,8 %, el tope de 99,9 % y el 100 %.
- Con 9.999, 10.000 y luego 9.999 penitencias completadas sobre 10.000, se verificaron cero, dos y cero estandartes en visitas sucesivas. La suite también detecta si vuelve el comando de vista previa o su traducción.
- Las 840 selecciones combinan 15 tarjetas, 8 idiomas y 7 tamaños virtuales. Se comprobaron las zonas de clic, el borde al pasar el mouse, el bloqueo con resultados visibles y la selección de la categoría en el panel nativo.

La suite simula DMF y UIWidget. No ejecuta el motor de Darktide ni reproduce las fuentes o la entrada real.

## Verificación pendiente en Darktide

1. Abrí y cerrá el menú dos veces. Comprobá que aparezca una sola pestaña Resumen y compará los totales con los del navegador nativo.
2. Pasá el mouse por varias tarjetas, abrí sus categorías y volvé a Resumen. Revisá textos largos y escalado en distintas resoluciones e idiomas.
3. Volvé a recompensas y verificá que el panel recupere el foco y responda al teclado y al mouse.
4. Con progreso incompleto, verificá que no haya estandartes. Con el 100 % real, comprobá los dos estandartes, el porcentaje dorado y los laureles dorados.

La [captura de 1.0.0](overview-1.0.0.webp) muestra la vista previa al 99,8 %. El resaltado y la navegación por clic se comprobaron en aquella versión candidata.
