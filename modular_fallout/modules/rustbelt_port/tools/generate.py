"""Generate modular_fallout definitions for map types that exist in Rustbelt-Reclaimers but not here.

Usage: generate.py <scratch> <our_root> <src_root>
Writes modular_fallout/modules/rustbelt_port/code/generated/*.dm and copies the icons they use.
"""
import json, os, re, sys, shutil, glob, collections

S, OUR, SRC = sys.argv[1], sys.argv[2], sys.argv[3]
PORT = 'modular_fallout/modules/rustbelt_port'
src = json.load(open(S + '/src_types.json'))
ours = json.load(open(S + '/our_types.json'))
need = json.load(open(S + '/need.json'))

# ---------------------------------------------------------------- defines we have
our_defines = set()
for f in glob.glob(os.path.join(OUR, 'code/__DEFINES/**/*.dm'), recursive=True) + \
         glob.glob(os.path.join(OUR, 'modular_*/**/_defines*.dm'), recursive=True) + \
         glob.glob(os.path.join(OUR, 'code/**/*.dm'), recursive=True):
    for m in re.finditer(r'^#define\s+([A-Za-z_][A-Za-z0-9_]*)', open(f, encoding='utf-8', errors='replace').read(), re.M):
        our_defines.add(m.group(1))
ALLOWED_IDENT = {'TRUE', 'FALSE', 'null', 'NONE', 'NORTH', 'SOUTH', 'EAST', 'WEST',
                 'NORTHEAST', 'NORTHWEST', 'SOUTHEAST', 'SOUTHWEST', 'SECONDS', 'MINUTES'}

# ---------------------------------------------------------------- hand-handled types
HANDWRITTEN_PREFIXES = ('/area/', '/obj/effect/spawner/lootdrop')
HANDWRITTEN = {'/area', '/obj/structure/simple_door'}
# icons the handwritten code points at
EXTRA_ICONS = ["'icons/turf/areas.dmi'", "'icons/fallout/structures/doors.dmi'"]

# Paths /tg/ renamed since the source forked: alias the old path onto the modern type.
ALIASES = {
    '/turf/open/transparent/openspace': '/turf/open/openspace',
    '/obj/item/stack/sheet/metal': '/obj/item/stack/sheet/iron',
    '/obj/item/stack/sheet/metal/fifty': '/obj/item/stack/sheet/iron/fifty',
    '/obj/item/reagent_containers/glass/beaker': '/obj/item/reagent_containers/cup/beaker',
    '/obj/item/reagent_containers/glass/beaker/large': '/obj/item/reagent_containers/cup/beaker/large',
    '/obj/item/reagent_containers/glass/bucket': '/obj/item/reagent_containers/cup/bucket',
    '/obj/item/reagent_containers/food/drinks/drinkingglass': '/obj/item/reagent_containers/cup/glass/drinkingglass',
    '/obj/item/reagent_containers/food/drinks/drinkingglass/shotglass': '/obj/item/reagent_containers/cup/glass/drinkingglass/shotglass',
    '/obj/item/reagent_containers/food/drinks/mug': '/obj/item/reagent_containers/cup/glass/mug',
    '/obj/item/reagent_containers/food/condiment/saltshaker': '/obj/item/reagent_containers/condiment/saltshaker',
    '/obj/item/reagent_containers/food/condiment/peppermill': '/obj/item/reagent_containers/condiment/peppermill',
    '/obj/item/reagent_containers/food/snacks/badrecipe': '/obj/item/food/badrecipe',
    '/obj/item/kitchen/knife': '/obj/item/knife/kitchen',
    '/obj/item/kitchen/knife/butcher': '/obj/item/knife/butcher',
    '/obj/item/twohanded/fireaxe': '/obj/item/fireaxe',
    '/obj/item/twohanded/chainsaw': '/obj/item/chainsaw',
    '/obj/item/candle': '/obj/item/flashlight/flare/candle',
    '/obj/item/gloves/color/latex': '/obj/item/clothing/gloves/latex',
    '/obj/item/clothing/gloves/color/latex': '/obj/item/clothing/gloves/latex',
    '/obj/item/reagent_containers/glass/bottle/carbon': '/obj/item/reagent_containers/cup/bottle/carbon',
    '/obj/item/reagent_containers/glass/bottle/charcoal': '/obj/item/reagent_containers/cup/bottle/multiver',
    '/obj/item/reagent_containers/glass/bottle/ethanol': '/obj/item/reagent_containers/cup/bottle/ethanol',
    '/obj/item/reagent_containers/glass/bottle/chlorine': '/obj/item/reagent_containers/cup/bottle/chlorine',
    '/obj/item/reagent_containers/glass/bottle/potassium': '/obj/item/reagent_containers/cup/bottle/potassium',
    '/obj/item/reagent_containers/glass/bottle/radium': '/obj/item/reagent_containers/cup/bottle/radium',
    '/obj/item/reagent_containers/glass/bottle/sodium': '/obj/item/reagent_containers/cup/bottle/sodium',
    '/obj/item/reagent_containers/glass/bottle/sacid': '/obj/item/reagent_containers/cup/bottle/sacid',
    '/obj/item/card/id/captains_spare': '/obj/item/card/id/advanced/gold/captains_spare',
    '/obj/machinery/atmospherics/components/unary/tank/toxins': '/obj/machinery/atmospherics/components/tank/plasma',
    '/obj/machinery/atmospherics/components/unary/tank/carbon_dioxide': '/obj/machinery/atmospherics/components/tank/carbon_dioxide',
    '/obj/machinery/atmospherics/components/unary/tank/nitrous': '/obj/machinery/atmospherics/components/tank/nitrous',
    '/obj/machinery/atmospherics/components/unary/tank/oxygen': '/obj/machinery/atmospherics/components/tank/oxygen',
    '/obj/machinery/atmospherics/components/unary/tank/water_vapor': '/obj/machinery/atmospherics/components/tank/water_vapor',
    '/obj/structure/closet/firecloset/full': '/obj/structure/closet/firecloset',
    '/obj/machinery/door/window/brigdoor/right/directional/south': '/obj/machinery/door/window/brigdoor/right/directional/south',
}
# keep only aliases whose target really exists here
bad_alias = {k: v for k, v in ALIASES.items() if v not in ours}
for k in bad_alias:
    del ALIASES[k]

