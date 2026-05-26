# Proposed Reproduction Run Plan

## Objective

The objective is to regenerate manuscript Figures 3, 4, and 5 using the published FAIR_Implementation_ABM repository version v2.2.3, without modifying the published source code.

## Code version

All simulations will use a fresh clone of the published repository.

Repository:
FAIR_Implementation_ABM

Published version/tag:
v2.2.3

Pinned commit hash:
a7801f6d13fe9354a46e7958dc5c12da3c77f3dd

Clone location:
published_repo_clone/FAIR_Implementation_ABM

No files inside the cloned repository will be edited.

## Execution strategy

The simulations will be launched using the wrapper pattern.

The wrapper lives outside the published repository and contains:

- wrapper/Run_Simulations.jl
- wrapper/submit_figure_3_job_array.sh
- wrapper/submit_figure_4_no_oligomer_clearance_job_array.sh
- wrapper/submit_figure_4_with_oligomer_clearance_job_array.sh
- wrapper/submit_figure_5_job_array.sh

The wrapper calls the published source code but does not modify it.

## Environment

The CRC job scripts will document:

- Julia version: julia/1.10.2
- JULIA_NUM_THREADS: 1
- Bounds checking: --check-bounds=yes
- CRC queue: long
- SGE parallel environment: smp 1
- CRC node: recorded in job logs using hostname

## Manuscript methods documentation

The revised manuscript Methods section will explicitly document the non-default launch conditions used for the reproduction runs. In particular, the Methods will state that simulations were executed on the Notre Dame CRC using Julia 1.10.2, `JULIA_NUM_THREADS=1`, and `--check-bounds=yes`. The Methods will also state that simulations were launched as single-threaded SGE job-array tasks, with the CRC node recorded in the job logs using `hostname`.

These details are especially important for Figure 5 because it is a runtime benchmark. A reader who runs the v2.2.3 repository under different Julia launch conditions, thread counts, or bounds-checking settings may not reproduce the same runtime values.

## Figure-specific organization

### Figure 3

Simulation input parameters:
input_parameters/figure_3/Input_Parameters.csv

Analysis input parameters:
input_parameters_analysis/figure_3/Input_Parameters_Analysis.csv

Wrapper job script:
wrapper/submit_figure_3_job_array.sh

Raw outputs:
outputs/figure_3/raw_simulations/

Processed outputs:
outputs/figure_3/processed_outputs/

Logs:
logs/figure_3/stdout/
logs/figure_3/stderr/

### Figure 4: No oligomer clearance

Simulation input parameters:
input_parameters/figure_4/Input_Parameters_Figure4_NoOligomerClearance.csv

Analysis input parameters:
input_parameters_analysis/figure_4/Input_Parameters_Analysis_Figure4_NoOligomerClearance.csv

Wrapper job script:
wrapper/submit_figure_4_no_oligomer_clearance_job_array.sh

Raw outputs:
outputs/figure_4/no_oligomer_clearance/raw_simulations/

Processed outputs:
outputs/figure_4/no_oligomer_clearance/processed_outputs/

Logs:
logs/figure_4/no_oligomer_clearance/stdout/
logs/figure_4/no_oligomer_clearance/stderr/

### Figure 4: With oligomer clearance

Simulation input parameters:
input_parameters/figure_4/Input_Parameters_Figure4_WithOligomerClearance.csv

Analysis input parameters:
input_parameters_analysis/figure_4/Input_Parameters_Analysis_Figure4_WithOligomerClearance.csv

Wrapper job script:
wrapper/submit_figure_4_with_oligomer_clearance_job_array.sh

Raw outputs:
outputs/figure_4/with_oligomer_clearance/raw_simulations/

Processed outputs:
outputs/figure_4/with_oligomer_clearance/processed_outputs/

Logs:
logs/figure_4/with_oligomer_clearance/stdout/
logs/figure_4/with_oligomer_clearance/stderr/

### Figure 5

Simulation input parameters:
input_parameters/figure_5/Input_Parameters.csv

Analysis input parameters:
input_parameters_analysis/figure_5/Input_Parameters_Analysis.csv

Wrapper job script:
wrapper/submit_figure_5_job_array.sh

Raw outputs:
outputs/figure_5/raw_simulations/

