# FAIR v2.2.3 Reproduction Package

This directory contains the proposed reproduction-run package for regenerating manuscript Figures 3, 4, and 5 from the published FAIR_Implementation_ABM repository.

## Purpose

The purpose of this package is to reproduce the manuscript figures using the published repository version v2.2.3 without modifying the published source code.

## Repository policy

The published repository is cloned into:

published_repo_clone/FAIR_Implementation_ABM

This clone is pinned to:

Tag: v2.2.3  
Commit hash: a7801f6d13fe9354a46e7958dc5c12da3c77f3dd

No files inside this clone will be edited.

## Wrapper pattern

All CRC-specific execution logic is stored outside the published repository in:

wrapper/

The wrapper contains:

- Run_Simulations.jl
- submit_figure_3_job_array.sh
- submit_figure_4_no_oligomer_clearance_job_array.sh
- submit_figure_4_with_oligomer_clearance_job_array.sh
- submit_figure_5_job_array.sh

The wrapper calls the published source code and uses environment variables to specify the simulation input parameter file and output directory.

## Parameter files

Simulation input parameter files are stored in:

input_parameters/

Analysis input parameter files are stored in:

input_parameters_analysis/

Figure 4 is separated into two conditions:

- no oligomer clearance
- with oligomer clearance

## Output and log organization

Outputs and logs are organized by manuscript figure.

Figure 3 outputs:
outputs/figure_3/

Figure 4 outputs:
outputs/figure_4/no_oligomer_clearance/
outputs/figure_4/with_oligomer_clearance/

Figure 5 outputs:
outputs/figure_5/

Logs are stored under:

logs/

## Provenance materials

The following materials are preserved:

- published repository tag and commit hash
- wrapper driver script
- SGE job-array scripts
- simulation input parameter files
- analysis input parameter files
- Julia version
- thread settings
- bounds-checking setting
- CRC node information through logs
- stdout and stderr logs
- timestamps
- raw simulation folders
- processed output files
- statistical comparison scripts
- final reproduction report

## Current status

This package is prepared for review before any CRC simulations are launched.

## External analysis wrappers

The analysis stage also follows the wrapper pattern. The published analysis scripts inside the v2.2.3 clone are not edited.

External analysis wrappers are stored in:

- analysis_wrappers/run_figure_3_analysis.jl
- analysis_wrappers/run_figure_4_no_oligomer_clearance_analysis.jl
- analysis_wrappers/run_figure_4_with_oligomer_clearance_analysis.jl
- analysis_wrappers/run_figure_5_analysis.jl

These wrappers read the analysis parameter files from input_parameters_analysis/ and call the published analysis scripts from the untouched repository clone.

## Analysis output convention

The external analysis wrappers create a `Compare_Simulations/` folder inside each figure-specific raw simulation directory. This mirrors the folder structure expected by the published analysis scripts without modifying the published v2.2.3 repository.

For example:

- outputs/figure_3/raw_simulations/Compare_Simulations/
- outputs/figure_4/no_oligomer_clearance/raw_simulations/Compare_Simulations/
- outputs/figure_4/with_oligomer_clearance/raw_simulations/Compare_Simulations/
- outputs/figure_5/raw_simulations/Compare_Simulations/

There is no package-level `analysis/` folder. External analysis logic is stored in `analysis_wrappers/`, while the published analysis code remains untouched in `published_repo_clone/FAIR_Implementation_ABM/Analysis/`.