# ---------------------------------------------------------------- helpers
def src_chain(p):
    parts = p.strip('/').split('/')
    return ['/' + '/'.join(parts[:i]) for i in range(len(parts), 0, -1)]

def src_effective(p, var):
    for a in src_chain(p):
        v = src.get(a, {}).get('vars', {}).get(var)
        if v is not None:
            return v, a
    return None, None

def our_nearest(p):
    for a in src_chain(p)[1:]:
        if a in ours:
            return a
    return None

copied_icons = {}
def port_icon(value):
    """'icons/x.dmi' in the source -> copy into our tree, return new literal or None."""
    m = re.fullmatch(r"'([^']+\.dmi)'", value.strip())
    if not m:
        return None
    rel = m.group(1)
    srcfile = os.path.join(SRC, rel)
    if not os.path.isfile(srcfile):
        return None
    dest_rel = f'{PORT}/icons/{rel}'
    if rel not in copied_icons:
        dest = os.path.join(OUR, dest_rel)
        os.makedirs(os.path.dirname(dest), exist_ok=True)
        shutil.copyfile(srcfile, dest)
        copied_icons[rel] = dest_rel
    return f"'{dest_rel}'"

def idents_ok(value):
    for tok in re.findall(r'(?<![\w/\'".])([A-Za-z_][A-Za-z0-9_]*)', re.sub(r'"[^"]*"|\'[^\']*\'', '', value)):
        if tok in ALLOWED_IDENT:
            continue
        if tok.isupper() or '_' in tok and tok.upper() == tok:
            if tok not in our_defines:
                return False
        else:
            return False  # some other identifier / proc call
    return True

def convert_groups(value):
    m = re.fullmatch(r'list\((.*)\)', value.strip())
    if not m:
        return value if idents_ok(value) else None
    items = [x.strip() for x in m.group(1).split(',') if x.strip()]
    keep = []
    for it in items:
        if it in our_defines:
            keep.append(it)
        elif 'WALL' in it:
            keep.append('SMOOTH_GROUP_WALLS')
    keep = list(dict.fromkeys(keep))
    return ' + '.join(keep) if keep else None

