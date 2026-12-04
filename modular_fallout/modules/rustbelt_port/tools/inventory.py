import json, sys, collections
S = sys.argv[1]
src = json.load(open(S + '/src_types.json'))
ours = json.load(open(S + '/our_types.json'))
missing = [l.split('\t') for l in open(S + '/missing.tsv').read().strip().split('\n')]
missing = {p: int(c) for c, p in missing}

def ancestors(p):
    parts = p.strip('/').split('/')
    return ['/' + '/'.join(parts[:i]) for i in range(len(parts), 0, -1)]

need = {}  # every type that must be defined (missing + missing ancestors)
for p in missing:
    for a in ancestors(p):
        if a in ours:
            break
        need.setdefault(a, 0)
        need[a] += missing.get(p, 0) if a == p else 0
not_in_src = [p for p in need if p not in src]
print('types to define (incl. ancestors):', len(need), '| not found in source:', len(not_in_src))
for p in sorted(not_in_src)[:40]:
    print('  NOT IN SOURCE', p, missing.get(p, 0))

# what vars appear in these definitions
varcount = collections.Counter()
for p in need:
    for v in src.get(p, {}).get('vars', {}):
        varcount[v] += 1
print('vars used:', varcount.most_common(80))

# category of nearest existing ancestor
cat = collections.Counter()
for p, c in missing.items():
    for a in ancestors(p)[1:]:
        if a in ours:
            cat[a] += c
            break
print('nearest existing ancestors:')
for a, c in cat.most_common(50):
    print(' ', c, a)
json.dump(sorted(need), open(S + '/need.json', 'w'))
