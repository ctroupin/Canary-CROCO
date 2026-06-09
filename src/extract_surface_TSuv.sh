#!/bin/bash

module load NCO

datadir="/scratch/ulg/gher/ctroupin/CROCO_FILES/run_gc_therese"
outputdir="${datadir}/surface_fields/"
mkdir -pv ${outputdir}

if [ -d "${datadir}" ]; then

    find ${datadir} -type f -maxdepth 1 -name "croco_canary_avg.*.nc.1" | while read -r crocofile; do

        datafile=$(basename ${crocofile})
        newfile="${datafile%.nc.1}_surf.nc"
        echo "${datafile} => ${newfile}"
        ncks -d s_rho,-1 -v temp,salt,u,v,lon_rho,lat_rho ${crocofile} ${outputdir}/${newfile}
    done
fi