function circuit(nqubits::Int)
    return Circuit(nqubits, [])
end

function put!(c::Circuit, time::Int, gate::Pair{Int, Gate})
    push!(c.gates, GatePlacement(time, gate.first, gate.second))
end