SIMPLE_VARS = ['name', 'desc', 'icon_state', 'base_icon_state', 'color', 'alpha', 'density', 'opacity',
               'anchored', 'layer', 'dir', 'pixel_x', 'pixel_y', 'max_integrity', 'light_range',
               'light_power', 'light_color', 'w_class', 'force', 'throwforce', 'resistance_flags',
               'icon_living', 'icon_dead', 'gender']
TURF_VARS = ['slowdown', 'footstep', 'barefootstep', 'clawfootstep', 'heavyfootstep']
ICON_VARS = {'icon': 'icon', 'lefthand_file': 'lefthand_file', 'righthand_file': 'righthand_file',
             'mob_overlay_icon': 'worn_icon', 'inhand_icon_state': 'inhand_icon_state'}

LAYER_RENAMES = {'TURF_LAYER': 'ABOVE_OPEN_TURF_LAYER'}

def fmt_value(var, value):
    value = value.strip()
    if var == 'layer':
        for old, new in LAYER_RENAMES.items():
            value = re.sub(r'\b' + old + r'\b', new, value)
    if value.startswith('"'):
        # only whole, single-line strings without embedded expressions
        if '[' in value or not re.fullmatch(r'"(?:[^"\\]|\\.)*"', value) or value.endswith('\\"'):
            return None
        return value
    if value.startswith("'"):
        return None
    if re.fullmatch(r'-?[0-9.]+', value):
        return value
    if value.startswith('list(') or value.startswith('/'):
        return None
    return value if idents_ok(value) else None

# ---------------------------------------------------------------- loot lists (multi-line)
def read_block_var(p, var):
    """Return the full (possibly multi-line) value of var in type p's source block."""
    info = src.get(p)
    if not info:
        return None
    text = open(os.path.join(SRC, info['file']), encoding='utf-8', errors='replace').read()
    m = re.search(r'^' + re.escape(p) + r'\s*$', text, re.M)
    if not m:
        return None
    rest = text[m.end():]
    end = re.search(r'^\S', rest, re.M)
    block = rest[:end.start()] if end else rest
    vm = re.search(r'^\t' + var + r'\s*=\s*', block, re.M)
    if not vm:
        return None
    s = block[vm.end():]
    depth = 0; out = []
    for ch in s:
        out.append(ch)
        if ch == '(':
            depth += 1
        elif ch == ')':
            depth -= 1
            if depth == 0:
                break
        elif ch == '\n' and depth == 0:
            break
    return ''.join(out)

def parse_loot(value):
    if not value:
        return []
    value = re.sub(r'//[^\n]*', '', value)
    entries = []
    for m in re.finditer(r'(/[A-Za-z0-9_/]+)\s*(?:=\s*([0-9.]+))?', value):
        entries.append((m.group(1).rstrip('/'), m.group(2) or '1'))
    return entries

# ---------------------------------------------------------------- generate
generated = set()
blocks = collections.defaultdict(list)

def category(p):
    if p.startswith('/turf'): return 'turfs'
    if p.startswith('/obj/effect/spawner'): return 'spawners'
    if p.startswith('/obj/effect'): return 'effects'
    if p.startswith('/obj/structure'): return 'structures'
    if p.startswith('/obj/machinery'): return 'machinery'
    if p.startswith('/obj/item'): return 'items'
    if p.startswith('/mob'): return 'mobs'
    return 'misc'

