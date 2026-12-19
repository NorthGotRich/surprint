<p align="center">
  <img src="docs/media/surprint-icon.png" width="112" height="112" alt="Surprint icon: a red ring on the corner of a screen">
</p>
<h1 align="center">Surprint</h1>
<p align="center"><strong>Draw on top of any Mac app.</strong></p>
<p align="center">A surprint is ink laid over a picture that is already there. Circle a control, mark a mockup, or dim the screen down to the one thing you are talking about.</p>
<p align="center">
  <img src="https://img.shields.io/badge/macOS-13%2B-182C34?logo=apple&amp;logoColor=white" alt="macOS 13 or later">
  <img src="https://img.shields.io/badge/native-Swift%20%2B%20AppKit-BA4C32?logo=swift&amp;logoColor=white" alt="Native Swift and AppKit">
  <img src="https://img.shields.io/badge/privacy-on--device-22745C" alt="On-device">
  <img src="https://img.shields.io/badge/install-from%20source-395471" alt="Build from source">
</p>
<p align="center"><a href="#quick-start">Quick start</a> · <a href="#features">Features</a> · <a href="#shortcuts">Shortcuts</a> · <a href="#privacy">Privacy</a></p>

![Surprint circling the Launch at login switch and pointing at it](docs/media/live-annotation.webp)

## Features

| When you want to… | Use |
| --- | --- |
| Mark up an app, slide, or document | Pen, highlighter, arrows, text, and eraser in a floating toolbar. Pick a color and a stroke width, or open the system color panel. |
| Clean up a rough shape | Draw and hold briefly. Snap recognizes lines, arrows, boxes, ellipses, triangles, and open polylines. Keep holding and drag to resize or rotate before it commits. |
| Point without drawing | Turn on the cursor halo, or dim everything outside a spotlight. Both keep working with Draw off, so you can still use the app underneath. |
| Keep or clear the marks | Undo, clear, fade marks after a few seconds, or export them as a transparent PNG. The desktop underneath is not in the file. |

![Surprint spotlight and a red ring on the rollout switch](docs/media/spotlight.webp)

*Both pictures are staged. The ink and the toolbar are Surprint’s. No personal desktop is shown.*

## Quick start

**Requires macOS 13 or later and Xcode Command Line Tools.** From a checkout of this repository:

```sh
./build-app.sh
cp -R Surprint.app /Applications/
open /Applications/Surprint.app
```

Click **Draw** in the floating toolbar, mark the screen, then press **Esc** to stop. The menu-bar item can show the toolbar again, change the shortcut, or turn on **Launch at Login**. Closing the toolbar only hides it. Choose **Quit Surprint** to exit.

If an older copy named **Marginlight** or **Screen Draw** is still open, quit it first. After installing this build, turn Launch at Login on again if you use it.

## Shortcuts

| Shortcut | Action |
| --- | --- |
| `Control Option D` | Enter or leave drawing mode while Surprint is running. |
| `Escape` | Cancel the current action, or leave drawing mode. |
| `P` / `H` / `A` / `T` / `E` | Pen / highlighter / arrow / text / eraser while drawing. |
| `Control Option H` | Toggle the cursor halo. |
| `Command Z` or right-click | Undo a mark. |
| Middle-click, then drag | Select and move a mark. |
| `Command Shift C` | Clear the annotations. |
| `Command Shift S` | Export the annotations as a PNG. |

## Privacy

No account, no cloud, no screen recording, and no Accessibility permission. Surprint draws on its own layer and exports only the marks. Launch at Login is optional and off until you turn it on.

## Development

Run `swift run ScreenDrawStateTests` for the drawing-state and geometry checks. For an archive or a signed build, open `ScreenDraw.xcodeproj` in Xcode and configure signing for the `ScreenDraw` scheme. The [project report](docs/ScreenDraw-Project-Report.md) covers the architecture and the gestures.
