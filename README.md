# 🎭 Emotion Detection 2.0 — Deployment Package

Real-time facial emotion detection web application powered by a 4-block CNN trained on FER2013.

## Quick Start

### Windows
```
Double-click start.bat
```

### Manual Start
```bash
pip install -r requirements.txt
python server.py
```

Then open **http://localhost:8000** in your browser.

## File Structure
```
deploy/
├── server.py            # FastAPI web server (entry point)
├── model_structure.py   # CNN architecture definition
├── processing.py        # Face detection & preprocessing
├── emotion_model.h5     # Pre-trained model weights (~12 MB)
├── requirements.txt     # Python dependencies
├── start.bat            # Windows startup script
├── start.sh             # Linux/macOS startup script
├── templates/
│   └── index.html       # Web UI template
└── static/
    ├── css/
    │   └── style.css    # Dark glassmorphism theme
    └── js/
        └── app.js       # Frontend logic (WebSocket + Canvas)
```

## How It Works

1. **Browser** captures webcam frames via `getUserMedia()`
2. Frames are sent as base64 JPEG over **WebSocket** to the server
3. **Haar Cascade** detects face bounding boxes
4. Each face is preprocessed: crop → grayscale → 48×48 → normalize
5. **CNN** (4 conv blocks + softmax) predicts emotion probabilities
6. Results are sent back and rendered as live overlays

## Emotions Detected
| Emotion | Index | Color |
|---------|-------|-------|
| Angry | 0 | 🔴 Red |
| Disgust | 1 | 🟢 Green |
| Fear | 2 | 🟣 Purple |
| Happy | 3 | 🟡 Yellow |
| Sad | 4 | 🔵 Blue |
| Surprise | 5 | 🟠 Orange |
| Neutral | 6 | ⚪ Gray |

## Requirements
- Python 3.8+
- Webcam
- ~500 MB RAM
- No GPU required (CPU-optimized)

## Privacy
All processing is performed locally. No images or data leave your machine.
