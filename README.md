# example-boards

Published open-hardware KiCad designs, kept for two uses:

- **Example boards** that the [copperhead](https://copperhead.sh) console offers on its start board, so someone without a design of their own can try importing and verifying one.
- **Golden boards** for copperhead's simulations: designs with a published answer (a datasheet figure, an application note's measurement, a test report) that a thermal or other simulation run is checked against. The console does not offer these.

Every design here was made by someone else and is copied without changes from the maker's own repository, at a pinned commit, under the maker's licence. copperhead did not make these boards and claims nothing in them. The copy exists so the console and the simulation runs read from a repository copperhead controls: if an upstream repository is renamed, made private, deleted or rewritten, the examples and the golden runs keep working.

## Example boards

| Board | Made by | Sector | Hardware licence | Upstream at the pinned commit |
| --- | --- | --- | --- | --- |
| [OpenEVSE Plus v6.5.1](openevse-plus/) | OpenEVSE | EV charging | `CC-BY-SA-3.0` | [`OpenEVSE/OpenEVSE_PLUS@36abfe2`](https://github.com/OpenEVSE/OpenEVSE_PLUS/tree/36abfe2cfb95c7b80b22b3f91f8e871537d80b83/OpenEVSE_PLUS_v6.5.1_6Layer) |
| [moteus x1](moteus-x1/) | mjbots | Motor control | `Apache-2.0` | [`mjbots/moteus@b5d5a42`](https://github.com/mjbots/moteus/tree/b5d5a423aafc0d4119971c9a73a152c161e7e44f/hw/x1) |
| [BMS C1](bms-c1/) | Libre Solar | Energy storage | `CERN-OHL-W-2.0` | [`LibreSolar/bms-c1@0ca0970`](https://github.com/LibreSolar/bms-c1/tree/0ca09706f49906bdc73f6ccf99635de349d47474/kicad) |
| [HealthyPi Move](healthypi-move/) | Protocentral | Health wearables | `CERN-OHL-P-2.0` | [`Protocentral/healthypi-move-hw@1864017`](https://github.com/Protocentral/healthypi-move-hw/tree/1864017a040fb10afd193c221fbaeccfdec975e9/pcbs/main%20board/kicad_pc_healthypi_move_nRF5340_v12) |
| [HackRF One](hackrf-one/) | Great Scott Gadgets | Radio | `CERN-OHL-P-2.0` | [`greatscottgadgets/hackrf@468c5d9`](https://github.com/greatscottgadgets/hackrf/tree/468c5d93b66032c892c95bbf9ff15ff1b803e84f/hardware/hackrf-one) |
| [ESP32-C3-DevKit-Lipo](esp32-c3-devkit-lipo/) | Olimex | IoT | `CERN-OHL-S-2.0` | [`OLIMEX/ESP32-C3-DevKit-Lipo@5d93e79`](https://github.com/OLIMEX/ESP32-C3-DevKit-Lipo/tree/5d93e79d46cf3b05782d9fe0f95a8a2e1ca6abbe/HARDWARE/ESP32-C3-DevKit-Lipo_Rev_D) |

The licence shown is the one the maker states for the **hardware**. Where a repository also carries a software licence (HackRF One's GPL-2.0 `COPYING`, HealthyPi Move's MIT `LICENSE`, Olimex's GPL-3.0 `LICENSE`), that file is kept in the board's `licenses/` but does not cover the design. Each board's README quotes where its licence is stated.

## Golden boards

| Board | Made by | Checked against | Hardware licence | Upstream at the pinned commit |
| --- | --- | --- | --- | --- |
| [LM1117 TO-252 copper-area study](kitherm-lm1117-to252/) | Samer Aldhaher (KiTherm) | LM1117 datasheet: TO-252 θJA against copper area | `GPL-3.0-or-later` | [`samerps/KiTherm@c986380`](https://github.com/samerps/KiTherm/tree/c986380b16ad3216c14c4fa6d2ccd323e8457038/case_studies/lm1117_to252) |
| [Infineon ThinPAK 8x8 via study](kitherm-thinpak8x8/) | Samer Aldhaher (KiTherm) | Infineon AN_201708_PL52_023 | `GPL-3.0-or-later` | [`samerps/KiTherm@c986380`](https://github.com/samerps/KiTherm/tree/c986380b16ad3216c14c4fa6d2ccd323e8457038/case_studies/infineon_thinpak8x8) |
| [Nexperia AN50019 LFPAK study](kitherm-nexperia-an50019/) | Samer Aldhaher (KiTherm) | Nexperia AN50019 | `GPL-3.0-or-later` | [`samerps/KiTherm@c986380`](https://github.com/samerps/KiTherm/tree/c986380b16ad3216c14c4fa6d2ccd323e8457038/case_studies/nexperia_an50019) |
| [GaN Systems GN005 thermal-via study](kitherm-gn005-gs66508p/) | Samer Aldhaher (KiTherm) | GaN Systems GN005 | `GPL-3.0-or-later` | [`samerps/KiTherm@c986380`](https://github.com/samerps/KiTherm/tree/c986380b16ad3216c14c4fa6d2ccd323e8457038/case_studies/gn005_gs66508p) |
| [TI AN-1520 HTSSOP study](kitherm-ti-an1520-htssop/) | Samer Aldhaher (KiTherm) | TI AN-1520 (SNVA183B) | `GPL-3.0-or-later` | [`samerps/KiTherm@c986380`](https://github.com/samerps/KiTherm/tree/c986380b16ad3216c14c4fa6d2ccd323e8457038/case_studies/ti_an1520_htssop) |
| [KiTherm buck DC-DC](kitherm-buck-dcdc/) | Samer Aldhaher (KiTherm) | KiTherm's published rise, 55 K | `GPL-3.0-or-later` | [`samerps/KiTherm@c986380`](https://github.com/samerps/KiTherm/tree/c986380b16ad3216c14c4fa6d2ccd323e8457038/examples/buck_dcdc) |
| [KiTherm MHz inverter](kitherm-mhz-inverter/) | Samer Aldhaher (KiTherm) | KiTherm's published rise, 45 K | `GPL-3.0-or-later` | [`samerps/KiTherm@c986380`](https://github.com/samerps/KiTherm/tree/c986380b16ad3216c14c4fa6d2ccd323e8457038/examples/mhz_inverter) |
| [BMS C1 v0.3.3](bms-c1-v0.3.3/) | Libre Solar | Its v0.3 test report: 69 A, shunt at 45.6 °C | `CERN-OHL-W-2.0` | [`LibreSolar/bms-c1@b7895e0`](https://github.com/LibreSolar/bms-c1/tree/b7895e0fe39fa203ef21a05e899bce7c4bfe8ab3/kicad) |

KiTherm's case-study boards are drawn by KiTherm from the vendors' published figures and tables; no vendor design files are in them. Some embed KiCad library 3D models and footprints (CC-BY-SA-4.0 with the KiCad library exception), and the buck DC-DC board embeds its parts' manufacturers' models. KiTherm's `THIRD_PARTY.md`, kept in each board's `licenses/`, says which. Each case study's `reference.json` holds the published numbers a run is checked against.

## Layout

```
sources.json          every board: id, name, maker, upstream, commit, folder, licence, use
scripts/mirror.sh     rebuilds a board's design/ from sources.json
scripts/check.sh      proves every design/ is byte-identical to upstream
<id>/README.md        where the board came from, who made it, its licence
<id>/licenses/        the upstream licence files and README, verbatim
<id>/design/          the upstream folder at the pinned commit, unchanged
```

`design/` holds only the maker's files. Nothing copperhead writes goes inside it, so what the console imports and a simulation reads is exactly what the maker published. The licences and notices sit beside it, in `<id>/licenses/`.

The one difference git forces is that an empty folder cannot be stored. BMS C1's `kicad/` has three git submodules (`espressif-libraries`, `libresolar-footprints`, `libresolar-symbols`), which GitHub's archive gives as empty folders. They are absent here. The console imports files only, so the import is the same either way. When the mirror was made, the import plan of every board (files, paths, sizes and chosen project) was checked to be identical whether read from upstream or from here.

## How the console uses this

The console's catalogue (`lib/imports/examples.ts` in copperhead-cloud) links each example to one folder in this repository, pinned to a full commit of this repository:

```
https://github.com/copperheadhq/example-boards/tree/<this repo's commit>/<id>/design
```

An example's Import fills the import form with that link, and nothing is fetched until the person presses Import and open. The console then downloads GitHub's archive of that commit and imports the folder, as it does for any public link. Because the link names a commit, a later push to this repository changes no example until the catalogue's pin is moved.

## Changing the boards

Requires `bash`, `curl`, `jq` and `unzip`.

**Add a board.**
1. Add its entry to `sources.json`, with a full 40-character commit, the folder holding its board, and `use`: `console` for an example board, `simulation` for a golden board. The `hardwareLicence` must be the licence the maker states for the hardware, as an SPDX id, and `licenceSource` must quote where it is stated.
2. Run `scripts/mirror.sh <id>`.
3. Create `<id>/licenses/` with the upstream licence files and README, copied verbatim. If the repository only names its hardware licence, add that licence's text from the [SPDX licence list](https://github.com/spdx/license-list-data/tree/main/text).
4. Write `<id>/README.md` following an existing one.
5. Add a row to the table for its use above.
6. Run `scripts/check.sh`.

**Move a board to a newer upstream commit.**
1. Change its `commit` (and `path`, if the folder moved) in `sources.json`.
2. Run `scripts/mirror.sh <id>`.
3. Refresh its `licenses/` from the new commit, and check the licence statement has not changed.
4. Update its README and the table, then run `scripts/check.sh`.

**Remove a board.** Delete its folder, its `sources.json` entry and its row.

Every change is a commit, and it reaches no one until copperhead-cloud's catalogue is pinned to it. When you move that pin, run the new link through the console's import path, as the catalogue's header comment describes.

Never edit a file under `design/` by hand. A fix to a design belongs upstream; once it lands there, move the pin.

## Takedown

If you made one of these boards and want it removed, or think its licence or attribution is wrong, open an issue here. We will act on it promptly.
