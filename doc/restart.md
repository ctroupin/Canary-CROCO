## How to use restart files

When the time allocated on a cluster is limited (for instance on `NIC6`: 2 days), one has to be able to restart a run from when it finished.    
To this end, the restart files are created.

### Setting the `.in` files 

When you start a simulation using the initial files (`croco_ini.nc`, `croco_ini.nc`), you need to ensure that the value of `NRST` (frequency of restarts in number of time steps) is consistent between the different grids so that they are written at the same times.

For instance in our configuration, we have:
```bash
restart:          NRST, NRPFRST / filename
                   1800   5
/scratch/ulg/gher/ctroupin/run_gc_therese/output/croco_canary_rst.nc    
restart:          NRST, NRPFRST / filename
                   5400   5
/scratch/ulg/gher/ctroupin/run_gc_therese/output/croco_canary_rst.nc.1
restart:          NRST, NRPFRST / filename
                   16200   5
/scratch/ulg/gher/ctroupin/run_gc_therese/output/croco_canary_rst.nc.2
```
i.e., `NRST` is multiplied by 3 from one grid to its child.


### Check the restart files contain the same time instances

```bash
ncdump -v time -t croco_canary_rst.00005.nc | tail -3

 time = "2026-01-31", "2026-02-05" ;
}
ncdump -v time -t croco_canary_rst.00005.nc.1 | tail -3

 time = "2026-01-31", "2026-02-05" ;
}
ncdump -v time -t croco_canary_rst.00005.nc.2 | tail -3

 time = "2026-01-31", "2026-02-05" ;
```

### Edit the `.in` files

It is necessary to change the values corresponding to the initialisation (line after `initial: NRREC / filename`):
1. Edit the value of `NRREC`, for instance `NRREC=-1`
2. Edit the file name, for instance, instead of `croco_ini_nea_therese_mercator_Y2026M01.nc` we write `croco_canary_rst.00005.nc`

Concerning `NRREC`, the model documentation indicates this:

`NRREC`: Switch to indicate start or re-start from a previous solution. `NRREC` is the time index of the initial or restart NetCDF file assigned for initialization.
- If `NRREC=1` you are starting from an initial file.
- If `NRREC=X` with X a positive number, you are starting from the Xth time record in the restart file.
- If `NRREC` is negative (say `NRREC=-1`), the model will start from the most recent time record. That is, the initialization record is assigned internally.
