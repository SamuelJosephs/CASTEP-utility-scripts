#!/usr/bin/bash

castep=../bin/linux_x86_64_gfortran10--mpi/castep.mpi
f=Si
numMPIRanks=1

for arg in "$@"; do
        if [[ $arg = "clean" ]]; then
                rm ./*.castep ./*.bands ./*.cst_esp ./*.check ./*.castep_bin ./*.bib ./*.usp
                exit 0
        fi
done

mpirun -np $numMPIRanks  $castep $f
