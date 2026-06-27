#!/bin/bash

###############################################################################
# SadTalker 卸载脚本 (macOS)
# 功能：完全卸载 SadTalker 及其环境
###############################################################################

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

print_warning() {
    echo -e "${YELLOW}[!]${NC} $1"
}

print_error() {
    echo -e "${RED}[✗]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[✓]${NC} $1"
}

echo -e "${BLUE}"
echo "╔═══════════════════════════════════════════════════════════╗"
echo "║       SadTalker 卸载脚本 (macOS)                           ║"
echo "╚═══════════════��═══════════════════════════════════════════╝"
echo -e "${NC}"

print_warning "此操作将删除 SadTalker 及其虚拟环境"
read -p "确定要继续卸载吗? (yes/no): " CONFIRM

if [ "$CONFIRM" != "yes" ]; then
    echo "取消卸载"
    exit 0
fi

# 删除虚拟环境
print_warning "删除虚拟环境..."
eval "$(conda shell.bash hook)"
conda env remove -n sadtalker -y
print_success "虚拟环境已删除"

# 删除安装目录
print_warning "删除安装目录..."
rm -rf "$HOME/SadTalker"
print_success "安装目录已删除"

# 删除别名（如果存在）
print_warning "检查别名配置..."
if grep -q "alias sadtalker=" ~/.zprofile; then
    sed -i '' '/alias sadtalker=/d' ~/.zprofile
    print_success "别名已删除"
fi

echo -e "\n${GREEN}"
echo "╔═══════════════════════════════════════════════════════════╗"
echo "║              卸载完成！                                    ║"
echo "╚══════════════���════════════════════════════════════════════╝"
echo -e "${NC}"