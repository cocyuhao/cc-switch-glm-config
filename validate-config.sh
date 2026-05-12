#!/bin/bash
# cc-switch GLM Configuration Validator

echo "🔍 Validating cc-switch GLM Configuration..."
echo ""

# Check if config file exists
if [ ! -f "cc-switch-config.json" ]; then
    echo "❌ cc-switch-config.json not found!"
    exit 1
fi

echo "✅ Config file found"

# Check if .env file exists
if [ ! -f ".env" ]; then
    echo "⚠️  .env file not found. Copying from .env.example..."
    cp .env.example .env
    echo "📝 Please edit .env and add your GLM_API_KEY"
fi

# Validate JSON
echo "🔎 Validating JSON format..."
if command -v jq &> /dev/null; then
    if jq empty < cc-switch-config.json 2>/dev/null; then
        echo "✅ JSON format is valid"
    else
        echo "❌ JSON format is invalid!"
        exit 1
    fi
else
    echo "⚠️  jq not found, skipping JSON validation"
fi

# Check for API key
echo "🔑 Checking API key configuration..."
if grep -q "your_glm_api_key_here" .env; then
    echo "⚠️  GLM_API_KEY not configured. Please set it in .env file:"
    echo "   GLM_API_KEY=your_actual_key_here"
else
    echo "✅ GLM_API_KEY appears to be configured"
fi

# Check for provider configuration
echo "🌐 Checking provider configuration..."
if grep -q "glm-newapi\|glm-direct" cc-switch-config.json; then
    echo "✅ GLM providers configured"
else
    echo "❌ GLM providers not found in config!"
    exit 1
fi

echo ""
echo "✨ Validation complete!"
echo ""
echo "📝 Next steps:"
echo "1. Edit .env and add your GLM_API_KEY"
echo "2. Import cc-switch-config.json into cc-switch app"
echo "3. Test the connection with: cc-switch test-provider glm-newapi"
