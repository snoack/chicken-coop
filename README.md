# Chicken Coop

DIY electronics for an automated chicken coop, built around an ESP32 + [ESPHome](https://esphome.io/) + [Home Assistant](https://www.home-assistant.io/):

- Automated door (open/close on a schedule, plus manual push-button control)
- Feed fill level sensing (capacitive sensors)
- Water fill level and temperature sensing

Initially based on [Kip Haynes' automatic chicken coop door](https://kiphaynes.com/?p=566).

## Contents

- [`esphome.yaml`](./esphome.yaml) — ESPHome firmware configuration
- [`chicken-coop.kicad_sch`](./chicken-coop.kicad_sch) — KiCad schematic (rendered version below)
- [`models/`](./models) — OpenSCAD source and rendered 3D models for printed parts
- [`PARTS_LIST.md`](./PARTS_LIST.md) — shopping list of parts used
- [`slides.pdf`](./slides.pdf) — slides from the talk given at Toorcamp 2026

## Schematic

![Chicken coop schematic](./schematic.svg)

## License

Code, schematics, and 3D models (including those embedded in the slides) are licensed under [GPL-3.0](./LICENSE).

Photos and the slide deck itself (excluding the embedded schematics and code snippets) are licensed under [CC-BY-NC-SA-4.0](./LICENSE-CC-BY-NC-SA).
