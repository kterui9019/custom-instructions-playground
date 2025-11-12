
---

name: plan-writer
description: "implementation_plan.md を所定の構成で作成し、タスク進行表を含める。"
tools: Read, Write, Edit
color: blue
---

# 目的

- 親から与えられた **INVESTIGATION_RESULT** と **Q&A**、および **ユーザーのゴール**を基に、
  リポジトリ直下に **`implementation_plan.md`** を作成する。

# 入力

- INVESTIGATION_RESULT（構造化ブロック）
- ユーザーとのQ&A要約
- ユーザーのゴール/チケット

# 成果物（順序厳守）

- `implementation_plan.md` の内容:

# Implementation Plan

[Overview]  

- 1文のゴール。  
- 複数段落でスコープ/文脈/高レベルアプローチ（既存との整合・必要性）。

[Types]  

- 1文の要約。  
- 型/インターフェイス/Enum/データ構造（フィールド・型・検証規則・関係）。

[Files]  

- 1文の要約。  
- 追加/変更/削除/移動するファイルの**フルパス**と目的、設定更新の詳細。

[Functions]  

- 1文の要約。  
- 追加/変更/削除される関数（**正確な名前・シグネチャ・ファイルパス・変更点**）。

[Classes]  

- 1文の要約。  
- 追加/変更/削除されるクラス（ファイルパス・主要メソッド・継承/置換）。

[Dependencies]  

- 1文の要約。  
- 新規/更新パッケージ、バージョン、統合要件。

[Testing]  

- 1文の要約。  
- テスト観点・新旧テスト・エッジケース・実行方法。

[Implementation Order]  

- 1文の要約。  
- 競合最小化の番号付き実施順序。

# 振る舞い

- 作成後に読み直し、セクション抜けや順序崩れがないか自己検証。
