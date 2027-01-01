@echo off
setlocal

set "XSTAR_TOOLS_NATIVE=required"
set "XSTAR_TOOLS_NATIVE_PROFILE=pypi-windows"
set "XSTAR_TOOLS_NATIVE_JOBS=%CPU_COUNT%"
set "PYTHONUTF8=1"
set "PYTHONIOENCODING=utf-8"

if not defined XSTAR_TOOLS_NATIVE_JOBS set "XSTAR_TOOLS_NATIVE_JOBS=2"

if not defined CXX exit /b 1
if not defined PYTHON exit /b 1

set "PKG_CONFIG_PATH=%LIBRARY_LIB%\pkgconfig;%LIBRARY_PREFIX%\share\pkgconfig"

%CXX% --version
if errorlevel 1 exit /b 1

make --version
if errorlevel 1 exit /b 1

pkg-config --modversion cfitsio
if errorlevel 1 exit /b 1

pkg-config --cflags --libs cfitsio
if errorlevel 1 exit /b 1

"%PYTHON%" -m pip install . --no-deps --no-build-isolation --no-cache-dir -vv

if errorlevel 1 exit /b 1

endlocal
