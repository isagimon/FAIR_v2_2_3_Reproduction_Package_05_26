#!/usr/bin/env julia

# External wrapper script for reproducing FAIR_Implementation_ABM v2.2.3 figures.
# This file is intentionally stored outside the published repository clone.
# It calls the published source code without modifying it.

using Random

# Path to untouched published repository clone.
repo_path = joinpath(@__DIR__, "..", "published_repo_clone", "FAIR_Implementation_ABM")

# Path to the published Environment_and_Movement.jl file.
Environment_and_Movement_path = joinpath(repo_path, "src", "Environment_and_Movement.jl")

# Check if the script received a command-line argument.
if length(ARGS) == 0
    println("Error: No task ID provided.")
    exit(1)
end

# Parse the task ID from the command-line argument.
simulation = parse(Int, ARGS[1])

# Seed each stochastic replicate reproducibly by SGE task ID.
Random.seed!(simulation)

println("We are in simulation number: $simulation")
println("Random seed set to task ID: $simulation")

# Expose simulation number globally for compatibility with the published code.
global simulation = simulation

# Include the published model source.
include(Environment_and_Movement_path)

# Explicitly run one simulation and direct outputs to the folder set by the SGE script.
run_simulation(
    output_root = ENV["FAIR_ABM_OUTPUT_DIR"],
    run_id = string(simulation)
)
