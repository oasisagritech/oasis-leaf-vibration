# Leaf Vibration: 3D-printable parts

Actuator cradle and support arm. The stand carries the actuator weight so the leaf feels only the contact tip. Nominal 25 mm exciter.

**Status:** CAD available: drafted in OpenSCAD and rendered to STL. Not sliced, printed or fit-checked.

Source: `leaf-vibration.scad` (OpenSCAD 2021.01 or later). Board and sensor sizes are nominal: measure yours and edit the source before printing.

| File | Size X × Y × Z (mm) | Solid volume, before (cm³) | Revision 3 (cm³) | Saved |
|---|---|---|---|---|
| `stl/cradle.stl` | 60.5 × 33 × 14 | 11.4 | 9.7 | 16% |
| `stl/contact-tip.stl` | 8 × 8 × 11.9 | 0.2 | 0.2 | 1% |
| `stl/arm.stl` | 106 × 20 × 14 | 13.3 | 11.3 | 15% |
| **All** | | 25.0 | 21.1 | 15% |

**Revision 3 (2026-12-18):** The exciter cradle has a slim, filleted neck to a rounded bolt boss; the support bar is a diamond truss with rounded top edges and end; the contact tip has a chamfered base. Hole sizes and positions, seats, fits and overall sizes are unchanged; checked with `parts_check.json` (OasisAgritech parts checker). Solid volume is the plastic in a fully solid part; real prints use less with infill.

## Printing

- Stage 1, bench and demo: PLA+, indoors only. It softens at about 55–60 °C: never outdoors or in a barn, and never left in a parked vehicle or closed trunk in a warm climate.
- Stage 2, field trial, once the geometry is settled: ASA for sun and barns, or PETG for shade. Set `material_profile` to `ASA_FIELD` or `PETG_FIELD` and export again; the STL files are `PLA_BENCH`.
- Guide: https://oasisagritech.org/designs/print-guide/

3D view: https://oasisagritech.org/designs/leaf-vibration/

Licence: CERN-OHL-P-2.0 (hardware).
