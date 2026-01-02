@echo off
chcp 65001 >nul
echo ===============================================
echo   ПОДКЛЮЧЕНИЕ ПРОЕКТА К GIT
echo ===============================================
echo.

set "PROJECT_PATH=C:\Users\olgab\OneDrive\Документы\GitHub\poe2building"
set "CURRENT_PATH=C:\Users\olgab\git"

echo Проверка Git...
git --version
if errorlevel 1 (
    echo ОШИБКА: Git не найден!
    echo Установите Git с https://git-scm.com/download/win
    pause
    exit /b 1
)
echo.

echo Создание папки проекта...
if not exist "%PROJECT_PATH%" (
    mkdir "%PROJECT_PATH%"
    echo Папка создана
) else (
    echo Папка уже существует
)
echo.

cd /d "%PROJECT_PATH%"
echo Текущая папка: %CD%
echo.

echo Инициализация Git репозитория...
if not exist ".git" (
    git init
    echo Репозиторий инициализирован
) else (
    echo Репозиторий уже инициализирован
)
echo.

echo Копирование файлов...
if exist "%CURRENT_PATH%" (
    for %%f in ("%CURRENT_PATH%\*") do (
        if not "%%~nxf"==".git" if not "%%~nxf"==".gitignore" if not "%%~xf"==".ps1" (
            copy /Y "%%f" "%PROJECT_PATH%\" >nul 2>&1
        )
    )
    echo Файлы скопированы
)
echo.

echo Добавление файлов в Git...
git add .
echo.

echo Создание первого коммита...
git commit -m "Initial commit: POE2 Build Planner"
if errorlevel 1 (
    echo ВНИМАНИЕ: Ошибка при создании коммита
    echo Возможно, нужно настроить Git:
    echo   git config --global user.name "Ваше имя"
    echo   git config --global user.email "ваш@email.com"
)
echo.

echo Подключение к GitHub репозиторию...
git remote remove origin 2>nul
git remote add origin https://github.com/Vidar-r/poe2building.git
echo Remote добавлен
echo.

echo Настройка ветки main...
git branch -M main
echo.

echo ===============================================
echo   ГОТОВО!
echo ===============================================
echo.
echo Проект находится в:
echo   %PROJECT_PATH%
echo.
echo Для отправки кода на GitHub выполните:
echo   cd "%PROJECT_PATH%"
echo   git push -u origin main
echo.
pause

