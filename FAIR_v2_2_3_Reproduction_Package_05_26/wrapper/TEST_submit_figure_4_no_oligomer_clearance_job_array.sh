#!/bin/bash

#$ -N TEST_FAIR_v223_fig4_no_clearance
#$ -q long
#$ -pe smp 1
#$ -t 1-2
#$ -cwd
#$ -o ../logs/figure_4/no_oligomer_clearance/stdout
#$ -e ../logs/figure_4/no_oligomer_clearance/stderr

module load julia/1.10.2

echo "Figure 4 reproduction job: no oligomer clearance"
echo "Job started on: $(date)"
echo "Running on node: $(hostname)"
echo "SGE task ID: ${SGE_TASK_ID}"
echo "NSLOTS: ${NSLOTS}"
echo "Julia version:"
julia --version

export JULIA_NUM_THREADS=1

export FAIR_ABM_PARAMETER_FILE="$(cd .. && pwd)/input_parameters/figure_4/Input_Parameters_Figure4_NoOligomerClearance.csv"
export FAIR_ABM_OUTPUT_DIR="$(cd .. && pwd)/outputs/figure_4/no_oligomer_clearance/raw_simulations"

julia --check-bounds=yes Run_Simulations.jl ${SGE_TASK_ID}

echo "Job finished on: $(date)"
