# Video Editing Studio

An AI-assisted, local-first video editing workspace powered by **FFmpeg**, **HyperFrames**, **Whisper**, and **Edge TTS**.  
Drop your raw footage and an optional style reference into a project folder, and let your AI coding agent cut, color-grade, animate titles, generate voiceovers/captions, and export ready-to-post videos—100% locally and for free.

---

## 1. Tools & Prerequisites

This studio uses four free tools:

| Tool | Purpose |
| :--- | :--- |
| **FFmpeg** | Video/audio cutting, trimming, merging, color grading, and final encoding |
| **HyperFrames** | HTML/CSS/GSAP animations rendered deterministically to video/transparent overlays |
| **Whisper** (`openai-whisper`) | Speech-to-text transcription and word-level captions |
| **Edge TTS** (`edge-tts`) | Free text-to-speech voiceovers |

### Automated Setup (Recommended)

- **Windows**: Double-click [`setup.bat`](setup.bat) (or run `.\setup.bat` in PowerShell/CMD).
- **macOS / Linux**: Run `chmod +x setup.sh && ./setup.sh` in your terminal.

### Quick Install (Windows PowerShell)

Run these commands in **PowerShell**:

```powershell
# 1. Install FFmpeg
winget install -e --id Gyan.FFmpeg --accept-package-agreements --accept-source-agreements

# 2. Install Node.js LTS (v22+ required for HyperFrames)
winget install -e --id OpenJS.NodeJS.LTS --accept-package-agreements --accept-source-agreements

# 3. Install Python 3.12
winget install -e --id Python.Python.3.12 --accept-package-agreements --accept-source-agreements
```

**Restart PowerShell** so `ffmpeg`, `node`, `npm`, and `py` are on your `PATH`, then install the CLI packages:

```powershell
# 4. Install HyperFrames globally
npm install -g hyperframes

# 5. Install Whisper and Edge TTS
py -3.12 -m pip install openai-whisper edge-tts
```

### Without `winget` (Manual Install)
If `winget` is not available:
- **FFmpeg**: Download from [gyan.dev/ffmpeg/builds](https://www.gyan.dev/ffmpeg/builds/) (full build) and add its `bin/` folder to your System `PATH`.
- **Node.js (v22+ LTS)**: Download from [nodejs.org](https://nodejs.org/).
- **Python 3.12**: Download from [python.org](https://www.python.org/downloads/) (check **"Add Python to PATH"** during install).
- Then run `npm install -g hyperframes` and `py -3.12 -m pip install openai-whisper edge-tts`.

### Verify Installation
```powershell
ffmpeg -version
node --version
hyperframes --version
py -3.12 -m whisper --help
py -3.12 -m edge_tts --help
```

---

## 2. Agent Skills Setup

If you are using an AI coding agent (Antigravity, Claude Code, Cursor, etc.), keep the `.agents/skills/` folder at the root of your workspace so the agent knows how to use HyperFrames, FFmpeg workflows, and video-editing best practices:

- `hyperframes` / `hyperframes-cli` / `hyperframes-registry`
- `video-use`
- `media-use`
- `reverse-any-video`
- `style-sampling`

If you cloned or copied this studio into a new repo, copy `.agents/skills/` into the root of that repo as well.

---

## 3. Folder Structure

```text
video-editing-studio/
├── .gitignore                  # Ignores large raw videos, intermediates, and exports
├── README.md                   # This guide
├── templates/                  # Reusable HyperFrames title cards, intros, and overlays
└── projects/                   # One isolated folder per video project
    └── _template/              # Copy this folder to start a new video
        ├── raw-videos/         # Put your raw camera/phone clips and photos here
        ├── style-reference/    # (Optional) Put a reference reel/video to match its style
        ├── edit/               # Auto-generated intermediate clips, overlays, and project.md
        └── export/             # Final rendered MP4s go here
```

---

## 4. How to Start & Edit a New Video

### Step 1: Create a Project Folder
Copy `projects/_template/` and rename it for your new video (for example, `projects/my-trip-2026/`):

```powershell
Copy-Item -Recurse "projects\_template" "projects\my-trip-2026"
```

### Step 2: Add Your Media
1. Put all your raw clips/photos into:
   `projects/my-trip-2026/raw-videos/`
2. *(Optional)* Put a reference video (e.g., an Instagram Reel whose pacing, aspect ratio, or title style you want to match) into:
   `projects/my-trip-2026/style-reference/`

### Step 3: Ask Your AI Agent to Edit
Open this workspace in your AI editor and tell the agent:
- Which project folder to work in (`projects/my-trip-2026/`)
- Your target aspect ratio (e.g., `1080x1920` for 9:16 Reels, `1920x1080` for YouTube, or match the style reference)
- Audio preference (keep original audio, use reference music, add Edge TTS voiceover, or export silent)
- Whether you want captions (Whisper) or animated titles (HyperFrames)

### Step 4: Review & Iterate
- The final video will be exported to `projects/my-trip-2026/export/`.
- Intermediate files and session notes (`project.md`) stay inside `projects/my-trip-2026/edit/` so your raw footage is never modified and other projects are never affected.

---

## 5. Sample Prompts & AI Agent Integration

### How to Integrate with Your AI Editor
1. **Open the root folder** (`video-editing-studio/`) in Antigravity, Claude Code, Cursor, or another AI coding agent. Keeping `.agents/skills/` at the workspace root lets the agent automatically load FFmpeg, HyperFrames, Whisper, and Edge TTS workflows.
2. **Add your media** to `projects/<project-name>/raw-videos/` (and an optional reference clip to `style-reference/`).
3. **Use the prompts below** in your agent chat—start with a creation prompt, review the output in `export/`, and follow up with iteration prompts.

### Step-by-Step Sample Prompts

**1. Start a New Reel / Short (9:16)**
```text
Work in projects/my-trip-2026/.
Inspect the clips in raw-videos/ and create a 30-second vertical Reel (1080x1920, 30fps).
- Pick the best moments, trim dead air, and add smooth cuts.
- Keep original audio balanced with subtle background fades.
- Add a clean animated intro title using HyperFrames: "Summer Trip 2026".
- Export the final MP4 to export/final.mp4.
```

**2. Match a Style Reference**
```text
Work in projects/my-trip-2026/.
Analyze the video in style-reference/ for pacing, aspect ratio, color tone, and title style.
Edit the clips in raw-videos/ to match that style, save intermediate notes in edit/project.md, and export to export/final.mp4.
```

**3. Add AI Voiceover & Captions (Edge TTS + Whisper)**
```text
In projects/my-trip-2026/, generate a natural Edge TTS voiceover from this script:
"Three days in the mountains—no signal, just trails and sunrise."
Transcribe the voiceover with Whisper, burn clean word-level captions at the bottom, and mix it over the video clips in raw-videos/. Export to export/captioned.mp4.
```

**4. Iterate on the Edit**
```text
Update projects/my-trip-2026/:
- Make the intro 2 seconds faster and boost contrast slightly.
- Change the title text to "Mountain Escape".
- Re-export to export/final_v2.mp4 without modifying raw-videos/.
```
# video-editing-studio
