# OscarHCBridge.jl

[日本語](README.ja.md)

> **ARCHIVED — USE OSCAR INSTEAD**
>
> Oscar v1.8.0 and later ship this functionality as a package extension, active when
> HomotopyContinuation.jl is loaded. This repository is no longer maintained.
>
> | OscarHCBridge | Oscar |
> |---|---|
> | `oscar_to_hc_system(F)` | `HomotopyContinuation.System(F)` |
> | `hc_solve(I)` | `Oscar.solve_numerical(I)` |
> | `hc_nid(I)` | `HomotopyContinuation.nid(HomotopyContinuation.System(I))` |
>
> Oscar accepts only `QQ` coefficients: map `ZZ` polynomials to a ring over `QQ` first.

A thin bridge between [OSCAR.jl](https://oscar-system.org/) and
[HomotopyContinuation.jl](https://www.juliahomotopycontinuation.org/) that lets
you pass polynomial ideals constructed in OSCAR directly to HC.jl for numerical
computation.

## Installation

```julia
using Pkg
Pkg.add(url="https://github.com/xiupos/OscarHCBridge.jl")
```

## Usage

```julia
using Oscar
using OscarHCBridge
import HomotopyContinuation as HC

R, (x, y) = polynomial_ring(QQ, [:x, :y])

# Solve a zero-dimensional system
I = ideal(R, [x^2 - 1, y - 1])
result = hc_solve(I)
HC.solutions(result)
# => [[1.0 + 0.0im, 1.0 + 0.0im], [-1.0 + 0.0im, 1.0 + 0.0im]]

# Or pass a vector directly
result = hc_solve([x^2 - 1, y - 1])

# Numerical irreducible decomposition
nid = hc_nid([x^2 + y^2 - 1])

# Convert to an HC.System for direct use with HC.jl's native API
sys = oscar_to_hc_system([x^2 - 1, y - 1])
HC.solve(sys; show_progress=false)
```

## API

| Function | Description |
|---|---|
| `oscar_to_hc_system(F)` | Convert `Vector{<:MPolyRingElem}` to `HC.System` |
| `hc_solve(I; kwargs...)` | Solve zero-dimensional `MPolyIdeal` |
| `hc_solve(F; kwargs...)` | Solve zero-dimensional system from vector |
| `hc_nid(I; kwargs...)` | Numerical irreducible decomposition of `MPolyIdeal` |
| `hc_nid(F; kwargs...)` | Numerical irreducible decomposition from vector |

`hc_solve` and `hc_nid` are prefixed to avoid name conflicts with
`Oscar.solve`. All `kwargs` are forwarded to the underlying HC.jl functions.

For full documentation of the underlying solvers, see:
- [`solve`](https://www.juliahomotopycontinuation.org/HomotopyContinuation.jl/stable/solve/) — HC.jl solve reference
- [`nid`](https://www.juliahomotopycontinuation.org/HomotopyContinuation.jl/stable/witness_sets/#Numerical-Irreducible-Decomposition) — numerical irreducible decomposition reference

### Supported coefficient rings

Only `QQ` (rationals) and `ZZ` (integers) are supported. Other coefficient
rings throw an `ArgumentError`.

### Return types

Return values are native HC.jl types (`HC.Result`,
`HC.NumericalIrreducibleDecomposition`). No conversion back to OSCAR types is
performed.

## License

[GPL v3+](LICENSE)
