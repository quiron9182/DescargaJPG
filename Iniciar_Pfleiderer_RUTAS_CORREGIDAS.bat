@echo off
chcp 65001 >nul
cd /d "%~dp0"
where py >nul 2>nul
if %errorlevel%==0 (
  py -3 "Descargar_Pfleiderer_RUTAS_CORREGIDAS.py"
) else (
  where python >nul 2>nul
  if %errorlevel%==0 (
    python "Descargar_Pfleiderer_RUTAS_CORREGIDAS.py"
  ) else (
    echo No se encontro Python 3. Instala Python desde https://www.python.org/downloads/
    pause
  )
)
