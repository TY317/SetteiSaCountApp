#!/usr/bin/env python3
"""pbxproj から機種フォルダのグループを丸ごと外す。

使い方:
  python3 remove_pbx_groups.py <project.pbxproj> <フォルダ名> [<フォルダ名> ...]

フォルダ名は PBXGroup のコメント名（= SetteiSaCountApp/ 直下のディレクトリ名）。
グループ配下（サブグループ含む）の PBXFileReference / PBXBuildFile / 各ビルドフェーズの参照 /
親グループの children 行 / グループ定義ブロックを除去する。除去後に残骸 ID が無いことを確認する。
"""
import re
import sys

path, folders = sys.argv[1], sys.argv[2:]
if not folders:
    sys.exit("フォルダ名を1つ以上指定してください")

lines = open(path).read().split("\n")


def find_def(gid):
    return next((i for i, l in enumerate(lines)
                 if re.match(r"\s*" + gid + r" /\*.*\*/ = \{$", l)), None)


def block(gid):
    s = find_def(gid)
    e = next(i for i in range(s, len(lines)) if lines[i].strip() == "};")
    return s, e


# フォルダ名 → グループID
groups = []
for f in folders:
    ids = {m.group(1) for l in lines
           for m in [re.match(r"\s*([0-9A-F]{24}) /\* " + re.escape(f) + r" \*/ = \{$", l)] if m}
    ids = [g for g in ids if "isa = PBXGroup" in "\n".join(lines[block(g)[0]:block(g)[1] + 1])]
    if len(ids) != 1:
        sys.exit(f"グループ '{f}' が一意に見つかりません: {ids}")
    groups.append(ids[0])

remove_groups, file_refs = set(groups), set()
todo = list(groups)
while todo:
    s, e = block(todo.pop())
    children = re.search(r"children = \((.*?)\);", "\n".join(lines[s:e + 1]), re.S).group(1)
    for cid in re.findall(r"[0-9A-F]{24}", children):
        if find_def(cid) is not None:  # サブグループ
            remove_groups.add(cid)
            todo.append(cid)
        else:
            file_refs.add(cid)

build_files = set()
for l in lines:
    m = re.match(r"\s*([0-9A-F]{24}) /\*.*\*/ = \{isa = PBXBuildFile; fileRef = ([0-9A-F]{24})", l)
    if m and m.group(2) in file_refs:
        build_files.add(m.group(1))

drop = set()
for g in remove_groups:
    s, e = block(g)
    drop.update(range(s, e + 1))
all_ids = file_refs | build_files | remove_groups
for i, l in enumerate(lines):
    ids = re.findall(r"[0-9A-F]{24}", l)
    if ids and ids[0] in all_ids:
        drop.add(i)

out = [l for i, l in enumerate(lines) if i not in drop]
text = "\n".join(out)
leftover = [i for i in all_ids if i in text]
if leftover:
    sys.exit(f"残骸IDがあるため書き込みを中止: {leftover}")
open(path, "w").write(text)
print(f"groups={len(remove_groups)} fileRefs={len(file_refs)} buildFiles={len(build_files)} "
      f"removedLines={len(drop)}")
