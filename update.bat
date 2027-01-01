@echo off
chcp 65001 >nul
title Обновление сборки Minecraft

:: Укажите прямую ссылку на ваш pack.toml
set PACK_URL=https://github.io

:: Скачиваем загрузчик packwiz, если его еще нет в папке
if not exist "packwiz-installer-bootstrap.jar" (
    echo Скачиваю packwiz-installer-bootstrap.jar...
    curl -L -s -o packwiz-installer-bootstrap.jar "https://github.com/packwiz/packwiz-installer-bootstrap/releases/download/v0.0.3/packwiz-installer-bootstrap.jar"
)

echo Проверяю обновления сборки...
java -jar packwiz-installer-bootstrap.jar "%PACK_URL%"

if %errorlevel% neq 0 (
    echo.
    echo [ОШИБКА] Не удалось обновить сборку. Проверьте интернет или ссылку на pack.toml.
    pause
    exit /b %errorlevel%
)

echo.
echo Сборка успешно обновлена! Можно запускать TLauncher.
pause