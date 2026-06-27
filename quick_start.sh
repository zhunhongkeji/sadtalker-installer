#!/bin/bash

###############################################################################
# SadTalker 快速启动脚本
# 功能：一键启动 SadTalker WebUI
###############################################################################

SADTALKER_PATH="$HOME/SadTalker"
CONDA_ENV="sadtalker"

# 颜色定义
BLUE='\033[0;34m'
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${BLUE}启动 SadTalker...${NC}"

# 检查安装目录
if [ ! -d "$SADTALKER_PATH" ]; then
    echo -e "${RED}错误: SadTalker 未安装${NC}"
    echo "请先运行安装脚本: bash install_mac.sh"
    exit 1
fi

# 激活虚拟环境并启动
eval "$(conda shell.bash hook)"
conda activate $CONDA_ENV

if [ $? -eq 0 ]; then
    echo -e "${GREEN}环境激活成功${NC}"
    cd "$SADTALKER_PATH"
    python app.py
else
    echo -e "${RED}环境激活失败${NC}"
    exit 1
fi