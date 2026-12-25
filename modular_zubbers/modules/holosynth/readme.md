# Holosynth

Module ID: HOLOSYNTH

Ported from NovaSector's `modular_nova/modules/holosynth` module (original code from Doppler, ported from OculisStation) and adapted to Bubber's synthetic species, mutant bodypart, preference and strip-menu APIs.

## Credits

- **Pink-MB** — original holosynth species concept and implementation in [DopplerShift PR #728](https://github.com/DopplerShift13/DopplerShift/pull/728).
- **SynthTwo** — [IrisStation port of the species #778](https://github.com/IrisSS13/IrisStation/pull/778).
- **Pockets-byte** — OculisStation death, blood and projector changes in [OculisStation PR #53](https://github.com/OculisStation/OculisStation/pull/53).
- **Happyowl93**, **johndoe1995**, and **vinylspiders** — NovaSector port and fixes in [NovaSector PR #7148](https://github.com/NovaSector/NovaSector/pull/7148) and [PR #7391](https://github.com/NovaSector/NovaSector/pull/7391).
- **amsy2** — NovaSector table phasing toggle in [PR #7720](https://github.com/NovaSector/NovaSector/pull/7720).

## Description

Holosynths are synthetic humanoids made of semi-solid soft light. A holosynth is bound to a projector pen: straying too far from the pen, losing the pen, or destroying it disrupts the projection. They are immune to most environmental hazards but take greatly increased brute and burn damage, and they can phase through windows and climb through tables.

## Implementation overview

- **Species (`code/holosynth.dm`)**
  - `/datum/species/synthetic/holosynth` (id `SPECIES_HOLOSYNTH`, trait `TRAIT_HOLOSYNTH`). Inherently robotic, breathless, radiation/toxin immune, heat/cold resistant, fireproof, limb-attachable, and unable to be dismembered or husked. They take 3x incoming brute damage and 5x incoming burn damage.
  - Uses synthetic limbs, with a dedicated `/obj/item/bodypart/chest/synth/holosynth` that stores the weakref to the bound pen, the emissive glow `mutable_appearance` and the scanline effect holder.
  - Per-character look: `holo_color` (color filter), `holo_transparency` (60-100% opacity, floor 60%) and `holo_scanline` (toggle). Preferences seed `dna.features[...]` and the species reapplies its filters. The scanline is an alpha-mask filter fed by the global `/obj/effect/abstract/holo_scanline`; it is refreshed on damage, lying/standing changes and electrocution.
  - Verbs (assigned on species gain, removed on species loss): `holosynth_adjust_transparency` and `holosynth_toggle_scanline`. Both are `GAME_VERB_PROC` verbs added through `ASSIGN_GAME_VERB`.
  - Species lore/description and custom perk entries describe the Android Aptitude, Synth, Translucency and Regenerator traits.

- **Projector pen (`code/holosynth_projector.dm`)**
  - `/obj/item/holosynth_pen`: belt/ear-slot pen with a `GPS` component tagged `HOLOSIGNAL`, `tool_renaming`, a custom `strippable` element for Ctrl+Shift stripping the sealed holosynth, and a `transforming` component toggled via attack-self/secondary action.
  - On creation for a living holosynth, the pen links to its mob with a weakref, leashes the mob at range 9, and adds a `/datum/component/holoray_trail` tinted with the holosynth's color.
  - While transformed ("active"), the mob is sealed inside the pen. Its equipped items are dropped except ID, pockets and jumpsuit; the pen saves the mob's turf as the deployment point. Other players can ctrl-click the pen to set a new saved turf, or Ctrl+Shift-click it to open the mob's strip menu (rooted at the pen's turf).
  - Transforming back places the mob on the saved turf and calls `heal_and_revive()`. Targeting a turf beyond 9 tiles (or on another z-level) is refused, and a deactivation whose saved turf has become out of range is blocked before the toggle and resets the saved turf to the pen's. Transforming when you are the linked mob is blocked.
  - On linked-mob death, items are dropped and the mob is moved into the pen. On destruction, the holosynth receives the `holosynth_dissolving` status effect: a five-second alpha-fade with wibbly filters, then a gib. Deletion of the linked mob qdels the pen.
  - `/datum/component/aura_healing/holosynth`: 1-tile aura around the pen that heals brute/burn/simple damage, clots blood, heals selected organs and slowly resolves holosynth wounds (see below). Requires no line of sight; only affects `TRAIT_HOLOSYNTH`.

- **Wounds (`code/holosynth_wounds.dm`)**
  - `GLOB.holosynth_wound_flavor` maps 14 electrical/slash/pierce, burn, muscle and blunt robotic wound typepaths to holosynth-flavored names, occur messages and undiagnosed names.
  - `update_descriptions` overrides on `/datum/wound/electrical_damage`, `/muscle/robotic`, `/burn/robotic` and `/blunt/robotic` call `apply_holosynth_flavor()` so the initial wound message and scanner text read as holographic.
  - Pen aura: electrical wounds drain intensity (`adjust_intensity(-12 * seconds)` per second). All other flavored wounds accumulate `holo_aura_progress` and are qdel'd after 15 seconds of pen aura exposure. All wounds gain a `holo_aura_progress` var and `holo_aura_tick()` hook.

- **Glass phasing (`code/holopassthrough.dm`)**
  - `/datum/component/glass_passer/holosynth` is a subtype of the core `glass_passer`. Bumping a window starts a `do_after` (3 seconds for directional windows, 6 for full-tile), spawns coloured particles, then drops unkept items and steps the mob through. Unshocked grilles and non-fulltile windows are passable; walls, dense objects, shocked grilles and fulltile windows block. Handcuffs, legcuffs or a leash-limit violation cancel/fail the attempt.
  - Fulltile windows get wibbly filters for 0.5s. The `holosynth_toggle_phase` action toggles whether bumping auto-phases.

- **Table phasing (`code/holosynth_passtable.dm`)**
  - `holosynth_toggle_passtable` action toggles `TRAIT_PASSTABLE` + `TRAIT_IGNORE_ELEVATION` and applies a 1.5x multiplicative slowdown while active. The glass table `check_break()` core path also skips shattering for a holosynth with `TRAIT_PASSTABLE`, so they can cross glass tables without breaking them.

- **Holoray (`code/holoray_trail.dm`)**
  - `/obj/effect/overlay/holoray/holosynth` replaces the base render-step glow with an emissive appearance (the base 96x96 glow has a phantom offset). It also keeps the ray's centering pixel offset out of shuttle-rotation handling, so the beam stays aligned after the shuttle turns. The `holoray_trail` component tracks the pen's carrier, linked mob movement and qdels on linked-mob deletion; right-click while held toggles; examine shows the state.

- **Preferences and UI**
  - `holosynth_prefs.dm` defines `holo_color`, `holo_transparency` and `holo_scanline` preferences, all gated only on the holosynth trait.
  - `tgui/.../character_preferences/bubbers/holosynth.tsx` exports the matching UI features (`FeatureColorInput`, `FeatureSliderInput`, `CheckboxInput`).

## Files

- `modular_zubbers/modules/holosynth/code/holosynth.dm` - species, visual filters, verbs, limb text
- `modular_zubbers/modules/holosynth/code/holosynth_projector.dm` - pen, healing aura, dissolving effect, stripping
- `modular_zubbers/modules/holosynth/code/holosynth_prefs.dm` - preferences
- `modular_zubbers/modules/holosynth/code/holosynth_wounds.dm` - wound flavor + pen heal hook
- `modular_zubbers/modules/holosynth/code/holopassthrough.dm` - glass phasing
- `modular_zubbers/modules/holosynth/code/holosynth_passtable.dm` - table phasing
- `modular_zubbers/modules/holosynth/code/holoray_trail.dm` - pen-to-mob ray
- `modular_zubbers/icons/obj/holosynth_pen.dmi` and `modular_zubbers/icons/effects/scanline_mask.dmi` - pen and scanline mask sprites
- `tgui/packages/tgui/interfaces/PreferencesMenu/preferences/features/character_preferences/bubbers/holosynth.tsx`
- `code/modules/unit_tests/holosynth.dm` - smoke test for species setup, traits, prefs, pens and component cleanup

## Core edits (all marked BUBBER EDIT)

- `code/__DEFINES/~~bubber_defines/species.dm` - `SPECIES_HOLOSYNTH`, `HOLOSYNTH_SCANLINE_FILTER_ID`
- `code/__DEFINES/~~bubber_defines/traits/declarations.dm` - `TRAIT_HOLOSYNTH`
- `code/__DEFINES/~~bubber_defines/colors.dm` - `BLOOD_COLOR_HOLOGEL`
- `code/_globalvars/traits/_traits.dm` + `code/_globalvars/traits/admin_tooling.dm` - register the trait
- `code/__HELPERS/~skyrat_helpers/is_helpers.dm` - `isholosynth()` macro
- `code/game/objects/structures/tables_racks.dm` - glass table shatter exemption for a passing-through holosynth
- `code/datums/components/leash.dm` - z-level-aware range checks and re-checking range when a leashed mob changes z-level
- `code/modules/mob/living/carbon/human/_species.dm` - no-op `preview_icon_after_effects()` hook
- `code/modules/client/preferences/middleware/species.dm` - invoke the preview post-processing hook
- `modular_zubbers/code/modules/examine_tgui/examine_tgui.dm` - hide the scanline filter while snapshotting the examine preview, then refresh it
- `tgstation.dme` - include the new module files
- `config/game_options.txt` - add `ROUNDSTART_RACES holosynth`

## Bubber adaptation notes

- Nova's `/datum/mutant_bodypart` blueprint refactor does not exist in Bubber. The port uses Bubber's list-based `get_default_mutant_bodyparts()` format, raw `MUTANT_SYNTH_*` keys and `list(MUTANT_INDEX_NAME = ..., MUTANT_INDEX_COLOR_LIST = ...)` entries for preview setup.
- Nova's `TRAIT_OXYIMMUNE` does not exist in Bubber; it was dropped from the trait list (the species still has `TRAIT_NOBREATH`).
- `obj_flags_nova = ... | NO_CRYO_FREEZE` has no Bubber equivalent and was dropped.
- `get_species_description()` returns a list, matching Bubber's SpeciesPage (`desc.map(...)`) and examine panel code rather than Nova's string-based UI.
- Bubber's `/datum/strip_menu/New()` takes an extra optional `needs_view` argument; the custom holosynth menu overrides `ui_status` itself and does not rely on it.
- The scanline examine-preview workaround lives in `modular_zubbers`'s examine panel (Bubber's `update_character` hook) instead of Nova's `master_files` examine panel.
- Nova's i18n codemod `LANG()` wrappers were stripped; all English strings are restored (the corresponding English catalog strings were used as the source of truth).
- Not ported: Nova's `species_blacklist` markers on limb augments (plasmaman limbs). Bubber's `/datum/augment_item` has no `species_blacklist` field and its augment validation path differs. If needed later, add a species check to the augment purchase flow and block plasmaman limbs for holosynths.

## Validation

Compiled with BYOND 516.1689 (`dm.exe tgstation.dme`): 0 errors, 3 pre-existing warnings about invoking Dream Maker directly. The `CIBUILDING`/unit-test compile also succeeds with 0 errors; the `holosynth` smoke test is registered for the normal unit-test runner.
