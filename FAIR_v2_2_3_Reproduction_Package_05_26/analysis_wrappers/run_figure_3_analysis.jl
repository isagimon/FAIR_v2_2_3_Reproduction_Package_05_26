#!/usr/bin/env julia

# External analysis wrapper for Figure 3.
# This wrapper is stored outside the published v2.2.3 repository clone.
# It calls the published analysis scripts without modifying them.

using Pkg

# Path to the untouched published repository clone.
repo_path = joinpath(@__DIR__, "..", "published_repo_clone", "FAIR_Implementation_ABM")

# Activate the published Analysis environment.
Pkg.activate(joinpath(repo_path, "Analysis"))
Pkg.instantiate()

using CSV
using DataFrames

# External analysis parameter file for Figure 3.
analysis_parameter_file = joinpath(
    @__DIR__,
    "..",
    "input_parameters_analysis",
    "figure_3",
    "Input_Parameters_Analysis.csv"
)

parameters_df = CSV.read(analysis_parameter_file, DataFrame)

clean_names = [strip(replace(String(name), '\ufeff' => "")) for name in names(parameters_df)]
rename!(parameters_df, Symbol.(clean_names))

# Directory containing Figure 3 simulation output folders.
directory_value = string(parameters_df[parameters_df.Input_Parameters .== "Directory", :Values][1])
directory = isabspath(directory_value) ? directory_value : joinpath(@__DIR__, "..", directory_value)

# Timesteps and total monomers.
Number_Timesteps = parse(Int, string(parameters_df[parameters_df.Input_Parameters .== "Total_Timesteps", :Values][1]))
Total_Number_Monomers = parse(Int, string(parameters_df[parameters_df.Input_Parameters .== "Total_Number_Monomers", :Values][1]))

# Ensure the analysis output folder expected by the published scripts exists.
mkpath(joinpath(directory, "Compare_Simulations"))

# Published analysis scripts, matching the original Run_All_Analysis_Scripts.jl pipeline.
include(joinpath(repo_path, "Analysis", "Append_AggregateProne_and_Native.jl"))
run_append_AggregateProne_and_native(directory, Number_Timesteps)

include(joinpath(repo_path, "Analysis", "Append_Aggregate_and_Oligomer.jl"))
run_process_aggregate_excel_sheets(directory, Number_Timesteps)

include(joinpath(repo_path, "Analysis", "Average_All_Monomers_vs_Timesteps.jl"))
run_plot_all_monomer_states(directory, Number_Timesteps)

include(joinpath(repo_path, "Analysis", "Append_Oligomer_Clearance_Data.jl"))
Extract_Oligomers_Cleared_Count_Excel_Sheets(directory, Number_Timesteps)

include(joinpath(repo_path, "Analysis", "Average_Oligomers_Cleared_vs_Timesteps.jl"))
Import_Data(directory, Number_Timesteps)

println("Figure 3 analysis completed.")
