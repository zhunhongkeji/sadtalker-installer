#!/bin/bash

###############################################################################
# SadTalker 自动化安装脚本 (macOS)
# 功能：自动安装SadTalker及所有依赖
# 适用系统：macOS (Intel 和 Apple Silicon)
###############################################################################

set -e  # 遇到错误立即退出

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# 打印函数
print_status() {
    echo -e "${BLUE}[*]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[✓]${NC} $1"
}

print_error() {
    echo -e "${RED}[✗]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[!]${NC} $1"
}

# 欢迎信息
echo -e "${BLUE}"
echo "╔═══════════════════════════════════════════════════════════╗"
echo "║       SadTalker 自动化安装脚本 (macOS)                    ║"
echo "║    将从单张图片和音频生成逼真的说话视频                  ║"
echo "╚═══════════════════════════════════════════════════════════╝"
echo -e "${NC}"

###############################################################################
# 第1步：检查系统环境
###############################################################################
print_status "检查系统环境..."

# 检查macOS版本
OS_VERSION=$(sw_vers -productVersion)
print_success "macOS 版本: $OS_VERSION"

# 检查CPU类型
ARCH=$(uname -m)
if [ "$ARCH" = "arm64" ]; then
    print_success "检测到 Apple Silicon (M1/M2/M3)"
    IS_APPLE_SILICON=true
else
    print_success "检测到 Intel CPU"
    IS_APPLE_SILICON=false
fi

###############################################################################
# 第2步：检查依赖工具
###############################################################################
print_status "检查依赖工具..."

# 检查Homebrew
if ! command -v brew &> /dev/null; then
    print_warning "未检测到 Homebrew，正在安装..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    print_success "Homebrew 安装完成"
else
    print_success "Homebrew 已安装"
fi

# 检查Python
if ! command -v python3 &> /dev/null; then
    print_warning "未检测到 Python3，正在安装..."
    brew install python@3.10
    print_success "Python3 安装完成"
else
    PYTHON_VERSION=$(python3 --version | awk '{print $2}')
    print_success "Python3 已安装 (版本: $PYTHON_VERSION)"
fi

# 检查Git
if ! command -v git &> /dev/null; then
    print_warning "未检测到 Git，正在安装..."
    brew install git
    print_success "Git 安装完成"
else
    print_success "Git 已安装"
fi

# 检查Conda
if ! command -v conda &> /dev/null; then
    print_warning "未检测到 Conda，正在安装 Miniconda..."
    
    if [ "$IS_APPLE_SILICON" = true ]; then
        # Apple Silicon 版本
        curl -O https://repo.anaconda.com/miniconda/Miniconda3-latest-MacOSX-arm64.sh
        bash Miniconda3-latest-MacOSX-arm64.sh -b -p $HOME/miniconda3
        rm Miniconda3-latest-MacOSX-arm64.sh
    else
        # Intel 版本
        curl -O https://repo.anaconda.com/miniconda/Miniconda3-latest-MacOSX-x86_64.sh
        bash Miniconda3-latest-MacOSX-x86_64.sh -b -p $HOME/miniconda3
        rm Miniconda3-latest-MacOSX-x86_64.sh
    fi
    
    # 初始化conda
    $HOME/miniconda3/bin/conda init
    source $HOME/.zprofile
    print_success "Miniconda 安装完成"
else
    print_success "Conda 已安装"
    CONDA_VERSION=$(conda --version)
    print_success "$CONDA_VERSION"
fi

###############################################################################
# 第3步：创建虚拟环境
###############################################################################
print_status "创建 Conda 虚拟环境..."

CONDA_ENV_NAME="sadtalker"

# 检查环境是否已存在
if conda info --envs | grep -q "^$CONDA_ENV_NAME "; then
    print_warning "环境 '$CONDA_ENV_NAME' 已存在，将删除并重新创建..."
    conda env remove -n $CONDA_ENV_NAME -y
fi

# 创建新环境 (Python 3.9)
conda create -n $CONDA_ENV_NAME python=3.9 -y
print_success "虚拟环境 '$CONDA_ENV_NAME' 创建完成"

# 激活环境
eval "$(conda shell.bash hook)"
conda activate $CONDA_ENV_NAME
print_success "虚拟环境已激活"

###############################################################################
# 第4步：克隆SadTalker仓库
###############################################################################
print_status "克隆 SadTalker 仓库..."

INSTALL_DIR="$HOME/SadTalker"

if [ -d "$INSTALL_DIR" ]; then
    print_warning "目录 '$INSTALL_DIR' 已存在，将删除..."
    rm -rf "$INSTALL_DIR"
fi

git clone https://github.com/OpenTalker/SadTalker.git "$INSTALL_DIR"
cd "$INSTALL_DIR"
print_success "SadTalker 仓库克隆完成"
print_success "安装路径: $INSTALL_DIR"

###############################################################################
# 第5步：安装Python依赖
###############################################################################
print_status "安装 Python 依赖包..."

# 升级pip
pip install --upgrade pip setuptools wheel -q
print_success "pip 已升级"

# 安装requirements.txt
if [ -f "requirements.txt" ]; then
    print_status "安装 requirements.txt 中的依赖..."
    pip install -r requirements.txt -q
    print_success "依赖包安装完成"
