# Parameter Recovery Notes for Figure 3 and Figure 4 Reproduction Runs

This document records the provenance of the figure-specific input parameter files used for the Figure 3 and Figure 4 reproduction runs. It was added to make explicit where each figure-specific value came from and to distinguish values inherited from the published v2.2.3 repository default parameter file from values reconstructed for the published figure conditions.

The three parameter files covered here are:

1. `input_parameters/figure_3/Input_Parameters.csv`
2. `input_parameters/figure_4/Input_Parameters_Figure4_NoOligomerClearance.csv`
3. `input_parameters/figure_4/Input_Parameters_Figure4_WithOligomerClearance.csv`

## Source of values inherited from the published v2.2.3 default parameter file

For all three Figure 3/Figure 4 parameter files, values not explicitly listed as figure-specific changes below were inherited from the published v2.2.3 repository default parameter file:

`published_repo_clone/FAIR_Implementation_ABM/Input_Parameters.csv`

This includes the baseline lattice size, initial monomer counts, no-crowding settings, reaction probabilities, and output directory setting unless otherwise noted for a specific figure condition.

## Clarification of `Lattice_Size = 3`

Although the parameter description may appear to imply a simple cubic lattice with `3^3 = 27` sites, the implementation generates a face-centered cubic (FCC) lattice rather than a simple cubic lattice.

In the published source code, `Generate_Coordinates(Lattice_Size)` loops over the unit cells and calls `Add_Position` for each cell. `Add_Position` adds the 8 corner coordinates and 6 face-centered coordinates for each FCC unit cell. These coordinates are stored as unique keys in `Locations_and_States_Dict`, so duplicate coordinates shared across neighboring cells are overwritten.

To verify the implemented lattice size, I ran the published source code with `Lattice_Size = 3`, zero native monomers, zero aggregate-prone monomers, and no obstacles, then counted the number of unique keys in `Locations_and_States_Dict`. This returned 172 unique FCC coordinates. Therefore, initializing 15 native monomers and 15 aggregate-prone monomers, for 30 total monomers, does not oversubscribe the implemented lattice.

## Figure-specific timestep setting: `MAX_NumberMovements = 1000`

The published v2.2.3 repository default parameter file uses:

`MAX_NumberMovements = 1000`

The originally executed Figure 3 and Figure 4 simulations also used:

`MAX_NumberMovements = 1000`

To preserve exact correspondence between the originally executed simulations, deposited parameter files, and described reproduction workflow, the Figure 3 and Figure 4 reproduction parameter files retain `MAX_NumberMovements = 1000`.

The published Figure 3 and Figure 4 panels focus on the first 300 timesteps. Therefore, the analysis and figure-comparison workflow should display or compare the 0–300 timestep range while retaining the originally executed 1000-timestep simulation setting.

This applies to all three Figure 3/Figure 4 parameter files covered by this document.

## Figure 4 oligomer-clearance condition

The Figure 4 no-oligomer-clearance parameter file keeps the published v2.2.3 default value:

`Probability_of_Oligomer_Removal = 0`

The Figure 4 with-oligomer-clearance parameter file uses:

`Probability_of_Oligomer_Removal = 0.05`

This value defines the oligomer-clearance condition shown in the published Figure 4 comparison. All other parameter values in the with-clearance file match the published v2.2.3 default parameter file, and the shared figure-specific timestep setting now retains the originally executed value of `MAX_NumberMovements = 1000`.

## Summary of figure-specific differences from the v2.2.3 default parameter file

| Parameter file | Differences from `published_repo_clone/FAIR_Implementation_ABM/Input_Parameters.csv` |
|---|---|
| `input_parameters/figure_3/Input_Parameters.csv` | Matches the originally executed timestep setting: `MAX_NumberMovements = 1000` |
| `input_parameters/figure_4/Input_Parameters_Figure4_NoOligomerClearance.csv` | Matches the originally executed timestep setting: `MAX_NumberMovements = 1000` |
| `input_parameters/figure_4/Input_Parameters_Figure4_WithOligomerClearance.csv` | `Probability_of_Oligomer_Removal = 0.05` instead of `0`; matches the originally executed timestep setting: `MAX_NumberMovements = 1000` |

