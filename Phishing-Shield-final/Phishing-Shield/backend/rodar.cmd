@echo off
cd /d "%~dp0"
title Phishing Shield - API

REM Requisito unico: JDK 11 ou superior instalado (JAVA_HOME ou "javac" no PATH).
REM O Maven e baixado automaticamente na primeira execucao (precisa de internet).

REM Limpa variaveis de ambiente que podem interferir na execucao
set JAVA_TOOL_OPTIONS=
set _JAVA_OPTIONS=
set JDK_JAVA_OPTIONS=

if defined JAVA_HOME if not exist "%JAVA_HOME%\bin\javac.exe" set "JAVA_HOME="
if not defined JAVA_HOME (
    where javac >nul 2>nul
    if errorlevel 1 (
        echo ERRO: JDK nao encontrado. Instale o JDK 11 ou superior e defina JAVA_HOME.
        pause
        exit /b 1
    )
)

echo ==========================================
echo    PHISHING SHIELD A3 - API
echo ==========================================
echo API:        http://localhost:9090/api/analise/health
echo Console H2: http://localhost:9090/h2-console  (usuario: sa, senha: vazia)
echo.
call "%~dp0mvnw.cmd" spring-boot:run

pause
