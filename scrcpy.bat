@echo off
title 🚀 MI 9 GAMER FIX - Juscelino
setlocal enabledelayedexpansion

:menu
cls
echo.
echo ==========================================
echo        MI 9 GAMER - MODO CORRECAO
echo ==========================================
echo 1. USB ELITE (Latencia Minima)
echo 2. WIFI GAMER (IP MANUAL)
echo 3. Parear Wi-Fi (Android 11+ / Depuracao sem fio)
echo 4. Ativar Porta Wi-Fi via USB (Recomendado para Opcao 2)
echo 5. Resetar ADB (Faca isso se nao conectar)
echo 6. Sair
echo ==========================================
set /p opt="Escolha a opcao: "

if "%opt%"=="1" goto usb_fix
if "%opt%"=="2" goto wifi_fix
if "%opt%"=="3" goto pair_wifi
if "%opt%"=="4" goto usb_to_wifi
if "%opt%"=="5" (adb kill-server & adb start-server & pause & goto menu)
if "%opt%"=="6" exit
goto menu

:usb_fix
cls
echo Conectando via USB...
:: Mantido o padrao de 8M e 1024 para garantir zero delay no Mi 9
scrcpy --video-bit-rate=16M --max-size=1360 --video-buffer=0 --audio-buffer=0 --keyboard=uhid --mouse=uhid --always-on-top --turn-screen-off
pause
goto menu

:wifi_fix
cls
echo ==========================================
echo        CONEXAO WIFI MANUAL
echo ==========================================
set /p ip="Digite o IP do Mi 9 (ex: 192.168.100.79): "
if "%ip%"=="" (
    echo IP obrigatorio para conexao sem fio!
    pause
    goto wifi_fix
)

echo Conectando via WIFI em %ip%...
adb connect %ip%:5555
:: Configuracoes leves para evitar lag no Wi-Fi
scrcpy --tcpip=%ip% --video-bit-rate=4M --max-size=1024 --video-buffer=0 --audio-buffer=20 --keyboard=uhid --mouse=uhid --always-on-top --turn-screen-off
pause
goto menu

:pair_wifi
cls
echo ==========================================
echo    PAREAR NOVO DISPOSITIVO (Android 11+)
echo ==========================================
echo No celular, va em:
echo Opcoes de Desenvolvedor -^> Depuracao sem fio -^> Parear dispositivo com codigo
echo.
set /p pair_ip="Digite o IP e PORTA de pareamento (ex: 192.168.1.10:45678): "
if "%pair_ip%"=="" (
    echo IP e Porta sao obrigatorios!
    pause
    goto pair_wifi
)
echo.
echo Quando solicitado, digite o codigo de pareamento (6 digitos).
adb pair %pair_ip%
echo.
echo Pareamento concluido!
echo ATENCAO: No Android 11+, a porta de conexao muda. 
echo Use o 'adb connect IP:NOVA_PORTA' antes de rodar o espelhamento.
pause
goto menu

:usb_to_wifi
cls
echo ==========================================
echo   ATIVAR PORTA WIFI VIA USB (Porta 5555)
echo ==========================================
echo 1. Conecte o Mi 9 via CABO USB.
echo 2. Aceite o aviso de Depuracao USB na tela do celular.
pause
echo.
echo Abrindo porta TCP/IP 5555...
adb tcpip 5555
echo.
echo Pronto! Pode desconectar o cabo USB.
echo Agora va na Opcao 2 do menu principal para conectar via Wi-Fi sem erros.
pause
goto menu