# Input Parameter Condition Manifest

This file records the proposed simulation input parameter files and analysis input parameter files for the Figure 3, Figure 4, and Figure 5 reproduction runs.

## Current status

These parameter files have been reviewed and updated for the proposed Figure 3, Figure 4, and Figure 5 reproduction runs. The Figure 3 and Figure 4 simulation input parameter files were revised to match the recovered or reconstructed published figure conditions before CRC execution; their provenance is documented in `provenance/parameter_recovery.md`. The Figure 5 parameter file was customized to match the original runtime benchmark condition.

The published source code will not be edited. Any figure-specific or condition-specific parameter changes will be made only in the copied files stored under input_parameters/ and input_parameters_analysis/.

## Figure-specific parameter files

| Figure | Condition | Simulation parameter file | Analysis parameter file | Output folder | Status |
|---|---|---|---|---|---|
| Figure 3 | Main Figure 3 condition | input_parameters/figure_3/Input_Parameters.csv | input_parameters_analysis/figure_3/Input_Parameters_Analysis.csv | outputs/figure_3/raw_simulations/ | Pinned reproduction parameter file |
| Figure 4 | No oligomer clearance | input_parameters/figure_4/Input_Parameters_Figure4_NoOligomerClearance.csv | input_parameters_analysis/figure_4/Input_Parameters_Analysis_Figure4_NoOligomerClearance.csv | outputs/figure_4/no_oligomer_clearance/raw_simulations/ | Pinned reproduction parameter file |
| Figure 4 | With oligomer clearance | input_parameters/figure_4/Input_Parameters_Figure4_WithOligomerClearance.csv | input_parameters_analysis/figure_4/Input_Parameters_Analysis_Figure4_WithOligomerClearance.csv | outputs/figure_4/with_oligomer_clearance/raw_simulations/ | Pinned reproduction parameter file |
| Figure 5 | Main Figure 5 condition | input_parameters/figure_5/Input_Parameters.csv | input_parameters_analysis/figure_5/Input_Parameters_Analysis.csv | outputs/figure_5/raw_simulations/ | Pinned reproduction parameter file |

## Notes

The simulation job scripts set FAIR_ABM_PARAMETER_FILE and FAIR_ABM_OUTPUT_DIR.

This allows the published v2.2.3 source code to be called without modifying the cloned repository.

The analysis parameter files are preserved separately so that figure-generation and post-processing settings can also be audited.

If a figure requires multiple conditions, the parameter files should be expanded using clear names such as:

- Input_Parameters_Figure3_Condition1.csv
- Input_Parameters_Analysis_Figure3_Condition1.csv
- Input_Parameters_Figure4_NoOligomerClearance.csv
- Input_Parameters_Analysis_Figure4_NoOligomerClearance.csv
- Input_Parameters_Figure4_WithOligomerClearance.csv
- Input_Parameters_Analysis_Figure4_WithOligomerClearance.csv
- Input_Parameters_Figure5_Condition1.csv
- Input_Parameters_Analysis_Figure5_Condition1.csv