def emit(p):
    lines = [p]
    if p in ALIASES:
        lines.append(f'\tparent_type = {ALIASES[p]}')
        return lines
    info = src.get(p, {'vars': {}})
    own = info.get('vars', {})
    is_turf = p.startswith('/turf')
    # icon + icon_state: resolve through the source chain so we never fall back to one of OUR sprites
    for var in ('icon', 'icon_state'):
        v, where = src_effective(p, var)
        if v is None:
            continue
        if var != 'icon' and var not in own and (where is None or where not in ours):
            continue  # inherited from a generated ancestor, fine
        if var == 'icon':
            if var not in own and where is not None and where not in ours and where in need:
                continue  # generated ancestor already sets it
            nv = port_icon(v)
        else:
            nv = fmt_value(var, v)
        if nv:
            lines.append(f'\t{var} = {nv}')
    extra = TURF_VARS if is_turf else []
    if p.startswith('/obj/structure/simple_door/'):
        extra = ['door_type', 'base_opacity']
    for var in SIMPLE_VARS + extra:
        if var in ('icon_state',) or var not in own:
            continue
        nv = fmt_value(var, own[var])
        if nv is not None:
            lines.append(f'\t{var} = {nv}')
    for svar, ovar in ICON_VARS.items():
        if svar == 'icon' or svar not in own:
            continue
        nv = port_icon(own[svar]) if own[svar].strip().startswith("'") else fmt_value(svar, own[svar])
        if nv:
            lines.append(f'\t{ovar} = {nv}')
    # smoothing: keep bitmask smoothing, switch anything else off so we never smooth with the wrong sprite layout
    flags, _ = src_effective(p, 'smoothing_flags')
    if flags and 'SMOOTH_BITMASK' in flags:
        if 'smoothing_flags' in own:
            lines.append('\tsmoothing_flags = SMOOTH_BITMASK')
        for var in ('smoothing_groups', 'canSmoothWith'):
            if var in own:
                g = convert_groups(own[var])
                lines.append(f'\t{var} = {g if g else "null"}')
    elif p.startswith(('/turf/closed', '/obj/structure/table', '/obj/structure/window', '/obj/structure/fence',
                       '/obj/structure/railing', '/turf/open/floor/carpet', '/obj/structure/barricade')):
        lines += ['\tsmoothing_flags = NONE', '\tsmoothing_groups = null', '\tcanSmoothWith = null']
    return lines

for icon in EXTRA_ICONS:
    port_icon(icon)
for p in sorted(need):
    if p in HANDWRITTEN or p.startswith(HANDWRITTEN_PREFIXES):
        continue
    blocks[category(p)].append('\n'.join(emit(p)))
    generated.add(p)

# loot spawners: /obj/effect/spawner/lootdrop -> our random spawner, loot filtered to what exists
exists = lambda t: t in ours or t in generated or t in ALIASES
spawner_lines = ['/obj/effect/spawner/lootdrop', '\tparent_type = /obj/effect/spawner/random', "\ticon = 'icons/effects/random_spawners.dmi'", '\ticon_state = "loot"']
dropped = collections.Counter()
for p in sorted(n for n in need if n.startswith('/obj/effect/spawner/lootdrop/')):
    loot = parse_loot(read_block_var(p, 'loot'))
    keep = [(t, w) for t, w in loot if exists(t) or (t.startswith('/obj/effect/spawner/lootdrop') and t in need)]
    for t, w in loot:
        if (t, w) not in keep:
            dropped[t] += 1
    spawner_lines.append('')
    spawner_lines.append(p)
    lc = src.get(p, {}).get('vars', {}).get('lootcount')
    if lc and re.fullmatch(r'[0-9]+', lc):
        spawner_lines.append(f'\tspawn_loot_count = {lc}')
    if keep:
        spawner_lines.append('\tloot = list(\n' + ',\n'.join(f'\t\t{t} = {w}' for t, w in keep) + ',\n\t)')
    else:
        spawner_lines.append(f'\tloot = list() // TODO: none of its {len(loot)} loot types are ported yet')

outdir = os.path.join(OUR, PORT, 'code/generated')
os.makedirs(outdir, exist_ok=True)
for old in glob.glob(outdir + '/*.dm'):
    os.remove(old)
HEADER = '// AUTOGENERATED from Rustbelt-Reclaimers (AGPLv3) by a port script. Hand edits may be overwritten.\n\n'
for cat, bl in blocks.items():
    open(os.path.join(outdir, f'{cat}.dm'), 'w', newline='\n').write(HEADER + '\n\n'.join(bl) + '\n')
open(os.path.join(outdir, 'lootdrop_spawners.dm'), 'w', newline='\n').write(HEADER + '\n'.join(spawner_lines) + '\n')

print('generated types:', len(generated), {k: len(v) for k, v in blocks.items()})
print('icons copied:', len(copied_icons))
print('aliases dropped (target missing):', bad_alias)
print('loot types not ported (top):', dropped.most_common(15), 'unique', len(dropped))