else
    print_warning "未找到 requirements.txt 文件"
fi

# 安装额外的Mac特定依赖
print_status "安装 macOS 特定依赖..."
pip install -q torch torchvision torchaudio
pip install -q opencv-python
pip install -q dlib
print_success "macOS 依赖安装完成"

###############################################################################
# 第6步：下载预训练模型
###############################################################################
print_status "下载预训练模型..."
print_warning "这将需要 5-10 GB 的存储空间和数分钟的时间..."

# 创建models目录
mkdir -p checkpoints

# 使用Python脚本下载模型
if [ -f "scripts/download_models.py" ]; then
    print_status "运行模型下载脚本..."
    python scripts/download_models.py
    print_success "模型下载完成"
else
    print_warning "未找到 download_models.py，将手动下载模型..."
    
    # 手动下载关键模型
    cd checkpoints
    
    # 下载face detection模型
    if [ ! -f "detection_Resnet50_Final.pth" ]; then
        print_status "下载人脸检测模型..."
        curl -O https://drive.google.com/uc?export=download&id=1k4dtrm77d8b5pxMCl8K9uPVVhvvI5RcZ
        print_success "人脸检测模型下载完成"
    fi
    
    # 下载 3D face reconstruction 模型
    if [ ! -f "epoch_20.pth" ]; then
        print_status "下载3D人脸重建模型..."
        curl -O https://www.adrianbulat.com/downloads/python-fan/s3fd-619a316812.pth
        print_success "3D人脸重建模型下载完成"
    fi
    
    cd ..
fi

###############################################################################
# 第7步：验证安装
###############################################################################
print_status "验证安装..."

python -c "import torch; print('PyTorch 版本:', torch.__version__)" 2>/dev/null && \
print_success "PyTorch 验证成功" || \
print_warning "PyTorch 验证失败"

python -c "import cv2; print('OpenCV 版本:', cv2.__version__)" 2>/dev/null && \
print_success "OpenCV 验证成功" || \
print_warning "OpenCV 验证失败"

###############################################################################
# 第8步：创建快捷脚本
###############################################################################
print_status "创建快捷脚本..."

# 创建运行脚本
cat > "$INSTALL_DIR/run_sadtalker.sh" << 'EOF'
#!/bin/bash
eval "$(conda shell.bash hook)"
conda activate sadtalker
cd "$(dirname "$0")"
python app.py
EOF

chmod +x "$INSTALL_DIR/run_sadtalker.sh"
print_success "运行脚本已创建: $INSTALL_DIR/run_sadtalker.sh"

# 创建激活脚本
cat > "$INSTALL_DIR/activate_env.sh" << 'EOF'
#!/bin/bash
eval "$(conda shell.bash hook)"
conda activate sadtalker
cd "$(dirname "$0")"
bash
EOF

chmod +x "$INSTALL_DIR/activate_env.sh"
print_success "环境激活脚本已创建: $INSTALL_DIR/activate_env.sh"

###############################################################################
# 完成信息
###############################################################################
echo -e "\n${GREEN}"
echo "╔═══════════════════════════════════════════════════════════╗"
echo "║            🎉 SadTalker 安装完成！                         ║"
echo "╚═══════════════════════════════════════════════════════════╝"
echo -e "${NC}"

print_success "安装路径: $INSTALL_DIR"
print_success "虚拟环境: $CONDA_ENV_NAME"

echo -e "\n${YELLOW}下一步操作:${NC}\n"

echo "1️⃣  启动 SadTalker WebUI:"
echo -e "   ${BLUE}cd $INSTALL_DIR${NC}"
echo -e "   ${BLUE}bash run_sadtalker.sh${NC}"

echo ""
echo "2️⃣  或激活虚拟环境后手动运行:"
echo -e "   ${BLUE}bash $INSTALL_DIR/activate_env.sh${NC}"
echo -e "   ${BLUE}python app.py${NC}"

echo ""
echo "3️⃣  快速访问(可选，创建别名):"
echo -e "   ${BLUE}echo 'alias sadtalker=\"$INSTALL_DIR/run_sadtalker.sh\"' >> ~/.zprofile${NC}"
echo -e "   ${BLUE}source ~/.zprofile${NC}"
echo -e "   然后直接运行: ${BLUE}sadtalker${NC}"

echo -e "\n${BLUE}📖 使用指南:${NC}"
echo "   • 打开浏览器访问: http://localhost:7860"
echo "   • 上传人物肖像图片"
echo "   • 上传音频文件"
echo "   • 调整参数并生成视频"

echo -e "\n${YELLOW}⚠️  注意事项:${NC}"
echo "   • 首次运行需要下载模型（较慢）"
echo "   • 推荐GPU加速（可选）"
echo "   • 确保有足够的磁盘空间"

echo -e "\n${GREEN}✅ 安装脚本执行完成！${NC}\n"

###############################################################################
# 可选：询问是否立即启动
###############################################################################
read -p "是否立即启动 SadTalker? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    print_status "启动 SadTalker..."
    cd "$INSTALL_DIR"
    conda activate $CONDA_ENV_NAME
    python app.py
fi