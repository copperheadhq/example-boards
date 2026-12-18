# BMS C1 v0.3.3

A copy of **BMS C1 v0.3.3** by **Libre Solar**, kept here as a golden board for copperhead's simulations: a design with a published answer that a run can be checked against. It is not offered in the console. The design is its maker's work, published under its own licence. copperhead did not make it and claims nothing in it.

| | |
| --- | --- |
| Made by | Libre Solar |
| Upstream repository | <https://github.com/LibreSolar/bms-c1> |
| Pinned commit | [`b7895e0fe39fa203ef21a05e899bce7c4bfe8ab3`](https://github.com/LibreSolar/bms-c1/tree/b7895e0fe39fa203ef21a05e899bce7c4bfe8ab3/kicad) |
| Folder at that commit | `kicad` |
| Hardware licence | [`CERN-OHL-W-2.0`](https://spdx.org/licenses/CERN-OHL-W-2.0.html) |
| Where the licence is stated | README.md: "The hardware is licensed under the CERN Open Hardware Licence Version 2 - Weakly Reciprocal", and LICENCE |
| Checked against | Libre Solar's test report for this revision ([`testing/v0.3/README.md`](https://github.com/LibreSolar/bms-c1/blob/b06319676421c2397ca1a3820461487fb7ebe89c/testing/v0.3/README.md) at `b063196`, section 5.1): 69 A for 60 minutes on the heat sink at about 18 °C, the FLIR E8 reading the shunt at 45.6 °C |
| Changes | None |

## What is here

- `design/`: the folder `kicad` exactly as it is at commit `b7895e0fe39f` upstream, byte for byte. `scripts/check.sh` proves it still matches.
- `licenses/LICENCE`: the upstream repository's licence file at the same commit, verbatim.
- `licenses/UPSTREAM-README.md`: the upstream repository's README at the same commit, kept for its notices and attribution. The test report was added upstream after this commit, at `b063196`, and is not copied here.

The board is the revision the test report names, older than the console's [BMS C1](../bms-c1/). It is copied as published, a KiCad 6 board (file version 20211014); a run upgrades its own copy with `kicad-cli pcb upgrade` and never this one.

## Using it

Use, change and share this design under CERN-OHL-W-2.0, as its maker allows, and keep the notices in `licenses/` with any copy. For questions about the design, or to report a problem in it, go to the upstream repository: this copy follows the pinned commit and is never edited here.
