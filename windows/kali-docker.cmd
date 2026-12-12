@echo off
rem Lanzador Windows para Weekly updates (delega en el .ps1 de esta carpeta)
setlocal
powershell -ExecutionPolicy Bypass -File "%~dp0kali-docker.ps1" %*
exit /b %ERRORLEVEL%
