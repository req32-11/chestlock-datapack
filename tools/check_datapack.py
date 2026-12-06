#!/usr/bin/env python3
"""数据包静态检查：json 合法性、函数引用、宏变量、命令关键字。"""
import json, re, sys, glob, os

root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
errors, warns = [], []

# 1. pick up all json
for f in glob.glob(os.path.join(root, '**/*.json'), recursive=True):
    try:
        json.load(open(f, encoding='utf-8'))
    except Exception as e:
        errors.append(f'JSON 解析失败 {f}: {e}')

mcmeta = json.load(open(os.path.join(root, 'pack.mcmeta'), encoding='utf-8'))
pack = mcmeta.get('pack', {})
if 'pack_format' not in pack:
    errors.append('pack.mcmeta 缺少 pack_format')
if 'description' not in pack:
    warns.append('pack.mcmeta 缺少 description')

# 2. functions
fn_dir = os.path.join(root, 'data', 'chestlock', 'function')
fns = {}
for f in glob.glob(os.path.join(fn_dir, '*.mcfunction')):
    name = os.path.basename(f)[:-len('.mcfunction')]
    fns[name] = open(f, encoding='utf-8').read().splitlines()

macros = {n for n, lines in fns.items() if any(l.startswith('$') for l in lines)}
print('宏函数:', sorted(macros))

known_cmds = {'execute', 'data', 'title', 'return', 'function', 'scoreboard', 'tellraw', 'say', 'give', 'advancement'}

for name, lines in fns.items():
    for i, raw in enumerate(lines, 1):
        line = raw.strip()
        if not line or line.startswith('#'):
            continue
        body = line[1:] if line.startswith('$') else line
        head = body.split()[0]
        if head not in known_cmds:
            errors.append(f'{name}:{i} 未知命令开头 "{head}"')
        if '$' in raw and not line.startswith('$') and '$(pwd)' not in raw:
            pass
        if '$(' in raw and not line.startswith('$'):
            errors.append(f'{name}:{i} 含宏占位符但行首没有 $')

# 3. macro arg consistency: 调用方给的 key 必须等于被调函数声明的占位符
for name, lines in fns.items():
    text = '\n'.join(lines)
    for m in re.finditer(r'function\s+chestlock:([a-z_]+)\s*\{([^}]*)\}', text):
        target, args = m.group(1), m.group(2)
        keys = set(re.findall(r'([a-zA-Z0-9_]+)\s*:', args))
        if target not in fns:
            continue
        tdecl = set(re.findall(r'\$\(([a-zA-Z0-9_]+)\)', '\n'.join(fns[target])))
        if keys != tdecl:
            errors.append(f'{name} 调用 {target} 的参数 {sorted(keys)} 与其占位符 {sorted(tdecl)} 不一致')

# 4. referenced functions exist
for name, lines in fns.items():
    for i, line in enumerate(lines, 1):
        for ref in re.findall(r'function\s+chestlock:([a-z_]+)', line):
            if ref not in fns:
                errors.append(f'{name}:{i} 引用了不存在的函数 chestlock:{ref}')

# 5. block tag ids
tag = json.load(open(os.path.join(root, 'data', 'chestlock', 'tags', 'block', 'lockable.json'), encoding='utf-8'))
for v in tag.get('values', []):
    if not v.startswith('minecraft:'):
        warns.append(f'非原版方块 ID: {v}')

print('函数数:', len(fns), '宏:', len(macros))
print('错误:', len(errors))
for e in errors:
    print('  [ERR]', e)
for w in warns:
    print('  [WARN]', w)
sys.exit(1 if errors else 0)
