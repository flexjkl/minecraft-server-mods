@echo off
chcp 65001 >nul
title Обновление сборки Minecraft

set PACK_URL=https://raw.githubusercontent.com/flexjkl/minecraft-server-mods/master/pack.toml

set BOOTSTRAP_DIR=packwiz
set BOOTSTRAP=packwiz-installer-bootstrap.jar
set BOOTSTRAP_URL=https://github.com/packwiz/packwiz-installer-bootstrap/releases/download/v0.0.3/packwiz-installer-bootstrap.jar

if not exist "%BOOTSTRAP_DIR%" mkdir "%BOOTSTRAP_DIR%"
cd /d "%BOOTSTRAP_DIR%"

if not exist "%BOOTSTRAP%" (
    echo Файл %BOOTSTRAP% не найден. Создаю папку и скачиваю установщик...
    curl -L --fail --progress-bar "%BOOTSTRAP_URL%" -o "%BOOTSTRAP%"
    
    if %errorlevel% neq 0 (
        echo.
        echo [ОШИБКА] Не удалось скачать packwiz-installer-bootstrap.jar. Проверьте интернет или доступность GitHub.
        if exist "%BOOTSTRAP%" del "%BOOTSTRAP%"
        pause
        exit /b 1
    )
    echo Установщик успешно загружен!
    echo.
)

echo Проверяю обновления сборки...
java -jar "%BOOTSTRAP%" --pack-folder .. "%PACK_URL%"

if %errorlevel% neq 0 (
    echo.
    echo [ОШИБКА] Не удалось обновить сборку. Проверьте интернет или ссылку на pack.toml.
    pause
    exit /b %errorlevel%
)

echo.
echo Сборка успешно обновлена! Можно запускать TLauncher.
pause
