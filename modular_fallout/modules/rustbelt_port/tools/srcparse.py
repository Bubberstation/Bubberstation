"""Parse a DM codebase (files included by its .dme) into a table of type -> var assignments.
Only handles the common layout: indentation-nested type blocks with `var = value` lines.
Proc bodies are skipped."""
import re, os, json, sys

def dme_files(root, dme):
    out = []
    for line in open(os.path.join(root, dme), encoding='utf-8', errors='replace'):
        m = re.match(r'#include "(.+\.dm)"', line.strip())
        if m and 'rustbelt_port' not in m.group(1):  # never count the port's own output as existing code
            out.append(os.path.join(root, m.group(1).replace('\\', '/')))
    return out

VAR_RE = re.compile(r'^(?:var/(?:[A-Za-z_]+/)*)?([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(.+?)\s*$')
TYPE_RE = re.compile(r'^(/?[A-Za-z_][A-Za-z0-9_]*(?:/[A-Za-z_][A-Za-z0-9_]*)*)\s*$')

def strip_comment(line):
    # remove // comments not inside strings
    out = []; q = None; i = 0
    while i < len(line):
        c = line[i]
        if q:
            out.append(c)
            if c == '\\' and i + 1 < len(line):
                out.append(line[i+1]); i += 2; continue
            if c == q: q = None
        else:
            if c in '"\'': q = c
            elif line.startswith('//', i): break
            out.append(c)
        i += 1
    return ''.join(out).rstrip()

def parse(root, dme):
    types = {}  # path -> {'file':..., 'vars':{}}
    for f in dme_files(root, dme):
        try:
            lines = open(f, encoding='utf-8', errors='replace').read().split('\n')
        except FileNotFoundError:
            continue
        stack = []  # list of (indent, path or None for proc)
        in_block_comment = False
        for raw in lines:
            line = raw.rstrip('\r')
            if in_block_comment:
                if '*/' in line:
                    in_block_comment = False
                    line = line.split('*/', 1)[1]
                else:
                    continue
            if '/*' in line and '*/' not in line.split('/*', 1)[1] and '"' not in line.split('/*',1)[0]:
                line = line.split('/*', 1)[0]
                in_block_comment = True
            line = strip_comment(line)
            if not line.strip():
                continue
            ind = len(line) - len(line.lstrip('\t'))
            body = line.strip()
            while stack and stack[-1][0] >= ind:
                stack.pop()
            parent = stack[-1][1] if stack else ''
            if stack and stack[-1][1] is None:
                continue  # inside a proc
            if '(' in body.split('=')[0] or body.startswith('#'):
                # proc definition or preprocessor
                if '(' in body.split('=')[0] and not body.startswith('#'):
                    stack.append((ind, None))
                continue
            m = TYPE_RE.match(body)
            if m and not body.startswith('var') and '=' not in body:
                p = m.group(1)
                parts = p.strip('/').split('/')
                if 'proc' in parts or 'verb' in parts:
                    stack.append((ind, None)); continue
                if 'var' in parts:
                    stack.append((ind, None)); continue
                full = ('/' + p.strip('/')) if (p.startswith('/') or ind == 0) else (parent + '/' + p)
                types.setdefault(full, {'file': os.path.relpath(f, root).replace('\\', '/'), 'vars': {}})
                stack.append((ind, full))
                continue
            m = VAR_RE.match(body)
            if m and parent:
                types.setdefault(parent, {'file': os.path.relpath(f, root).replace('\\', '/'), 'vars': {}})
                types[parent]['vars'][m.group(1)] = m.group(2)
    return types

if __name__ == '__main__':
    t = parse(sys.argv[1], sys.argv[2])
    json.dump(t, open(sys.argv[3], 'w'), indent=0)
    print(len(t), 'types')
