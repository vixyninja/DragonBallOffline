import os
import re
import sys

REPO_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SMALI_DIR = os.path.join(REPO_ROOT, "smali_c21")
MOD_DIR = os.path.join(REPO_ROOT, "mod_src", "mod")
PRIMITIVES = {
    "void": "V", "boolean": "Z", "byte": "B", "short": "S", "char": "C",
    "int": "I", "long": "J", "float": "F", "double": "D",
}
JAVA_LANG = {"String", "Object", "Class"}
CALL = re.compile(r"\b(?:(\w+)\.getDeclaredConstructor|(findField|findMethod))\(")
GAME_REF = re.compile(r"\b(\w+) = (?:field|method|constructor)\(\"([^\"]+)\"\)")
GAME_TYPE = re.compile(r"\btype\(\"([\w.]+)\"\)")
NULL_TARGET = re.compile(r"\b(\w+)\.(?:get\w*|set\w*|invoke)\(null\b")
CLASS_VAR = re.compile(r"\b(\w+)\s*=\s*Class\.forName\(\s*\"([^\"]+)\"")
MEMBER = re.compile(r"^\.(?:field|method) (.*)$", re.M)


def split_args(text, start):
    args, depth, begin = [], 0, start
    for i in range(start, len(text)):
        c = text[i]
        if c in "({":
            depth += 1
        elif c in ")}" and depth:
            depth -= 1
        elif c == "," and not depth:
            args.append(text[begin:i].strip())
            begin = i + 1
        elif c == ")":
            args.append(text[begin:i].strip())
            return [a for a in args if a]
    raise ValueError("unbalanced call")


def runtime_descriptor(name):
    name = name.replace(".", "/")
    return name if name.startswith("[") else "L" + name + ";"


def descriptor(expr, variables, imports):
    if expr in variables:
        return variables[expr]
    loaded = re.match(r'Class\.forName\(\s*"([^"]+)"', expr)
    if loaded:
        return runtime_descriptor(loaded.group(1))
    literal = re.match(r"([\w.]+)((?:\[\])*)\.class$", expr)
    if not literal:
        return None
    name, arrays = literal.groups()
    prefix = "[" * (len(arrays) // 2)
    if name in PRIMITIVES:
        return prefix + PRIMITIVES[name]
    if name in JAVA_LANG:
        name = "java.lang." + name
    return prefix + runtime_descriptor(imports.get(name, name))


def load_members(desc, cache):
    if desc not in cache:
        path = os.path.join(SMALI_DIR, desc[1:-1] + ".smali")
        members = None
        if os.path.isfile(path):
            with open(path, encoding="utf-8") as f:
                members = set()
                for line in MEMBER.findall(f.read()):
                    words = line.split(" = ")[0].split()
                    members.add(("static" in words[:-1], words[-1]))
        cache[desc] = members
    return cache[desc]


def wanted_member(match, args, resolve):
    if match.group(1):
        return resolve(match.group(1)), False, "<init>", [resolve(a) for a in args], "V"
    owner, name = resolve(args[0]), args[1].strip('"')
    if match.group(2) == "findField":
        return owner, args[3] == "true", name, None, resolve(args[2])
    params = re.match(r"new Class<\?>\[\]\{(.*)\}$", args[2], re.S)
    if params:
        listed = [p.strip() for p in params.group(1).split(",") if p.strip()]
        return owner, args[4] == "true", name, [resolve(p) for p in listed], resolve(args[3])
    return owner, args[3] == "true", name, [resolve(p) for p in args[4:]], resolve(args[2])


def java_files():
    paths = [os.path.join(folder, name) for folder, _, names in os.walk(MOD_DIR) for name in names]
    return sorted(os.path.relpath(p, MOD_DIR) for p in paths if p.endswith(".java"))


def null_target_refs():
    names = set()
    for fname in java_files():
        with open(os.path.join(MOD_DIR, fname), encoding="utf-8") as f:
            names.update(NULL_TARGET.findall(f.read()))
    return names


def check_game_refs(source, need_static, cache):
    refs = [(m, m.group(2), *m.group(2).split("->"), m.group(1) in need_static) for m in GAME_REF.finditer(source)]
    refs += [(m, m.group(1), runtime_descriptor(m.group(1)), None, False) for m in GAME_TYPE.finditer(source)]
    for match, ref, owner, signature, static in refs:
        members = load_members(owner, cache)
        line = source.count(chr(10), 0, match.start()) + 1
        if members is None:
            yield line, ref, None
        elif signature is None:
            yield line, ref, True
        else:
            yield line, ("static " if static else "") + ref, (True, signature) in members or (
                not static and (False, signature) in members)


def main():
    cache, missing, unchecked, found = {}, [], [], 0
    need_static = null_target_refs()
    for fname in java_files():
        with open(os.path.join(MOD_DIR, fname), encoding="utf-8") as f:
            source = f.read()
        for line, ref, known in check_game_refs(source, need_static, cache):
            if known:
                found += 1
            elif known is None:
                unchecked.append(f"{fname}:{line} {ref} is not in smali_c21")
            else:
                missing.append(f"{fname}:{line} {ref}")
        imports = {n.rsplit(".", 1)[-1]: n for n in re.findall(r"^import ([\w.]+);", source, re.M)}
        variables = {}
        for var, name in CLASS_VAR.findall(source):
            desc = runtime_descriptor(name)
            if variables.setdefault(var, desc) != desc:
                sys.exit(f"{fname}: {var} is bound to two classes")
        for match in CALL.finditer(source):
            args = split_args(source, match.end())
            if args and args[0].startswith("Class<?> "):
                continue
            where = f"{fname}:{source.count(chr(10), 0, match.start()) + 1}"
            owner, static, name, params, result = wanted_member(
                match, args, lambda e: descriptor(e, variables, imports))
            if owner is None or result is None or None in (params or []):
                unchecked.append(f"{where} {match.group(0)}{', '.join(args)})")
                continue
            members = load_members(owner, cache)
            if members is None:
                unchecked.append(f"{where} {owner} is not in smali_c21")
                continue
            signature = f"{name}:{result}" if params is None else f"{name}({''.join(params)}){result}"
            if (static, signature) in members:
                found += 1
            else:
                missing.append(f"{where} {'static ' if static else ''}{owner}->{signature}")
    for line in unchecked:
        print("unchecked", line)
    for line in missing:
        print("MISSING", line)
    print(f"{found} bindings found, {len(missing)} missing, {len(unchecked)} unchecked")
    if missing or not found:
        sys.exit(1)


if __name__ == "__main__":
    main()
