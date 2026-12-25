#!/usr/bin/env bash
set -e

echo "============================================"
echo "  Video Editing Studio - Dependency Setup"
echo "============================================"
echo ""

OS="$(uname -s)"

if [ "$OS" = "Darwin" ]; then
    echo "[1/3] Detected macOS. Checking Homebrew..."
    if ! command -v brew >/dev/null 2>&1; then
        echo "[ERROR] Homebrew is not installed."
        echo "Install it first from https://brew.sh/ or run:"
        echo '  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"'
        exit 1
    fi
    echo "Installing FFmpeg, Node.js, and Python 3.12 via Homebrew..."
    brew install ffmpeg node python@3.12
    PYTHON_BIN="$(brew --prefix python@3.12)/bin/python3.12"
    if [ ! -x "$PYTHON_BIN" ]; then
        PYTHON_BIN="python3"
    fi
elif [ "$OS" = "Linux" ]; then
    echo "[1/3] Detected Linux. Installing FFmpeg, Node.js, and Python 3..."
    if command -v apt-get >/dev/null 2>&1; then
        sudo apt-get update
        sudo apt-get install -y ffmpeg nodejs npm python3 python3-pip
    elif command -v dnf >/dev/null 2>&1; then
        sudo dnf install -y ffmpeg nodejs npm python3 python3-pip
    elif command -v pacman >/dev/null 2>&1; then
        sudo pacman -S --needed --noconfirm ffmpeg nodejs npm python python-pip
    else
        echo "[ERROR] Unsupported Linux package manager. Please install ffmpeg, nodejs (v22+), npm, and python3 manually."
        exit 1
    fi
    PYTHON_BIN="python3"
else
    echo "[ERROR] Unsupported OS: $OS. Use setup.bat on Windows."
    exit 1
fi

echo ""
echo "[2/3] Installing HyperFrames (global npm package)..."
if npm install -g hyperframes; then
    true
else
    echo "Retrying global npm install with sudo..."
    sudo npm install -g hyperframes
fi

echo ""
echo "[3/3] Installing Whisper and Edge TTS (Python packages)..."
if ! "$PYTHON_BIN" -m pip install --user --upgrade openai-whisper edge-tts; then
    "$PYTHON_BIN" -m pip install --break-system-packages --user --upgrade openai-whisper edge-tts
fi

echo ""
echo "============================================"
echo "  Verifying Installation"
echo "============================================"
ffmpeg -version | head -n 1
echo "Node.js: $(node --version)"
echo "HyperFrames: $(hyperframes --version)"
"$PYTHON_BIN" -m whisper --help >/dev/null 2>&1 && echo "Whisper: OK" || echo "Whisper: FAILED"
"$PYTHON_BIN" -m edge_tts --help >/dev/null 2>&1 && echo "Edge TTS: OK" || echo "Edge TTS: FAILED"

echo ""
echo "Setup complete!"
