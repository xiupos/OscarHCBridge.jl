"""
    hc_solve(I::MPolyIdeal; kwargs...) -> HomotopyContinuation.Result
    hc_solve(F::Vector{<:MPolyRingElem}; kwargs...) -> HomotopyContinuation.Result

Numerically solve the zero-dimensional polynomial system defined by ideal `I` or
generator vector `F`. All keyword arguments are forwarded to `HomotopyContinuation.solve`.
"""
function hc_solve(I::MPolyIdeal; kwargs...)
    return hc_solve(gens(I); kwargs...)
end

function hc_solve(F::Vector{<:MPolyRingElem}; kwargs...)
    return HC.solve(oscar_to_hc_system(F); kwargs...)
end

"""
    hc_nid(I::MPolyIdeal; kwargs...) -> HomotopyContinuation.NumericalIrreducibleDecomposition
    hc_nid(F::Vector{<:MPolyRingElem}; kwargs...) -> HomotopyContinuation.NumericalIrreducibleDecomposition

Compute the numerical irreducible decomposition of the variety defined by ideal `I` or
generator vector `F`. All keyword arguments are forwarded to `HomotopyContinuation.nid`.
"""
function hc_nid(I::MPolyIdeal; kwargs...)
    return hc_nid(gens(I); kwargs...)
end

function hc_nid(F::Vector{<:MPolyRingElem}; kwargs...)
    return HC.nid(oscar_to_hc_system(F); kwargs...)
end
