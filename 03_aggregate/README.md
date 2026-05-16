# GROUP BY / HAVING / 集約関数

## 学んだこと

- 集約関数（`COUNT`, `SUM`, `AVG`, `MAX`, `MIN`）はグループ全体に対して計算する
- `COUNT(*)` は NULL を含む全行をカウント。`COUNT(列名)` は NULL を除いてカウント
- `GROUP BY` で指定した列以外は `SELECT` 句で集約関数に囲む必要がある
- `WHERE` はグループ化の**前**に適用、`HAVING` はグループ化の**後**に適用

## SQLの実行順序

```
FROM → JOIN → WHERE → GROUP BY → HAVING → SELECT → ORDER BY → LIMIT
```

この順序を意識すると「なぜ WHERE で集約関数が使えないか」が理解できる

## WHERE vs HAVING

| 観点 | WHERE | HAVING |
|------|-------|--------|
| 適用タイミング | GROUP BY の前 | GROUP BY の後 |
| 対象 | 行単位 | グループ単位 |
| 集約関数 | 使えない | 使える |

## つまずいたポイント

- `GROUP BY` に含めていない列を `SELECT` に書くとエラー（MySQLは設定次第で通るが非推奨）
- `HAVING COUNT(*) > 0` のように書けるが、これは `WHERE` で書いた方が効率的
- HAVINGとWHEREの混同: 生のカラムの絞り込みは `WHERE`、集計結果の絞り込みは `HAVING`

## 深掘り

### 関数従属性の例外

PostgreSQL等では、主キーに従属するカラムは `GROUP BY` に書かなくてもエラーにならない場合がある。
ただしDBMSによって挙動が異なるため、基本は `GROUP BY` に書くのが安全。

### SQLの実行順序（詳細）

```
① FROM       ← テーブルを読み込む
② WHERE      ← 生のカラムで絞り込む（集約関数は使えない）
③ GROUP BY   ← グループ化
④ HAVING     ← 集計結果で絞り込む（集約関数が使える）
⑤ SELECT     ← 表示する列を決める
```

「なぜ WHERE で集約関数が使えないか」→ WHERE は GROUP BY の前に実行されるため、まだ集計が行われていない。
