using CairoMakie

include("primitives.jl")

function draw(circuit; style=:default, fontsize=16)
    n_qubits = circuit.nqubits
    n_timesteps = maximum(g.time for g in circuit.gates)

    fig = Figure(resolution=(100 * n_timesteps, 100 * n_qubits))
    ax = Axis(fig[1, 1], xticks=1:n_timesteps, yticks=1:n_qubits,
              yreversed=true, aspect=1, xlabel="Time", ylabel="Qubits")

    for q in 1:n_qubits
        draw_wire!(ax, q, n_timesteps)
    end

    for g in circuit.gates
        draw_gate!(ax, g)
    end

    return fig
end
