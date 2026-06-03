module OscarHCBridge

using Oscar
import HomotopyContinuation as HC

include("conversion.jl")
include("solve.jl")

export oscar_to_hc_system, hc_solve, hc_nid

end
