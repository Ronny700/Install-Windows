::[Bat To Exe Converter]
::
::YAwzoRdxOk+EWAjk
::fBw5plQjdCyDJGyX8VAjFClbQgqbfFi7CKET+9Tf4P2JrkIcUPEDc4rC5eXfd7lAvAvtdplN
::YAwzuBVtJxjWCl3EqQJgSA==
::ZR4luwNxJguZRRnk
::Yhs/ulQjdF+5
::cxAkpRVqdFKZSDk=
::cBs/ulQjdF+5
::ZR41oxFsdFKZSDk=
::eBoioBt6dFKZSDk=
::cRo6pxp7LAbNWATEpCI=
::egkzugNsPRvcWATEpCI=
::dAsiuh18IRvcCxnZtBJQ
::cRYluBh/LU+EWAnk
::YxY4rhs+aU+JeA==
::cxY6rQJ7JhzQF1fEqQJQ
::ZQ05rAF9IBncCkqN+0xwdVs0
::ZQ05rAF9IAHYFVzEqQJQ
::eg0/rx1wNQPfEVWB+kM9LVsJDGQ=
::fBEirQZwNQPfEVWB+kM9LVsJDGQ=
::cRolqwZ3JBvQF1fEqQJQ
::dhA7uBVwLU+EWDk=
::YQ03rBFzNR3SWATElA==
::dhAmsQZ3MwfNWATElA==
::ZQ0/vhVqMQ3MEVWAtB9wSA==
::Zg8zqx1/OA3MEVWAtB9wSA==
::dhA7pRFwIByZRRnk
::Zh4grVQjdCqDJHCK50s0LSdHTxaLLH+GJ6EV/un/4PiCsQ0KXew7d5jI5p2AM/QS5kmkQp8j0nVNi4UJFB44
::YB416Ek+ZG8=
::
::
::978f952a14a936cc963da21a135fa983
@echo off
title [Upgrade + Ativacao do Windows Pro]
color 0A

:: Verifica se é a primeira execução ou retorno do reboot
if "%1"=="etapa2" goto ATIVAR

:: ETAPA 1 - Upgrade para Pro
echo ============================================
echo [1/2] Aplicando chave generica do Windows Pro...
echo ============================================
slmgr.vbs /ipk VK7JG-NPHTM-C97JM-9MPGT-3V66T

echo.
echo Agendando continuidade da ativacao apos o reboot...
schtasks /create /tn "ContinuaAtivacaoWindows" /tr "\"%~f0\" etapa2" /sc onlogon /rl HIGHEST /f

echo.
echo O computador sera reiniciado em 10 segundos...
timeout /t 10
shutdown /r /t 0
exit

:: ETAPA 2 - Ativacao com chave original
:ATIVAR
title [Ativacao do Windows Pro]
color 0B
cls
echo ============================================
echo [2/2] Ativacao do Windows Pro
echo ============================================

:: Remove a tarefa agendada para nao repetir
schtasks /delete /tn "ContinuaAtivacaoWindows" /f

echo.
echo Edicao atual do sistema:
wmic os get Caption
echo.

set /p USERKEY=Digite a chave original do Windows Pro: 

echo Aplicando chave...
slmgr.vbs /ipk %USERKEY%
echo Ativando...
slmgr.vbs /ato

echo.
echo ============================================
echo Processo concluido.
pause
exit

