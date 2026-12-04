import re, sys, os, glob, collections

root = sys.argv[1]
maps = glob.glob(os.path.join(root, '_maps/map_files/Fallout/*.dmm'))
used = collections.Counter()
for m in maps:
    text = open(m, encoding='utf-8', errors='replace').read()
    for p in re.findall(r'(?<![A-Za-z0-9_"\'])(/(?:turf|area|obj|mob)/[A-Za-z0-9_/]*)', text):
        used[p.rstrip('/')] += 1

defined = set()
for d in ['code', 'modular_skyrat', 'modular_zubbers', 'modular_fallout', '_maps']:
    for f in glob.glob(os.path.join(root, d, '**/*.dm'), recursive=True):
        if 'rustbelt_port' in f:
            continue  # the port's own output doesn't count as existing code
        stack = []
        for line in open(f, encoding='utf-8', errors='replace'):
            line = line.rstrip('\r\n')
            m = re.match(r'^(\t*)(/?[A-Za-z_][A-Za-z0-9_/]*)\s*(?://.*)?$', line)
            if not m:
                continue
            ind = len(m.group(1)); p = m.group(2)
            parts = p.split('/')
            if 'proc' in parts or 'verb' in parts or 'var' in parts:
                continue
            if ind == 0:
                if not p.startswith('/'):
                    p = '/' + p
                stack = [p]; defined.add(p)
            elif stack and ind <= len(stack):
                stack = stack[:ind]
                full = stack[-1] + '/' + p.lstrip('/')
                stack.append(full); defined.add(full)

missing = {p: c for p, c in used.items() if p not in defined and p.count('/') > 1}
print('unique types used', len(used), '| missing', len(missing),
      '| missing placements', sum(missing.values()), 'of', sum(used.values()))
roots = collections.Counter()
for p, c in missing.items():
    roots['/'.join(p.split('/')[:4])] += c
for r, c in roots.most_common(45):
    print(c, r)
with open(sys.argv[2], 'w') as out:
    out.write('\n'.join(f'{c}\t{p}' for p, c in sorted(missing.items(), key=lambda x: -x[1])))
