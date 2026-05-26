#!/usr/bin/env julia

# External analysis wrapper for Figure 4: no oligomer clearance.
# This wrapper is stored outside the published v2.2.3 repository clone.
# It calls the published analysis scripts without modifying them.

using Pkg

repo_path = joinpath(@__DIR__, "..", "published_repo_clone", "FAIR_Implementation_ABM")

Pkg.activate(joinpath(repo_path, "Analysis"))
Pkg.instantiate()

using CSV
using DataFrames

analysis_parameter_file = joinpath(
    @__DIR__,
    "..",
    "input_parameters_analysis",
    "figure_4",
    "Input_Parameters_Analysis_Figure4_NoOligomerClearance.csv"
)

parameters_df = CSV.read(analysis_parameter_file, DataFrame)

clean_names = [strip(replace(String(name), '\ufeff' => "")) for name in names(parameters_df)]
rename!(parameters_df, Symbol.(clean_names))

directory_value = string(parameters_df[parameters_df.Input_Parameters .== "Directory", :Values][1])
directory = isabspath(directory_value) ? directory_value : joinpath(@__DIR__, "..", directory_value)

Number_Timesteps = parse(Int, string(parameters_df[parameters_df.Input_Parameters .== "Total_Timesteps", :Values][1]))
Total_Number_Monomers = parse(Int, string(parameters_df[parameters_df.Input_Parameters .== "Total_Number_Monomers", :Values][1]))

mkpath(joinpath(directory, "Compare_Simulations"))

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

println("Figure 4 no oligomer clearance analysis completed.")







