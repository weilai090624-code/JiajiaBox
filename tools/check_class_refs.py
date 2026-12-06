#!/usr/bin/env python3
"""编译前校验：仓库里对这些类的调用签名，必须都能在新产物里找到。"""
import re, sys, glob

TARGETS = {
    'Lio/nekohasekai/sagernet/ui/AppMotion;': 'smali_classes32/io/nekohasekai/sagernet/ui/AppMotion.smali',
    'Lio/nekohasekai/sagernet/ui/DrawerMorph;': 'smali_classes32/io/nekohasekai/sagernet/ui/DrawerMorph.smali',
}

def methods(path):
    out = set()
    for line in open(path, encoding='utf-8'):
        m = re.match(r'\.method [^\n]*?([a-zA-Z0-9_$]+)\(([^)]*)\)', line)
        if m:
            out.add((m.group(1), m.group(2)))
    return out

def main():
    missing = []
    for cls, path in TARGETS.items():
        have = methods(path)
        refs = set()
        for f in glob.glob('smali*/**/*.smali', recursive=True):
            if f.startswith('build/') or f == path:
                continue
            try:
                txt = open(f, encoding='utf-8', errors='ignore').read()
            except OSError:
                continue
            if cls not in txt:
                continue
            for m in re.finditer(re.escape(cls) + r'->([a-zA-Z0-9_$]+)\(([^)]*)\)', txt):
                refs.add((m.group(1), m.group(2)))
        for name, args in sorted(refs - have):
            missing.append(f'{cls}->{name}({args})')
    if missing:
        print('缺失方法:')
        for item in missing:
            print('  ' + item)
        return 1
    print('引用校验通过：无缺失方法')
    return 0

if __name__ == '__main__':
    sys.exit(main())
