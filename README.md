# Chicken Coop

DIY electronics for an automated chicken coop, built around an ESP32 + [ESPHome](https://esphome.io/) + [Home Assistant](https://www.home-assistant.io/):

- Automated door (open/close on a schedule, plus manual push-button control)
- Feed fill level sensing (load cell)
- Water fill level and temperature sensing

Initially based on [Kip Haynes' automatic chicken coop door](https://kiphaynes.com/?p=566).

## Contents

- [`esphome.yaml`](./esphome.yaml) — ESPHome firmware configuration
- [`chicken-coop.kicad_sch`](./chicken-coop.kicad_sch) — KiCad schematic
- [`models/`](./models) — OpenSCAD source and rendered 3D models for printed parts
- [`PARTS_LIST.md`](./PARTS_LIST.md) — shopping list of parts used

## Schematic

![Chicken coop schematic](./schematic.svg)

## License

[GPL-3.0](./LICENSE)
