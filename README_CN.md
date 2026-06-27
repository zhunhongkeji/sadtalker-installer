# SadTalker macOS 自动化安装脚本

![License](https://img.shields.io/badge/license-MIT-blue)
![macOS](https://img.shields.io/badge/macOS-10.15+-brightgreen)
![Python](https://img.shields.io/badge/python-3.8+-blue)

## 📖 概述

这是一个为 macOS 系统优化的 **SadTalker** 自动化安装脚本。**只需一条命令**，脚本将完成所有安装步骤。

### ✨ 脚本功能

- ✅ 自��检测系统类型（Apple Silicon / Intel）
- ✅ 自动安装系统依赖（Homebrew, Python, Git, Conda）
- ✅ 创建隔离的虚拟环境
- ✅ 克隆 SadTalker 仓库
- ✅ 安装所有 Python 依赖
- ✅ 下载预训练模型（5-10GB）
- ✅ 验证安装完整性
- ✅ 创建便捷启动脚本
- ✅ 自动初始化环境

---

## 🚀 快速开始

### 方法 1: 一键安装（推荐）✨

```bash
curl -O https://raw.githubusercontent.com/zhunhongkeji/sadtalker-installer/main/install_mac.sh && bash install_mac.sh
```

### 方法 2: 手动下载后安装

```bash
# 1. 下载脚本
wget https://raw.githubusercontent.com/zhunhongkeji/sadtalker-installer/main/install_mac.sh

# 2. 赋予执行权限
chmod +x install_mac.sh

# 3. 运行脚本
./install_mac.sh
```

### 方法 3: 从 GitHub 克隆

```bash
git clone https://github.com/zhunhongkeji/sadtalker-installer.git
cd sadtalker-installer
bash install_mac.sh
```

---

## 📊 安装步骤详解

脚本按以下顺序执行：

```
[1] 系统检查         ← 检查 macOS 版本和 CPU 类型
[2] 依赖检查         ← Homebrew、Python、Git、Conda
[3] 环境创建         ← 创建 Conda 虚拟环境
[4] 仓库克隆         ← 克隆 SadTalker GitHub 仓库
[5] 包依赖安装       ← 安装 requirements.txt + macOS 依赖
[6] 模型下载         ← 下载预训练模型 (5-10GB)
[7] 验证安装         ← 检查 PyTorch、OpenCV 等
[8] 创建快捷脚本     ← 生成启动脚本
```

---

## 🎯 使用方式

### 启动方式 1: 使用快捷脚本（推荐）

```bash
bash ~/SadTalker/run_sadtalker.sh
```

### 启动方式 2: 手动启动

```bash
# 激活虚拟环境
conda activate sadtalker

# 进入目录
cd ~/SadTalker

# 运行应用
python app.py
```

### 启动方式 3: 创建别名（可选）

```bash
# 添加到 shell 配置
echo 'alias sadtalker="bash ~/SadTalker/run_sadtalker.sh"' >> ~/.zprofile

# 刷新配置
source ~/.zprofile

# 之后直接运行
sadtalker
```

---

## 💻 WebUI 使用指南

### 1. 打开浏览器
```
http://localhost:7860
```

### 2. 上传图片
- 选择人物肖像图片（JPG/PNG）
- 支持各种风格：照片、漫画、卡通等

### 3. 上传音频
- 上传 MP3、WAV 等音频文件
- 或使用文本转语音（TTS）功能

### 4. 调整参数

| 参数 | 说明 | 推荐值 |
|------|------|--------|
| **Pose Style** | 头部运动表现力 | default |
| **Resolution** | 输出分辨率 | 512 (高清) |
| **Still Mode** | 减少身体动作 | 关闭 |
| **Face Enhancement** | 启用面部增强 | 启用 |

### 5. 生成视频
- 点击 **Generate** 按钮
- 等待处理（首次较慢）
- 下载视频文件

---

## 📋 系统要求

### 最低配置
- **macOS**: 10.15+
- **RAM**: 8GB
- **磁盘空间**: 15GB
- **CPU**: Intel i5 或 Apple Silicon M1+

### 推荐配置
- **macOS**: 12+
- **RAM**: 16GB+
- **磁盘空间**: 20GB+
- **GPU**: NVIDIA（可选，用于加速）

---

## ⏱️ 预计时间

- **下载依赖**: 5-10 分钟
- **下载模型**: 10-30 分钟（取决于网络速度）
- **总时间**: 15-40 分钟

---

## 🛠️ 故障排除

### 问题 1: "Command not found: brew"

**解决方案**:
```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

### 问题 2: "conda: command not found"

**解决方案**:
```bash
source $HOME/.zprofile
```

### 问题 3: 模型下载失败

**解决方案**:
```bash
cd ~/SadTalker/checkpoints
# 手动下载模型或使用代理工具
```

### 问题 4: PyTorch 兼容性问题

**解决方案**:
```bash
conda activate sadtalker
pip install --upgrade torch torchvision torchaudio
```

### 问题 5: 端口被占用

**解决方案**:
```bash
# 使用其他端口
python app.py --listen 0.0.0.0 --server_port 7861
```

### 问题 6: 内存不足

**解决方案**:
```bash
# 降低分辨率或批处理大小
python app.py --resolution 256 --batch_size 1
```

---

## 📂 文件结构

```
sadtalker-installer/
├── install_mac.sh        # 主安装脚本
├── uninstall_mac.sh      # 卸载脚本
├── quick_start.sh        # 快速启动脚本
├── README.md             # 英文文档
└── README_CN.md          # 中文文档（本文件）

SadTalker/ (安装后)
├── app.py                # 主应用程序
├── requirements.txt      # 依赖列表
├── checkpoints/          # 预训练模型
├── inputs/               # 输入文件夹
├── outputs/              # 输出视频
├── run_sadtalker.sh     # 快捷启动脚本
└── activate_env.sh      # 环境激活脚本
```

---

## 🔧 高级配置

### 使用 GPU 加速（NVIDIA GPU）

```bash
conda activate sadtalker
pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu118
```

### 修改默认参数

编辑 `~/SadTalker/config.yaml`:

```yaml
resolution: 512          # 默认分辨率
batch_size: 4            # 批处理大小
face_enhance: true       # 默认启用面部增强
still_mode: false        # 默认启用身体动作
```

### 使用自定义 TTS 引擎

```bash
# 安装 Edge TTS
pip install edge-tts

# 或安装 ElevenLabs TTS
pip install elevenlabs
```

---

## 🗑️ 卸载

### 方法 1: 使用卸载脚本

```bash
bash uninstall_mac.sh
```

### 方法 2: 手动卸载

```bash
# 删除虚拟环境
conda env remove -n sadtalker

# 删除安装目录
rm -rf ~/SadTalker

# 删除别名（如有）
sed -i '' '/alias sadtalker=/d' ~/.zprofile
```

---

## 📚 相关资源

| 资源 | 链接 |
|------|------|
| **官方仓库** | https://github.com/OpenTalker/SadTalker |
| **官方网站** | https://sadtalker.ai/ |
| **Colab Demo** | https://colab.research.google.com/... |
| **问题反馈** | https://github.com/OpenTalker/SadTalker/issues |

---

## 📝 许可证

- **SadTalker**: Apache 2.0
- **本安装脚本**: MIT License

---

## 🤝 支持与反馈

遇到问题？

1. 查看 [官方 GitHub Issues](https://github.com/OpenTalker/SadTalker/issues)
2. 检查 [脚本 Issues](https://github.com/zhunhongkeji/sadtalker-installer/issues)
3. 提交问题和反馈

---

**快乐使用 SadTalker! 🎬✨**

**最后更新**: 2024-06-27