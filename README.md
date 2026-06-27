# SadTalker macOS Automated Installation Script

![License](https://img.shields.io/badge/license-MIT-blue)
![macOS](https://img.shields.io/badge/macOS-10.15+-brightgreen)
![Python](https://img.shields.io/badge/python-3.8+-blue)

A comprehensive automated installation script for **SadTalker** on macOS systems. Just run one command and the script will automatically complete all installation steps!

## ✨ Features

### Automation
- ✅ Auto-detect system type (Apple Silicon / Intel)
- ✅ Auto-install system dependencies (Homebrew, Python, Git, Conda)
- ✅ Create isolated virtual environment
- ✅ Clone SadTalker repository
- ✅ Install all Python packages
- ✅ Download pre-trained models (5-10GB)
- ✅ Validate installation
- ✅ Create convenient startup scripts
- ✅ Auto-initialize environment

## 🚀 Quick Start

### Method 1: One-Command Installation (Recommended)

```bash
curl -O https://raw.githubusercontent.com/zhunhongkeji/sadtalker-installer/main/install_mac.sh && bash install_mac.sh
```

### Method 2: Manual Download

```bash
# 1. Download script
wget https://raw.githubusercontent.com/zhunhongkeji/sadtalker-installer/main/install_mac.sh

# 2. Make executable
chmod +x install_mac.sh

# 3. Run script
./install_mac.sh
```

### Method 3: Clone from GitHub

```bash
git clone https://github.com/zhunhongkeji/sadtalker-installer.git
cd sadtalker-installer
bash install_mac.sh
```

## 📊 Installation Process

The script executes in the following order:

```
[1] System Check       → Check macOS version and CPU type
[2] Dependency Check   → Homebrew, Python, Git, Conda
[3] Environment Setup  → Create Conda virtual environment
[4] Clone Repository   → Clone SadTalker from GitHub
[5] Package Install    → Install requirements.txt + macOS dependencies
[6] Model Download     → Download pre-trained models (5-10GB)
[7] Validation         → Verify PyTorch, OpenCV, etc.
[8] Create Scripts     → Generate startup scripts
```

## 💻 Usage

### Launch Method 1: Quick Script

```bash
bash ~/SadTalker/run_sadtalker.sh
```

### Launch Method 2: Manual Start

```bash
# Activate virtual environment
conda activate sadtalker

# Navigate to directory
cd ~/SadTalker

# Run application
python app.py
```

### Launch Method 3: Create Alias (Optional)

```bash
# Add to shell config
echo 'alias sadtalker="bash ~/SadTalker/run_sadtalker.sh"' >> ~/.zprofile

# Refresh config
source ~/.zprofile

# Now simply run
sadtalker
```

## 🌐 WebUI Usage

1. **Open Browser** → http://localhost:7860

2. **Upload Image**
   - Select portrait image (JPG/PNG)
   - Supports: photos, cartoons, drawings

3. **Upload Audio**
   - MP3, WAV, or other audio formats
   - Or use built-in text-to-speech (TTS)

4. **Adjust Parameters**
   - **Pose Style**: Head motion expressiveness
   - **Resolution**: 256 (fast) / 512 (high quality)
   - **Still Mode**: Reduce body movement
   - **Face Enhancement**: Enable facial detail enhancement

5. **Generate Video**
   - Click Generate button
   - Wait for processing
   - Download video file

## 📋 System Requirements

### Minimum
- macOS 10.15+
- 8GB RAM
- 15GB disk space
- CPU: Intel i5 or Apple Silicon M1+

### Recommended
- macOS 12+
- 16GB+ RAM
- GPU: NVIDIA (optional)
- 20GB+ disk space

## ⏱️ Expected Time

- **Download dependencies**: 5-10 minutes
- **Download models**: 10-30 minutes (depends on network)
- **Total time**: 15-40 minutes

## 🛠️ Troubleshooting

### Issue 1: "Command not found: brew"

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

### Issue 2: "conda: command not found"

```bash
source $HOME/.zprofile
```

### Issue 3: Model download failed

```bash
cd ~/SadTalker/checkpoints
# Manual download or use proxy tools
```

### Issue 4: PyTorch compatibility issues

```bash
conda activate sadtalker
pip install --upgrade torch torchvision torchaudio
```

### Issue 5: Port already in use

```bash
# Use different port
python app.py --listen 0.0.0.0 --server_port 7861
```

## 📂 File Structure

```
sadtalker-installer/
├── install_mac.sh        # Main installation script
├── uninstall_mac.sh      # Uninstall script
├── quick_start.sh        # Quick launch script
├── README.md             # This file
└── README_CN.md          # Chinese documentation

SadTalker/ (after installation)
├── app.py                # Main application
├── requirements.txt      # Dependencies list
├── checkpoints/          # Pre-trained models
├── inputs/               # Input files folder
├── outputs/              # Output videos
├── run_sadtalker.sh     # Quick launch script
└── activate_env.sh      # Environment activation script
```

## 🔧 Advanced Configuration

### GPU Acceleration (NVIDIA GPU)

```bash
conda activate sadtalker
pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu118
```

### Modify Default Parameters

Edit `config.yaml`:

```yaml
resolution: 512          # Default resolution
batch_size: 4            # Batch processing size
face_enhance: true       # Enable face enhancement by default
```

## 🗑️ Uninstall

```bash
bash uninstall_mac.sh
```

## 📚 Related Resources

| Resource | Link |
|----------|------|
| **Official Repository** | https://github.com/OpenTalker/SadTalker |
| **Official Website** | https://sadtalker.ai/ |
| **Colab Demo** | https://colab.research.google.com/... |
| **Issues** | https://github.com/OpenTalker/SadTalker/issues |

## 📝 License

- **SadTalker**: Apache 2.0
- **This installation script**: MIT License

## 🤝 Support

If you encounter issues:

1. Check [Official GitHub Issues](https://github.com/OpenTalker/SadTalker/issues)
2. Review [Script Issues](https://github.com/zhunhongkeji/sadtalker-installer/issues)
3. Submit feedback and bug reports

---

**Happy creating with SadTalker! 🎬✨**