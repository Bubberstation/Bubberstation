# Rustbelt port

Makes maps from [Rustbelt-Reclaimers](https://github.com/bigloadsoftware/Rustbelt-Reclaimers)
(`_maps/map_files/Fallout/`) load in this codebase.

## Licensing and attribution

Code ported from Rustbelt-Reclaimers is licensed under AGPLv3, the same as this repository.
Everything under `icons/` is copied unchanged from Rustbelt-Reclaimers, where assets are
licensed under [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) unless
otherwise noted. Credit goes to the Rustbelt-Reclaimers, Coyote Bayou, Fortune13 and Fallout 13
contributors. `icons/` mirrors the source repository's folder layout, so each file's origin is
its path.

## Layout

| Path | What |
|---|---|
| `code/areas.dm` | `/area/f13/...`, hand-written. Wasteland is daylit; nothing needs power. |
| `code/simple_door.dm` | Hand-opened doors, a small rewrite without locks. |
| `code/map_compat.dm` | Old map variables (`req_access_txt`, paper `info`, ...). |
| `code/placeholders.dm` | Map objects that remove themselves until their system is ported. |
| `code/generated/` | **Generated, don't hand-edit.** One definition per type the maps use. |
| `icons/` | Sprites the generated code uses, copied from the source repo. |
| `tools/` | The scripts that produce `code/generated/` and `icons/`. |

## What generated types are

Each is a *look-alike*: the source type's name, description and sprite, with behaviour inherited
from the closest type this codebase already has. A wasteland table is a normal table with the
Rustbelt sprite; a Fallout food item is a plain reagent container. Types /tg/ only renamed are
aliased to the modern type with `parent_type`.

Loot spawners (`/obj/effect/spawner/lootdrop/...`) keep only loot that exists here. Most Fallout
loot (caps, chems, guns, ammo, armor) isn't ported yet, so most spawners currently spawn nothing.

## Regenerating

Needs a Rustbelt-Reclaimers checkout next to this repo, and the bootstrap Python
(`tools/bootstrap/python`). From the repo root, with a scratch folder `SCRATCH`:

```
python modular_fallout/modules/rustbelt_port/tools/srcparse.py ../Rustbelt-Reclaimers fortune13.dme SCRATCH/src_types.json
python modular_fallout/modules/rustbelt_port/tools/srcparse.py . tgstation.dme SCRATCH/our_types.json
python modular_fallout/modules/rustbelt_port/tools/maptypes.py . SCRATCH/missing.tsv
python modular_fallout/modules/rustbelt_port/tools/inventory.py SCRATCH
python modular_fallout/modules/rustbelt_port/tools/generate.py SCRATCH . ../Rustbelt-Reclaimers
python modular_fallout/modules/rustbelt_port/tools/add_includes.py
```

To port another map, drop its `.dmm` in `_maps/map_files/Fallout/` and rerun. Hand-written types
go in `generate.py`'s `HANDWRITTEN` / `ALIASES` lists so the generator leaves them alone.
