@echo off
chcp 65001 >nul
title Обновление сборки Minecraft

set PACK_URL=https://raw.githubusercontent.com/flexjkl/minecraft-server-mods/master/pack.toml

if not exist "packwiz-installer-bootstrap.jar" (
    echo [ОШИБКА] Не удалось обновить сборку. Отсутствует packwiz-installer-bootstrap.jar.
	pause
	exit /b 1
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