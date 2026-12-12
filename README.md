# vi-tweaks build

[![CI](https://github.com/Vertixx01/vi-tweaks-build/actions/workflows/ci.yml/badge.svg)](https://github.com/Vertixx01/vi-tweaks-build/actions/workflows/ci.yml)

Patches that turn [VODKA](https://github.com/skuza-oss/vodka) 0.6.1 into a build that works directly with the
[VI Tweaks](https://github.com/Vertixx01/vi-tweaks) app. It is not made or supported by the VODKA project: please do not
report its problems there.

## Why patches and not the whole source

VODKA's tree includes replacement shaders and some code whose own comments say they were made from the game's compiled
files. The GPL covers the program, not somebody else's game, so this repository holds only our changes and
[`build.ps1`](build.ps1) pulls the rest from VODKA itself. Prebuilt archives (`vi-tweaks-build-<tag>-win64.zip`) are
built from those scripts by GitHub Actions and published under **Releases** so users can download them directly from
**VI Tweaks** without installing build tools.

## What the patches add

- Picture controls in the renderer: exposure, contrast, colour, sharpening, and HDR white, peak, roll-off and blacks
- A live link with the app: settings in, frame times and display state out
- Picture options and HDR paper white in `settings.ini` and the F10 menu
- Its own name and data folder, `%LOCALAPPDATA%\vi-tweaks-build`, so it never touches VODKA's saves or caches

The loader and everything about game files are unchanged. No game files are included or fetched.

## Build it

You need Windows, Git, [rustup](https://rustup.rs), Visual Studio's C++ tools and the Windows SDK.

```powershell
.\build.ps1
```

The result is in `src\dist\vi-tweaks-build`. `-Fast` builds quicker, and `-NoBuild` only prepares the source. DLSS, FSR, XeSS
and the other runtimes are not included. `scripts\get-runtimes.ps1` in the output folder, or the Upscaling page in the app,
gets them from their publishers.

## Changing the patches

Commit on the `vi-tweaks` branch in `src`, then:

```powershell
git -C src format-patch --no-signature -o ../patches v0.6.1..vi-tweaks
```

## Licence

GPL-3.0-or-later, as VODKA. See [LICENSE](LICENSE). VODKA is by skuza and contributors.
