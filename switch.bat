@echo off
REM Quick switch script to toggle between Claude and GLM (Windows)
REM cc-switch - Model Switcher

setlocal enabledelayedexpansion

:menu
cls
echo ==========================================
echo cc-switch - Model Switcher
echo ==========================================
echo.
echo 选择切换模式:
echo 1. 🤖 切换到 GLM (最强 - glm-4-plus)
echo 2. ⚡ 切换到 GLM (均衡 - glm-4)
echo 3. 🚀 切换到 GLM (快速 - glm-4-mini)
echo 4. 🔵 切换回 Claude Official
echo 5. 🔄 切换到 NewAPI 网关
echo 6. 📋 显示当前配置
echo 7. ❌ 退出
echo.

set /p choice="请选择 (1-7): "

if "%choice%"=="1" (
    echo 正在切换到 GLM-4 Plus (最强)...
    call :switch_glm "GLM-4 Plus" "glm-4-plus"
    goto menu
)

if "%choice%"=="2" (
    echo 正在切换到 GLM-4 (标准)...
    call :switch_glm "GLM-4" "glm-4"
    goto menu
)

if "%choice%"=="3" (
    echo 正在切换到 GLM-4 Mini (快速)...
    call :switch_glm "GLM-4 Mini" "glm-4-mini"
    goto menu
)

if "%choice%"=="4" (
    echo 正在切换回 Claude Official...
    cc-switch switch claude >nul 2>&1
    echo ✅ 已切换回 Claude
    pause
    goto menu
)

if "%choice%"=="5" (
    echo 正在切换到 NewAPI 网关...
    call :switch_glm "NewAPI Gateway" "newapi"
    goto menu
)

if "%choice%"=="6" (
    call :show_config
    pause
    goto menu
)

if "%choice%"=="7" (
    echo 👋 再见!
    exit /b 0
)

echo ❌ 无效选择，请重试
timeout /t 2
goto menu

:switch_glm
set model_name=%~1
set model_id=%~2
cc-switch switch glm-newapi --model %model_id% >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    cc-switch provider glm-newapi >nul 2>&1
    if %ERRORLEVEL% NEQ 0 (
        echo ❌ cc-switch 命令不可用。请确保 cc-switch 已安装。
    )
)
timeout /t 1
echo ✅ 已切换到 %model_name%
exit /b 0

:show_config
echo.
echo 当前配置:
echo ===========
echo.
if exist "cc-switch-config.json" (
    echo 📝 配置文件: cc-switch-config.json
    type cc-switch-config.json | findstr "name" | head -5
) else (
    echo ❌ 未找到配置文件
)

if exist ".env" (
    echo.
    echo 🔑 API 配置状态:
    findstr /C:"GLM_API_KEY" .env
    findstr /C:"ACTIVE_PROVIDER" .env
)
exit /b 0
