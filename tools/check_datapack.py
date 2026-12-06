#!/usr/bin/env python3
"""箱子锁数据包自检：JSON 可解析、函数调用的宏参数与占位符一致、命令白名单、无 return。"""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA = ROOT / "data"

ALLOWED = {
    "advancement", "clear", "data", "execute", "function", "give", "kill",
    "say", "tag", "tellraw", "title", "summon", "tp", "playsound", "scoreboard",
    "setblock", "particle", "effect", "schedule",
}

errors = []

# 1) JSON 解析
for p in DATA.rglob("*.json"):
    try:
        json.loads(p.read_text(encoding="utf-8"))
    except Exception as e:
        errors.append(f"{p.relative_to(ROOT)}: JSON 解析失败 {e}")

# 2) 收集函数与宏占位符
funcs = {}
for p in (DATA / "chestlock" / "function").glob("*.mcfunction"):
    body = p.read_text(encoding="utf-8")
    funcs[p.stem] = body
    if re.search(r"(^|\s)return(\s|$)", body, re.M):
        errors.append(f"{p.stem}: 含 return（会让 /function 回显 returned 0）")

# 3) 命令白名单 + 宏参数一致
call_re = re.compile(r"function\s+chestlock:(\w+)(?:\s+(\{.*\}))?")
for name, body in funcs.items():
    for i, line in enumerate(body.splitlines(), 1):
        s = line.strip()
        if not s or s.startswith("#"):
            continue
        macro_line = s.startswith("$")
        head = s.lstrip("$").split()[0]
        if head not in ALLOWED:
            errors.append(f"{name}:{i}: 未知命令开头 '{head}'")
        m = call_re.search(s)
        if not m:
            continue
        target, args = m.group(1), m.group(2)
        if target not in funcs:
            errors.append(f"{name}:{i}: 调用了不存在的函数 chestlock:{target}")
            continue
        placeholders = set(re.findall(r"\$\((\w+)\)", funcs[target]))
        if placeholders:
            # 通过 with storage / with entity 调用时参数来自数据源，不在行内校验
            if not args:
                if re.search(r"with\s+(storage|entity|block)", s):
                    continue
                errors.append(f"{name}:{i}: {target} 需要宏参数 {sorted(placeholders)}，但没传")
                continue
            keys = set(re.findall(r"(\w+)\s*:", args))
            if keys != placeholders:
                errors.append(
                    f"{name}:{i}: 传给 {target} 的参数 {sorted(keys)} 与占位符 {sorted(placeholders)} 不一致"
                )
        elif args:
            errors.append(f"{name}:{i}: {target} 不是宏函数，却传了参数")

# 4) advancement 引用的函数存在
for p in (DATA / "chestlock" / "advancement").glob("*.json"):
    d = json.loads(p.read_text(encoding="utf-8"))
    fn = d.get("rewards", {}).get("function")
    if fn and fn.startswith("chestlock:"):
        if fn.split(":", 1)[1] not in funcs:
            errors.append(f"{p.name}: rewards.function 指向不存在的 {fn}")

print(f"函数数: {len(funcs)} 宏: {sorted(n for n, b in funcs.items() if '$(' in b)}")
if errors:
    print("错误:")
    for e in errors:
        print("  -", e)
    sys.exit(1)
print("错误: 0")
