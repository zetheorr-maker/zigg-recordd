@echo off
REM ==== Compila Zigg Record en Windows ====
REM Requisitos: Python 3.11+ (marcando "Add to PATH") e Inno Setup 6 (para el instalador).
REM Coloca ffmpeg.exe en la carpeta "ffmpeg" junto a este archivo antes de compilar.

py -m pip install --upgrade pyinstaller || goto :error

REM onedir (no onefile): arranca más rápido y usa menos RAM al abrir
py -m PyInstaller --noconfirm --clean --windowed --name Zigg run_zigg.py || goto :error

if exist ffmpeg (
  xcopy /E /I /Y ffmpeg "dist\Zigg\ffmpeg" >nul
  echo ffmpeg copiado al paquete.
) else (
  echo AVISO: no hay carpeta ffmpeg. La app usara el ffmpeg del PATH.
)

REM Compila el instalador si Inno Setup esta instalado
set ISCC="%ProgramFiles(x86)%\Inno Setup 6\ISCC.exe"
if exist %ISCC% (
  %ISCC% zigg_setup.iss || goto :error
  echo.
  echo Instalador creado en: Output\ZiggRecord-Setup.exe
) else (
  echo Inno Setup no encontrado: instalalo y vuelve a ejecutar, o abre zigg_setup.iss a mano.
)
echo.
echo Listo. Carpeta portable: dist\Zigg\Zigg.exe
pause
exit /b 0

:error
echo ERROR al compilar.
pause
exit /b 1
