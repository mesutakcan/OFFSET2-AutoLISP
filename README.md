# OFFSET2 AutoLISP

[Türkçe](README-TR.md) | [English](README.md)

Offset 2D objects to both sides at once in AutoCAD. Pick an object and get a copy on each side at the same distance.

## Features

* Creates both offsets with a single pick
* Prompts work like the standard `OFFSET` command
* Keeps or erases the source object
* Creates new objects on the source layer or the current layer
* Remembers the distance and options for later use
* Uses the built in `OFFSET` command, no `vla` or `vlax` functions

## Supported objects

LINE, ARC, CIRCLE, ELLIPSE, SPLINE, LWPOLYLINE, 2D POLYLINE, XLINE and RAY

## Requirements

AutoCAD 2015 or later

## Installation

1. Download `Offset2.lsp`.
2. Type `APPLOAD` in AutoCAD and select the file.

To load it automatically, add the file to the Startup Suite in the `APPLOAD` window.

## Usage

Run `OFFSET2` or its short form `O2`.

```
Current settings: Erase source=No  Layer=Source
Specify offset distance or [Erase/Layer] <1.0000>:
Select object <exit>:
```

1. Type a distance, pick two points on the screen, or press Enter to accept the value in angle brackets.
2. Select objects one by one.
3. Press Enter to finish.

| Option | Values | Description |
| --- | --- | --- |
| Erase | Yes / **No** | Erases the source object after offsetting |
| Layer | Current / **Source** | Sets the layer of the new objects |

Bold values are the defaults.

## Notes

* The `Through` option of the standard `OFFSET` command is not available.
* If only one side can be created (for example, the distance is larger than a circle's radius) and `Erase` is `Yes`, the source object is still erased.
* The `Erase` and `Layer` choices also change the settings of the standard `OFFSET` command.
* In crowded areas the pick may snap to a neighboring object. Zoom in before selecting.
* In the rare case where the object's tangent at the pick point is at about 70.7 degrees, the two sides may not be found correctly. Pick another point on the object.

## Author

Mesut Akcan

* Email: makcan@gmail.com
* Blog: https://mesutakcan.blogspot.com
* YouTube: https://www.youtube.com/@mesutakcan
* GitHub: https://github.com/mesutakcan/OFFSET2-AutoLISP
