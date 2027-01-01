# Validación de 1.0.1

## Pruebas automatizadas

La suite pasó con Lua 5.4 mediante Lupa. Para repetirla con Lua 5.4 instalado, ejecutá `lua test.lua` desde la raíz del repositorio.

- Se simularon 12, 15 y 16 categorías. Se comprobó el cálculo ponderado, el total vacío, el 99,8 %, el tope de 99,9 % y el 100 %.
- En tres visitas sucesivas se comprobó que el porcentaje se actualizara de 99,9 % a 100 % y luego volviera a 99,9 % al cambiar los datos simulados.
- Las 840 selecciones combinan 15 tarjetas, 8 idiomas y 7 tamaños virtuales. Se comprobaron las zonas de clic, el borde al pasar el mouse, el bloqueo con resultados visibles y la selección de la categoría en el panel nativo.

La suite simula DMF y UIWidget. No ejecuta el motor de Darktide ni reproduce las fuentes o la entrada real.

## Verificación pendiente en Darktide

1. Abrí y cerrá el menú dos veces. Comprobá que aparezca una sola pestaña Resumen y compará los totales con los del navegador nativo.
2. Pasá el mouse por varias tarjetas, abrí sus categorías y volvé a Resumen. Revisá textos largos y escalado en distintas resoluciones e idiomas.
3. Volvé a recompensas y verificá que el panel recupere el foco y responda al teclado y al mouse.
4. Verificá que el porcentaje global solo llegue al 100 % cuando se hayan completado todas las penitencias y el total sea mayor que cero.
