# OscarHCBridge.jl

[English](README.md)

> **⚠ 実験的パッケージ — メンテナンス保証なし**
>
> このパッケージは一時的なブリッジ実装であり、Julia General レジストリには**登録されていません**。
> OSCAR.jl の多項式イデアルを HomotopyContinuation.jl に渡す機能が上流統合されるまでの
> 暫定措置として存在します。予告なく破壊的変更が行われる場合があります。
> プロダクションコードでの使用は推奨しません。

[OSCAR.jl](https://oscar-system.org/) で構成した多項式イデアルを
[HomotopyContinuation.jl](https://www.juliahomotopycontinuation.org/) に渡して
数値計算を行うための薄いブリッジライブラリです。

## インストール

```julia
using Pkg
Pkg.add(url="https://github.com/xiupos/OscarHCBridge.jl")
```

## 使い方

```julia
using Oscar
using OscarHCBridge
import HomotopyContinuation as HC

R, (x, y) = polynomial_ring(QQ, [:x, :y])

# 零次元系を解く
I = ideal(R, [x^2 - 1, y - 1])
result = hc_solve(I)
HC.solutions(result)
# => [[1.0 + 0.0im, 1.0 + 0.0im], [-1.0 + 0.0im, 1.0 + 0.0im]]

# ベクトルで渡すことも可能
result = hc_solve([x^2 - 1, y - 1])

# 数値既約分解
nid = hc_nid([x^2 + y^2 - 1])

# HC.System に変換して HC.jl のネイティブ API に直接渡す
sys = oscar_to_hc_system([x^2 - 1, y - 1])
HC.solve(sys; show_progress=false)
```

## API

| 関数 | 説明 |
|---|---|
| `oscar_to_hc_system(F)` | `Vector{<:MPolyRingElem}` を `HC.System` に変換する |
| `hc_solve(I; kwargs...)` | 零次元の `MPolyIdeal` を数値的に解く |
| `hc_solve(F; kwargs...)` | ベクトル入力版 |
| `hc_nid(I; kwargs...)` | `MPolyIdeal` の数値既約分解 |
| `hc_nid(F; kwargs...)` | ベクトル入力版 |

`hc_solve` と `hc_nid` は `Oscar.solve` との名前衝突を避けるためにプレフィックスを付けています。
`kwargs` はすべて HC.jl の対応する関数にそのまま渡されます。

背後のソルバーの詳細なドキュメントは以下を参照してください：
- [`solve`](https://www.juliahomotopycontinuation.org/HomotopyContinuation.jl/stable/solve/) — HC.jl solve リファレンス
- [`nid`](https://www.juliahomotopycontinuation.org/HomotopyContinuation.jl/stable/witness_sets/#Numerical-Irreducible-Decomposition) — 数値既約分解リファレンス

### 対応している係数環

`QQ`（有理数）と `ZZ`（整数）のみ対応しています。
それ以外の係数環は `ArgumentError` を投げます。

### 戻り値の型

戻り値は HC.jl のネイティブ型（`HC.Result`、`HC.NumericalIrreducibleDecomposition`）です。
OSCAR の型への逆変換は実装していません。

## ライセンス

[GPL v3+](LICENSE)
