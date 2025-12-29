module Quantikz

export circuit, put!, H, X, CNOT, draw

# Core circuit logic
include("core.jl")
include("gates.jl")
include("circuit.jl")

# Visualization logic
include("visualize/primitives.jl")
include("visualize/MakiePlot.jl")

end
