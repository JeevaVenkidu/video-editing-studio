---
name: video-editing-studio
description: Workspace guide for the video-editing-studio repo. Use when creating a new video project, organizing raw footage, style references, templates, or SFX, or editing/exporting videos in this studio.
---

# Video Editing Studio

This repository is a local-first, AI-assisted video editing studio powered by **FFmpeg**, **HyperFrames**, **Whisper**, and **Edge TTS**.

## Studio Folder Structure

```text
video-editing-studio/
├── templates/                  # Reusable HyperFrames intros, end cards, title cards, thumbnails
├── sfx/                        # Shared royalty-free sound effects (whooshes, impacts, ambience, ui)
└── projects/
    ├── _template/              # Clean starter template — never edit directly
    └── <project-slug>/         # Isolated folder per video project
        ├── raw-videos/         # Untouched source clips & photos (READ-ONLY)
        ├── style-reference/    # Optional reference video/images to match pacing, ratio, or look
        ├── edit/               # Intermediate cuts, HyperFrames slots, project.md
        └── export/             # Final rendered MP4s
```

## Creating a New Project

When the user asks to create a new project (e.g., *"Create a new project called Chennai Trip"* or *"New project: Project 321"*):
1. Slugify the name to lowercase kebab-case (e.g., `chennai-trip`, `project-321`).
2. Copy `video-editing-studio/projects/_template/` to `video-editing-studio/projects/<project-slug>/`.
3. Tell the user where to drop their files:
   - Raw footage/photos → `projects/<project-slug>/raw-videos/`
   - Optional style reference → `projects/<project-slug>/style-reference/`

## What the Agent Can & Cannot Do

**Can do:**
- **Cut, trim, merge, and color-grade** footage in `raw-videos/` using FFmpeg.
- **Animate** intros, end cards, title overlays, and transitions using HyperFrames (and `templates/`).
- **Transcribe & burn captions** using `openai-whisper` + FFmpeg.
- **Generate voiceovers** using `edge-tts`.
- **Mix sound effects** from `video-editing-studio/sfx/` (or source/generate free SFX via `/media-use`).
- **Export** final renders to `projects/<project-slug>/export/`.

**Cannot do:**
- Modify or overwrite files inside `raw-videos/`.
- Invent missing camera footage or complex 3D/VFX from flat photos alone.
- Download copyrighted/trending Instagram audio without a user-provided file.

## Editing Workflow

1. **Inspect**: Probe all files in `raw-videos/` and `style-reference/` (if present).
2. **Confirm Plan**: Propose aspect ratio, pacing, audio, grade, and text/caption plan in plain English before cutting.
3. **Execute**:
   - Store all intermediate clips, HyperFrames slots, and `project.md` inside `projects/<project-slug>/edit/`.
   - **Version every export**: Never overwrite an existing file in `projects/<project-slug>/export/`. Use `<project-slug>-v1.mp4`, `<project-slug>-v2.mp4`, `<project-slug>-v3.mp4`, etc., so previous versions are always preserved for comparison.
4. **Verify**: Visually inspect rendered frames and check audio levels before presenting to the user.
