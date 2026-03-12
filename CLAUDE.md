# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

A single-page HTML canvas application that renders an animated dot grid background with Perlin noise-driven visibility. Designed for generating loopable background animations (e.g., for YouTube videos). Includes a built-in WebM recorder.

## Architecture

- **`background-grid-generator-v2.html`** — Current version. Self-contained HTML/CSS/JS app. No build tools or dependencies.
  - **4D Perlin noise** for seamless looping: time is mapped to a circle in 4D noise space (`z = cos(2πt/T)`, `w = sin(2πt/T)`), so frame 0 and frame N are identical
  - **ImageData pixel buffer rendering**: pre-computed dot alpha mask stamped directly into pixel buffer, single `putImageData()` per frame (replaces ~1700 `drawImage()` calls from v1)
  - **Two scroll modes** (UI toggle):
    - *Drift*: elliptical path via `cos/sin` — seamless by construction
    - *Linear*: velocity snapped so total displacement is an exact multiple of grid spacing
  - **Frame-accurate recording**: `captureStream(0)` + manual `requestFrame()` for deterministic frame count, with progress bar
  - **Configurable fBm**: octaves (2–6), contrast, brightness sliders
  - UI organized into sections: Motion, Noise, Grid, Recording
  - Deterministic `renderFrame(t)` where `t ∈ [0, 1)` — same function for preview and recording

- **`background-grid-generator-v1.html`** — Legacy version kept as reference. Uses 3D Perlin noise (no seamless loop), sprite-based rendering, `captureStream(60)` recording.

- **`background-grid-encoder.sh`** — Bash script that remuxes `.webm` to `.mkv` using FFmpeg (`-c copy`, no re-encode). Requires FFmpeg installed.

## Development

No build step. Open the HTML file in a browser. Edit and refresh.

To convert recorded output: `./background-grid-encoder.sh path/to/video.webm`
