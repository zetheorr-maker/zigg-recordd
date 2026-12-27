# Zigg Record 1.1.0

Grabador de pantalla ligero para Windows.

## Cómo obtener el programa (sin instalar nada)

1. Crea una cuenta gratis en github.com y un repositorio nuevo (privado o público).
2. Sube todos los archivos de esta carpeta al repositorio (botón "Add file > Upload files", arrastra la carpeta entera).
3. Entra en la pestaña **Actions**, elige **Compilar Zigg Record** y pulsa **Run workflow**. Tarda unos 5 minutos.
4. Cuando termine, abre la ejecución y descarga **Zigg-Record** (un archivo .zip con:
   - `ZiggRecord-Setup.exe`: el instalador con asistente.
   - `Zigg/`: la versión portable, ejecuta `Zigg.exe` directamente).

Si subes cambios, se vuelve a compilar solo.

## Novedades
- Nombre Zigg en todo; si tenías Victus, la configuración se copia sola al abrir.
- Atajos configurables: inicio, pausa, reanudar, detener y captura.
- Temas: Oscuro, Claro y los tuyos, con colores en HEX o RGB.
- Pausa real: al pausar se cierra una parte y al reanudar se abre otra. Al detener se unen sin recodificar.
- Menos recursos: sin ventana oculta ni buffers de vídeo en memoria.

## Notas
- Graba el escritorio principal completo. La grabación de ventana o región y la burbuja de webcam no están en esta versión.
- La interfaz no se ha probado en Windows; prueba la app antes de usarla a diario.
