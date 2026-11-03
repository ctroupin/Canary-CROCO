# Compilation on the `NIC6` cluster

## Load modules

```bash
module purge
module load 
module load netCDF/4.9.3-gompi-2025b
module load netCDF-Fortran/4.6.2-gompi-2025b
```
## Get source code

```bash
wget https://gitlab.inria.fr/croco-ocean/croco/-/archive/v2.1.3/croco-v2.1.3.tar.gz
cd /home/ulg/gher/ctroupin/croco-v2.1.3/OCEAN
``` 

## Get Python toolbox

```bash
wget https://gitlab.inria.fr/croco-ocean/croco_pytools/-/archive/v2.0.6/croco_pytools-v2.0.6.tar.gz
```

In `jobcomp`: ensure that the path to the source code is correct
```bash
SOURCE1=${HOME}/croco-v2.1.3/OCEAN
``` 
