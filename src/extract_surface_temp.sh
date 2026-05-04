#!/bin/bash

module load NCO

datadir="/scratch/ulg/gher/ctroupin/CROCO_FILES/run_gc_therese/"
outputdir="${datadir}/temperature/"
mkdir -pv ${outputdir}

if [ -d "${datadir}" ]; then

    find ${datadir} -type f -maxdepth 1 -name "croco_canary_avg.*.nc.2" | while read -r crocofile; do
        #echo "${crocofile}"
        outputfile="${outputdir}/temp_$(basename ${crocofile})"
        #echo "${outputfile}"
        ncks -v temp -d s_rho,-1 ${crocofile} ${outputfile}

    done

else
    echo "Directory does not exist"
fi
