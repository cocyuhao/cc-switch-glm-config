@echo off
REM cc-switch GLM Configuration Validator for Windows

echo 🔍 Validating cc-switch GLM Configuration...
echo.

REM Check if config file exists
if not exist "cc-switch-config.json" (
    echo ❌ cc-switch-config.json not found!
    exit /b 1
)

echo ✅ Config file found

REM Check if .env file exists
if not exist ".env" (
    echo ⚠️  .env file not found. Copying from .env.example...
    copy .env.example .env
    echo 📝 Please edit .env and add your GLM_API_KEY
)

REM Check provider configuration with findstr
echo 🌐 Checking provider configuration...
findstr /M "glm-newapi\|glm-direct" cc-switch-config.json >nul
if %ERRORLEVEL% EQU 0 (
    echo ✅ GLM providers configured
) else (
    echo ❌ GLM providers not found in config!
    exit /b 1
)

REM Check for API key
echo 🔑 Checking API key configuration...
findstr /M "your_glm_api_key_here" .env >nul
if %ERRORLEVEL% NEQ 0 (
    echo ✅ GLM_API_KEY appears to be configured
) else (
    echo ⚠️  GLM_API_KEY not configured. Please set it in .env file:
    echo    GLM_API_KEY=your_actual_key_here
)

echo.
echo ✨ Validation complete!
echo.
echo 📝 Next steps:
echo 1. Edit .env and add your GLM_API_KEY
echo 2. Import cc-switch-config.json into cc-switch app
echo 3. Test the connection

pause
