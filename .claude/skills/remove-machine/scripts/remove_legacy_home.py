#!/usr/bin/env python3
"""旧ホーム ContentView.swift から機種のリンク・お気に入り設定を外す。

使い方:
  python3 remove_legacy_home.py <ContentView.swift> <FavoriteKey> [<FavoriteKey> ...]

FavoriteKey は isSelectedFavorite<Key> の <Key> 部分（例 Gobsla2 / Watakon）。
次を除去する:
  - `// //// …` コメント＋ `if isSelectedDisplayMode == "お気に入り" && favoriteSet.isSelectedFavorite<Key> == false {`
    から対応する閉じ `}` まで（アイコン表示・リスト表示の両方。直後の空行1つも）
  - `@AppStorage("isSelectedFavorite<Key>")` 行
  - お気に入り設定の `Toggle(..., isOn: $favoriteSet.isSelectedFavorite<Key>)` 行
コメントアウト済みのブロック（行頭 //）は対象外。
"""
import re
import sys

path, keys = sys.argv[1], sys.argv[2:]
if not keys:
    sys.exit("FavoriteKey を1つ以上指定してください")
L = open(path).read().split("\n")
alt = "|".join(map(re.escape, keys))
drop, count = set(), {"blocks": 0, "toggles": 0, "appstorage": 0}

for i, l in enumerate(L):
    m = re.match(r'^(\s*)if isSelectedDisplayMode == "お気に入り" && favoriteSet\.isSelectedFavorite(' + alt + r') == false \{$', l)
    if not m:
        continue
    ind = m.group(1)
    s = i - 1 if L[i - 1].strip().startswith("// ////") else i
    e = next(j for j in range(i + 1, len(L)) if L[j] == ind + "}")
    drop.update(range(s, e + 1))
    if e + 1 < len(L) and L[e + 1].strip() == "":
        drop.add(e + 1)
    count["blocks"] += 1

for i, l in enumerate(L):
    if l.lstrip().startswith("//"):
        continue
    if re.search(r"\$favoriteSet\.isSelectedFavorite(" + alt + r")\)", l):
        drop.add(i)
        count["toggles"] += 1
    if re.search(r'@AppStorage\("isSelectedFavorite(' + alt + r')"\)', l):
        drop.add(i)
        count["appstorage"] += 1

open(path, "w").write("\n".join(l for i, l in enumerate(L) if i not in drop))
print(count)