Processed outputs:
outputs/figure_5/processed_outputs/

Logs:
logs/figure_5/stdout/
logs/figure_5/stderr/

## Parameter handling

Each reproduction condition has a separate simulation input parameter file stored under input_parameters/.

Each figure also has a corresponding analysis input parameter file stored under input_parameters_analysis/.

The simulation job scripts set:

- FAIR_ABM_PARAMETER_FILE
- FAIR_ABM_OUTPUT_DIR

This allows the published source code to be run with figure-specific parameter files and output directories without editing the repository.

## FAIR-compliance gap handling

### Gap 1: FAIR_Repo is not identical to published v2.2.3

This will be addressed by not using FAIR_Repo to generate the manuscript figures. Instead, a fresh clone of the published v2.2.3 repository will be used.

### Gap 2: The published source code must remain unchanged

This will be addressed by preserving the cloned v2.2.3 repository as an untouched source-code copy. No edits will be made inside the published repository clone.

### Gap 3: CRC execution materials must be auditable

This will be addressed by storing all wrapper scripts, job scripts, logs, simulation input parameter files, analysis input parameter files, timestamps, raw outputs, processed outputs, and comparison scripts in this reproduction package.

The package is organized by Figure 3, Figure 4, and Figure 5 so each manuscript result can be audited separately.

## Reproduction criteria

Because the ABM is stochastic, exact point-by-point agreement is not expected unless the original random seeds and execution environment are identical. Reproduction criteria will therefore be figure-specific.

### Figures 3 and 4: time-course reproduction criteria

Figures 3 and 4 will be evaluated using time-course and summary-statistic comparisons.

A Figure 3 or Figure 4 condition will be considered reproduced if:

1. The qualitative trend matches the published figure.
2. The reproduced mean trajectories agree with the published figure data within a predefined tolerance.
3. Summary metrics such as final value, area under the curve, and milestone times agree within an accepted tolerance.

Proposed thresholds for Figures 3 and 4:

- Final values: within 5-10%
- Area under the curve: within 5-10%
- Milestone times T25/T50/T75/T100: within 10-15%
- Mean trajectory: within the published uncertainty band for most sampled timesteps, when uncertainty bands are available

### Figure 5: runtime benchmark reproduction criteria

Figure 5 will be evaluated separately because it is a runtime benchmark rather than a biological time-course figure.

The Figure 5 reproduction run will be compared against the published benchmark using runtime-specific statistics across the 300 independent simulation tasks, including:

- Mean runtime per task
- Standard deviation of runtime
- Coefficient of variation
- Median runtime
- Interquartile range
- Visual comparison of the reproduced and published runtime distributions

Figure 5 will be considered reproduced if the reproduced mean runtime and runtime spread are consistent with the published benchmark within coauthor-approved tolerance thresholds. If appropriate, an additional distributional comparison or equivalence test may be used to compare the reproduced runtime distribution against the published distribution.

The final acceptance thresholds for Figures 3, 4, and 5 will be reviewed and approved by the coauthors, with Conner specifically asked to weigh in on the Figure 5 runtime benchmark criteria before full CRC execution.

## Current status

This reproduction package is prepared for review before any CRC simulations are launched.

## External analysis wrappers

Analysis will also follow the wrapper pattern. The published analysis scripts inside published_repo_clone/FAIR_Implementation_ABM/Analysis/ will not be edited.

External analysis wrappers are stored in:

- analysis_wrappers/run_figure_3_analysis.jl
- analysis_wrappers/run_figure_4_no_oligomer_clearance_analysis.jl
- analysis_wrappers/run_figure_4_with_oligomer_clearance_analysis.jl
- analysis_wrappers/run_figure_5_analysis.jl

These wrappers read analysis parameter files from input_parameters_analysis/ and call the published analysis scripts from the untouched v2.2.3 repository clone.

Figure-specific analysis workspaces are stored in:

- analysis_workspaces/figure_3/
- analysis_workspaces/figure_4/no_oligomer_clearance/
- analysis_workspaces/figure_4/with_oligomer_clearance/
- analysis_workspaces/figure_5/

This preserves the published analysis code while allowing figure-specific analysis inputs, outputs, and provenance materials to be audited externally.
