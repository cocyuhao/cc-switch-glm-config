#!/bin/bash
# Quick switch script to toggle between Claude and GLM

set -e

COLOR_GREEN='\033[0;32m'
COLOR_YELLOW='\033[1;33m'
COLOR_RED='\033[0;31m'
NC='\033[0m' # No Color

display_menu() {
    echo -e "${COLOR_GREEN}=================${NC}"
    echo "cc-switch - Model Switcher"
    echo -e "${COLOR_GREEN}=================${NC}"
    echo ""
    echo "选择切换模式:"
    echo "1. 🤖 切换到 GLM (最强 - glm-4-plus)"
    echo "2. ⚡ 切换到 GLM (均衡 - glm-4)"
    echo "3. 🚀 切换到 GLM (快速 - glm-4-mini)"
    echo "4. 🔵 切换回 Claude Official"
    echo "5. 🔄 切换到 NewAPI 网关"
    echo "6. 📋 显示当前配置"
    echo "7. ❌ 退出"
    echo ""
}

switch_to_glm() {
    local model_name=$1
    local model_id=$2
    
    echo -e "${COLOR_YELLOW}正在切换到 ${model_name}...${NC}"
    
    # cc-switch CLI 命令
    cc-switch switch glm-newapi --model "${model_id}" 2>/dev/null || \
    cc-switch provider glm-newapi 2>/dev/null || \
    echo -e "${COLOR_RED}❌ cc-switch 命令不可用。请确保 cc-switch 已安装并在PATH中。${NC}"
    
    sleep 1
    echo -e "${COLOR_GREEN}✅ 已切换到 ${model_name}${NC}"
}

show_config() {
    echo -e "${COLOR_GREEN}当前配置:${NC}"
    echo ""
    
    if [ -f "cc-switch-config.json" ]; then
        echo "📝 配置文件: cc-switch-config.json"
        grep -A 2 '"name":\|"model":' cc-switch-config.json | head -20
    else
        echo -e "${COLOR_RED}❌ 未找到配置文件${NC}"
    fi
    
    if [ -f ".env" ]; then
        echo ""
        echo "🔑 API 配置状态:"
        grep -E "^GLM_API_KEY|^ACTIVE_PROVIDER" .env | sed 's/GLM_API_KEY=.*/GLM_API_KEY=***/{}'
    fi
}

main() {
    while true; do
        display_menu
        read -p "请选择 (1-7): " choice
        
        case $choice in
            1)
                switch_to_glm "GLM-4 Plus (最强)" "glm-4-plus"
                ;;
            2)
                switch_to_glm "GLM-4 (标准)" "glm-4"
                ;;
            3)
                switch_to_glm "GLM-4 Mini (快速)" "glm-4-mini"
                ;;
            4)
                echo -e "${COLOR_YELLOW}正在切换回 Claude Official...${NC}"
                cc-switch switch claude 2>/dev/null || echo "请手动在cc-switch中切换"
                echo -e "${COLOR_GREEN}✅ 已切换回 Claude${NC}"
                ;;
            5)
                switch_to_glm "NewAPI 网关" "newapi"
                ;;
            6)
                show_config
                ;;
            7)
                echo -e "${COLOR_GREEN}👋 再见!${NC}"
                exit 0
                ;;
            *)
                echo -e "${COLOR_RED}❌ 无效选择，请重试${NC}"
                ;;
        esac
        
        echo ""
        read -p "按 Enter 继续..."
    done
}

# 检查依赖
if ! command -v cc-switch &> /dev/null; then
    echo -e "${COLOR_YELLOW}⚠️  警告: cc-switch 未找到${NC}"
    echo "cc-switch 应该已安装。请检查:"
    echo "1. cc-switch 是否已正确安装"
    echo "2. cc-switch 是否在系统PATH中"
    echo ""
fi

main
