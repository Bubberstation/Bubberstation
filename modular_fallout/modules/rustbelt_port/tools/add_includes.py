"""Insert #include lines for every .dm under modular_fallout into tgstation.dme (sorted, after interface/)."""
import os, re
root = '.'
dme_path = os.path.join(root, 'tgstation.dme')
raw = open(dme_path, 'rb').read().decode('utf-8')
nl = '\r\n' if '\r\n' in raw else '\n'
lines = raw.split(nl)
lines = [l for l in lines if not l.startswith('#include "modular_fallout\\')]
ours = []
for dp, _, fs in os.walk(os.path.join(root, 'modular_fallout')):
    for f in fs:
        if f.endswith('.dm'):
            rel = os.path.relpath(os.path.join(dp, f), root).replace('/', '\\')
            ours.append(f'#include "{rel}"')
ours.sort(key=str.lower)
idx = next(i for i, l in enumerate(lines) if l.startswith('#include "modular_skyrat\\'))
lines[idx:idx] = ours
open(dme_path, 'wb').write(nl.join(lines).encode('utf-8'))
print(len(ours), 'includes, newline', repr(nl))
