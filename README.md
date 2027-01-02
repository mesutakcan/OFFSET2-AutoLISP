# OFFSET2 AutoLISP

![Version](https://img.shields.io/badge/version-1.1-blue)
![AutoCAD](https://img.shields.io/badge/AutoCAD-2015%2B-red)
![Language](https://img.shields.io/badge/language-AutoLISP-green)

[Türkçe](README-TR.md)

Offset 2D objects to both sides at once in AutoCAD. Pick an object and get a copy on each side at the same distance.

## Features

* Creates both offsets with a single pick
* Keeps asking for objects until you exit
* Changes the distance and options without restarting the command
* Keeps or erases the source object
* Creates new objects on the source layer or the current layer
* Undoes the whole session with a single `U`, like the standard `OFFSET` command
* Remembers the distance and options for later use
* Uses the built in `OFFSET` command, no `vla` or `vlax` functions

## Supported objects

LINE, ARC, CIRCLE, ELLIPSE, SPLINE, LWPOLYLINE, 2D POLYLINE, XLINE and RAY

3D polylines, meshes, objects on locked layers and objects not parallel to the current UCS are not processed.

## Requirements

AutoCAD 2015 or later. Tested on AutoCAD 2024 (English).

## Installation

1. Download `Offset2.lsp`.
2. Type `APPLOAD` in AutoCAD and select the file.

To load it automatically, add the file to the Startup Suite in the `APPLOAD` window.

## Usage

Run `OFFSET2` or its short form `O2`.

```
Current settings: Erase source=No  Layer=Source
Specify offset distance or [Erase/Layer] <1.0000>:
Select object or [Distance/Exit] <exit>:
```

1. Type a distance, pick two points on the screen, or press Enter to accept the value in angle brackets.
2. Select objects one by one. Each one is offset to both sides immediately.
3. To use another distance, choose `Distance`. The new value applies to the following objects only.
4. Press Enter or choose `Exit` to finish.

| Option | Values | Description |
| --- | --- | --- |
| Erase | Yes / **No** | Erases the source object after offsetting |
| Layer | Current / **Source** | Sets the layer of the new objects |
| Distance | | Returns to the distance prompt, where `Erase` and `Layer` can also be changed |
| Exit | | Ends the command |

Bold values are the defaults.

## Notes

* The `Through` option of the standard `OFFSET` command is not available.
* If only one side can be created (for example, the distance is larger than a circle's radius) and `Erase` is `Yes`, the source object is still erased.
* The distance and `Layer` choice also change the settings of the standard `OFFSET` command. Its `Erase` setting is always left as `No`, whatever you choose in `OFFSET2`.
* In crowded areas the pick may snap to a neighboring object. Zoom in before selecting.
* Zoom and pan operations made after the first offset, while the command is still running, are also undone by `U`.

## History

### v1.1 (02/01/2027)

* Added the `Distance` option to change the value without restarting the command
* Added the `Exit` option; a click on empty space no longer ends the command
* A single `U` now undoes the whole session
* 3D polylines, meshes and objects on locked layers are filtered before offsetting
* A rejected object no longer leaves the `OFFSET` command waiting
* Fixed wrong sides on objects running at about 70.7 degrees

### v1.0 (29/12/2026)

* Initial release

## Author

Mesut Akcan

* Email: makcan@gmail.com
* Blog: https://mesutakcan.blogspot.com
* YouTube: https://www.youtube.com/@mesutakcan
* GitHub: https://github.com/mesutakcan/OFFSET2-AutoLISP
