"""
    oscar_to_hc_system(F::Vector{<:MPolyRingElem}) -> HomotopyContinuation.System

Convert a vector of OSCAR multivariate polynomials to a `HomotopyContinuation.System`.

Only `QQ` (rational) and `ZZ` (integer) coefficient rings are supported.
Raises `ArgumentError` for any other coefficient ring.
"""
function oscar_to_hc_system(F::Vector{<:MPolyRingElem})
    isempty(F) && throw(ArgumentError("polynomial vector must be non-empty"))

    R = parent(F[1])
    CR = coefficient_ring(R)

    if !(CR isa QQField || CR isa ZZRing)
        throw(ArgumentError(
            "unsupported coefficient ring: $(CR). Only QQ and ZZ are supported."
        ))
    end

    var_syms = AbstractAlgebra.symbols(R)
    hc_vars = HC.ModelKit.Variable.(var_syms)

    function convert_coeff(c)
        if CR isa QQField
            n = Int(Oscar.numerator(c))
            d = Int(Oscar.denominator(c))
            return Rational{Int}(n, d)
        else  # ZZRing
            return Int(c)
        end
    end

    function poly_to_expr(f)
        expr = zero(HC.ModelKit.Expression)
        for (c, exps) in zip(
            AbstractAlgebra.coefficients(f),
            AbstractAlgebra.exponent_vectors(f)
        )
            monomial = prod(
                hc_vars[i]^exps[i]
                for i in eachindex(hc_vars);
                init=one(HC.ModelKit.Expression)
            )
            expr = expr + convert_coeff(c) * monomial
        end
        return expr
    end

    exprs = [poly_to_expr(f) for f in F]
    return HC.System(exprs; variables=hc_vars)
end
