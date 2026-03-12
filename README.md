<!-- markdownlint-disable -->
<!-- cSpell:disable -->
<!-- ltex:enabled=false -->

# Background Dot Animation

A browser-based tool for generating seamlessly loopable animated dot grid backgrounds. Useful for YouTube videos, motion graphics, or any project that needs a clean, animated background. Outputs WebM video directly from the browser.

## Usage

Open `background-grid-generator.html` in a browser. No build step, no dependencies.

Adjust the controls in the panel, then click **Record Loop** to export a seamlessly looping WebM at 1920×1080.

To convert the WebM to MKV (no re-encode):

```sh
./background-grid-encoder.sh path/to/video.webm
```

Requires FFmpeg.

## Controls

### Motion

| Control | Description |
|---|---|
| Scroll Mode | **Drift** — elliptical path that loops seamlessly. **Linear** — constant velocity snapped so total displacement is an exact multiple of grid spacing. |
| Drift X / Y | Amplitude of the elliptical drift path (pixels). |
| Vel X / Y | Scroll velocity in linear mode (pixels per frame). |
| Morph Speed | How fast the Perlin noise field evolves over time. |

### Noise

| Control | Description |
|---|---|
| Scale | Spatial scale of the noise pattern. Higher = larger blobs. |
| Octaves | Number of fBm octaves (2–6). More octaves = finer detail. |
| Contrast | Steepness of the alpha curve applied to noise output. |
| Brightness | Shifts the overall dot visibility up or down. |
| Min Visibility | Floor alpha value — dots never go fully invisible below this. |

### Grid

| Control | Description |
|---|---|
| Spacing | Distance between dot centers in pixels (15–85). |
| Dot Color | Color of the dots. |
| Background Color | Canvas background color. |

### Recording

| Control | Description |
|---|---|
| Duration (sec) | Length of the recorded loop. |
| Bitrate (Mbps) | WebM video bitrate (4–40 Mbps). |
| Record Loop | Frame-accurate recording of one full seamless loop. |
| Timed Record | Records for the specified duration using real-time capture. |

## How seamless looping works

Time is mapped to a circle in 4D Perlin noise space:

```
z = cos(2π · t/T)
w = sin(2π · t/T)
```

Because `(z, w)` traces a closed circle, the noise value at `t = 0` and `t = T` is identical. Combined with scroll motion that returns to its origin (Drift mode) or advances by an exact integer multiple of the grid spacing (Linear mode), every frame of the recorded video tiles perfectly end-to-start.

Recording uses `captureStream(0)` with manual `requestFrame()` calls, so each frame is rendered deterministically before being handed to the encoder — no dropped or duplicated frames.

## License

See [LICENSE.txt](LICENSE.txt).
