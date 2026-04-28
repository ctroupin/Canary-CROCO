
# Errors & debugging

This document aims to gather the errors encountered during the compilation and execution of the code.

## Error: Rank mismatch between actual argument ...

This error can appear when compiling the Fortran dependencies of the `croco_pytools`.      
It seems to be due to old Fortran code compiled with newer compiler.
 
### Error log

The error is repeated many times

```bash
Error: Rank mismatch between actual argument at (1) and actual argument at (2) (scalar and rank-1)
def_bry_file.F:59:63:

   51 |      &                                                       theta_s)
      |                                                             2  
......
   59 |      &                                                         Cs_r)
      |                                                               1
```

### Solution

Editing the file `Makedefs` (located in `prepro/Modules/tools_fort_routines/`) and adding these lines:
```bash
export FFLAGS="-fallow-argument-mismatch"
export FCFLAGS="-fallow-argument-mismatch"
```

## ld: AGRIF/libagrif.a: error adding symbols

This error occured while compiling the code with `AGRIF`.

### Error log

```bash
ld: AGRIF/libagrif.a: error adding symbols: archive has no index; run ranlib to add one
```

### Solution

The error was due to one of the compilation flag `-ipo`, which is meant to "Enables Interprocedural Optimization across different source files". Removing this flag from `jobcomp` was enough to solve the issue.


## ImportError: No module named 'h5py'

### Error log

```python
ImportError: No module named 'h5py', backend not available. Please install 'h5py' into your Python environment.
```
### Solution

The issue is mentioned in the CROCO forum (https://forum.croco-ocean.org/t/croco-pytools-new-release-planned-due-to-impact-of-copernicusmarine-latest-release-change-on-env/7556), yet their solution did not work for me.

```bash
conda install h5py netcdf-fortran netcdf4 python=3.11
```

## AttributeError: 'GridHolder' object has no attribute 'bicubic'

`pyinterp.bicubic()` has been deleted, a bicubic interpolation can now be performed using bivariate with method=“bicubic”.

### Error log

```python
python make_ini.py ibc_nea_therese.ini
  Read data type mercator
Reading CROCO grid: /media/ctroupin/T7Shield/CROCO_FILES/croco_grd_nea.nc
input prefix is: /media/ctroupin/T7Shield/CROCO_FILES/GLORYS_NEA//GLORYS
files list is:  ['/media/ctroupin/T7Shield/CROCO_FILES/GLORYS_NEA//GLORYS_Y2026M01.nc']
  Read sigma grid parameters from [Sigma_Params] :  {'theta_s': 7, 'theta_b': 2, 'N': 32, 'hc': 200}
-- Get ssh from /media/ctroupin/T7Shield/CROCO_FILES/GLORYS_NEA//GLORYS_Y2026M01.nc
  Read file(s):  /media/ctroupin/T7Shield/CROCO_FILES/GLORYS_NEA//GLORYS_Y2026M01.nc
  Input data extracted within  -44.25 _ 0.8333333 
                              21.083334 _ 51.333332
  Input data extracted within  -44.25 _ 0.8333333 
                              21.083334 _ 51.333332
  Input data extracted within  -44.25 _ 0.8333333 
                              21.083334 _ 51.333332
  Interpolate ssh
Traceback (most recent call last):
  File "/home/ctroupin/Projects/CROCO-Canary/croco_pytools-v2.0.3/prepro/make_ini.py", line 54, in <module>
    main()
  File "/home/ctroupin/Projects/CROCO-Canary/croco_pytools-v2.0.3/prepro/make_ini.py", line 50, in main
    croco.create_ini()
  File "/home/ctroupin/Projects/CROCO-Canary/croco_pytools-v2.0.3/prepro/Modules/croco_class.py", line 272, in create_ini
    self.ini = create_ini(self.config)
               ^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/ctroupin/Projects/CROCO-Canary/croco_pytools-v2.0.3/prepro/Modules/ibc_tools.py", line 256, in create_ini
    crocovars, _ = compute_ibc_core(
                   ^^^^^^^^^^^^^^^^^
  File "/home/ctroupin/Projects/CROCO-Canary/croco_pytools-v2.0.3/prepro/Modules/ibc_tools.py", line 538, in compute_ibc_core
    zeta, extrapolator_zeta = interp_horiz(
                              ^^^^^^^^^^^^^
  File "/home/ctroupin/Projects/CROCO-Canary/croco_pytools-v2.0.3/prepro/Modules/interp_tools.py", line 102, in interp_horiz
    tmpvar = val_interpolator.bicubic(
             ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/ctroupin/.miniconda3/envs/croco_pyenv/lib/python3.11/site-packages/pyinterp/backends/xarray.py", line 318, in __getattr__
    return getattr(self._instance, name)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: 'GridHolder' object has no attribute 'bicubic'
```

### Solution

This was addressed in the CROCO forum: https://forum.croco-ocean.org/t/croco-pytools-update-of-pyinterp-feb-2026/7592

In practice to solve the issue we ran:
```bash
conda install conda-forge::pyinterp=2025.8.1
```
or
```bash
micromamba install conda-forge::pyinterp=2025.8.1
```

## MPI: PMI server not found

### Error log

```bash
MPI startup(): PMI server not found. Please set I_MPI_PMI_LIBRARY variable if it is not a singleton case.
MP` startup(): PMI server not found. Please set I_MPI_PMI_LIBRARY variable if it is not a singleton case.
...
```

### Solution

In the job file, set the value of `I_MPI_PMI_LIBRARY` variable:
```bash
export I_MPI_PMI_LIBRARY=/usr/lib64/libpmi2.so
```

## MPI: Fatal error in PMPI_Init

### Error log

```bash
Abort(1091087) on node 0 (rank 0 in comm 0): Fatal error in PMPI_Init: Other MPI error, error stack:
MPIR_Init_thread(136):
MPID_Init(939).......:
MPIR_pmi_init(168)...: PMI2_Job_GetId returned 14
Abort(1091087) on node 0 (rank 0 in comm 0): Fatal error in PMPI_Init: Other MPI error, error stack:
MPIR_Init_thread(136):
MPID_Init(939).......:
...
```

### Solution

Set the value of `I_MPI_PMI` 
```bash
export I_MPI_PMI=pmi2
export I_MPI_PMI_LIBRARY=/usr/lib64/libpmi2.so
```

and run the code with the option `--mpi=pmi2`:
```bash
srun --mpi=pmi2 croco_nea crocoNIC5_NEA_32.in
```

## NetCDF: nf_get_vara netCDF error code =  -57

This error was only obtained when running the code using 64 CPUs and with `NP_XI=1` and `NP_ETA=64`.     

### Error log

```bash
 NF_FREAD ERROR: nf_get_vara netCDF error code =  -57  mynode =   0


 GET_GRID - error while reading variable: h
            in grid netCDF file: CROCO_FILES/run_nea/croco_grd_nea.nc


 MAIN - number of records written into history  file(s):    0
        number of records written into restart  file(s):    0
        number of records written into averages file(s):    0


 ERROR: Abnormal termination: netCDF INPUT


 NF_FREAD ERROR: nf_get_vara netCDF error code =  -40  mynode =  63
```

It seems that the `h` variable cannot be read (even if it present in the netCDF).

### Solution

Recompile using another tiling (for instance `NP_XI=2` and `NP_ETA=32`)

## Compilation: warning #5117: Bad # preprocessor line

### Error log

```bash
AGRIF_YOURFILES/modmpp.f90(2): warning #5117: Bad # preprocessor line
# 0 "<built-in>"
---^
```

### Solution

It is recommended to use the `-fpp` option, however this change doesn't help.

It seems the files written by AGRIF have unusual form, which can trigger the warning.

## Assertion `status == UCS_OK' failed

### Error log

```bash
[nic5-w020:837662:0:837662]        rndv.c:2360 Assertion `status == UCS_OK' failed
forrtl: error (76): Abort trap signal
```

```
[1768218704.881578] [nic5-w020:837662:0]          rcache.c:887  UCX  ERROR failed to insert region 0x58d9f30 [0x48ace40..0x48fff40]: Element already exists
[1768218704.883218] [nic5-w020:837662:0]          rcache.c:887  UCX  ERROR failed to insert region 0x58e6d60 [0x48ace40..0x48fff40]: Element already exists
[1768218704.883306] [nic5-w020:837662:0]          ucp_mm.c:62   UCX  ERROR failed to register address 0x48ace40 (host) length 340224 on md[4]=mlx5_0: Element already exists (md supports: host)
```

### Solution

Not easily reproduced.

## srun: error: Invalid --distribution specification

### Error log

```bash
srun: error: Invalid --distribution specification
```

### Solution

There was a mispelling in the command:
```bash
srun -mpi=pmi2
```
there should be a double dash before `mpi`!! 


## NotImplementedError: LateralFill currently supports only 2D masks.

This message appears when we try to generate the forcing file using the Python toolbox and apply it on an ECMWF file containing the necessary variables.

### Error log

```python
NotImplementedError: LateralFill currently supports only 2D masks.
```

In addition there is a warning about the missing time dimension, that can be solved by renaming `valid_time` into `time`.

### Solution

Not found yet.

## Transport retry count exceeded on mlx5_0:1/IB

### Error log

```bash
slurmstepd: error: Detected 1 oom-kill event(s) in StepId=10238881.0. Some of your processes may have been killed by the cgroup out-of-memory handler.
srun: error: nic5-w052: task 13: Out Of Memory
slurmstepd: error: Detected 1 oom-kill event(s) in StepId=10238881.0. Some of your processes may have been killed by the cgroup out-of-memory handler.
slurmstepd: error: Detected 1 oom-kill event(s) in StepId=10238881.0. Some of your processes may have been killed by the cgroup out-of-memory handler.
[nic5-w050:2213736:0:2213736] ib_mlx5_log.c:171  Transport retry count exceeded on mlx5_0:1/IB (synd 0x15 vend 0x81 hw_synd 0/0)
```

### Solution 

Not easily reproducible.

### ERROR 1: PROJ: proj_create_from_database: Open of /home/ctroupin/miniconda3/envs/croco_pyenv/share/proj failed


When running the first cell of the notebook:
```python
%matplotlib widget  
%load_ext autoreload
%autoreload 2

import os
# Import custom modules
from Modules.croco_class import CROCO
```

## forrtl: severe (71): integer divide by zero

```bash
forrtl: severe (71): integer divide by zero
Image              PC                Routine            Line        Source
libpthread-2.28.s  00001471ACEA8CF0  Unknown               Unknown  Unknown
croco_2_32_agrif2  00000000008B7DEE  Unknown               Unknown  Unknown
croco_2_32_agrif2  00000000008B7DAA  Unknown               Unknown  Unknown
croco_2_32_agrif2  00000000008B7901  Unknown               Unknown  Unknown
croco_2_32_agrif2  00000000004BB31E  Unknown               Unknown  Unknown
croco_2_32_agrif2  00000000004BAFD9  Unknown               Unknown  Unknown
croco_2_32_agrif2  00000000004BAE57  Unknown               Unknown  Unknown
croco_2_32_agrif2  0000000000BC19F7  Unknown               Unknown  Unknown
croco_2_32_agrif2  0000000000BC1A6B  Unknown               Unknown  Unknown
croco_2_32_agrif2  0000000000BBF350  Unknown               Unknown  Unknown
croco_2_32_agrif2  0000000000466E88  Unknown               Unknown  Unknown
croco_2_32_agrif2  00000000004664F1  Unknown               Unknown  Unknown
croco_2_32_agrif2  00000000004084CD  Unknown               Unknown  Unknown
libc-2.28.so       00001471AB2E9D85  __libc_start_main     Unknown  Unknown
croco_2_32_agrif2  00000000004083EE  Unknown               Unknown  Unknown
```

### Solution

The `croco.in.1` file was not created (for the nested domain).

##  CHECKDIMS ERROR: inconsistent size of dimension 'xi_rho':  698 (must be  704).

### Solution

The initial conditions were created with a wrong version of the grid.

## NF_FREAD ERROR: nf_get_vara netCDF error code

See discussion here: https://forum.croco-ocean.org/t/netcdf-error-in-cluster/731

### Error log

```bash
 NF_FREAD ERROR: nf_get_vara netCDF error code =  -40  mynode = 127

 GET_GRID - error while reading variable: h
            in grid netCDF file: CROCO_FILES/run_nea/croco_grd_nea.nc
```
The message is repeated several times. The error code can be -40 or -57.

### Solution

It seems it also depends on the tiling.

## free(): invalid pointer

This error occurred while running CROCO on NIC5.

### Error log

```bash
free(): invalid pointer
srun: error: nic5-w063: task 31: Aborted (core dumped)
```

### Solution

Not found yet.

## NF_FWRITE ERROR: nf_put_vara netCDF error code = 122 mynode = 0

This error happened during a run after several corect time steps. 

### Error log

```bash
WRT_HIS ERROR while writing variable 'hbbl' into history file.
           Time record:     1   netCDF error code 122    mynode =  31

 NF_FWRITE ERROR: nf_put_vara netCDF error code =  122  mynode =  31
```

### Solution

It seems that the memory quota was exceeded, hence the variables could not be written to a netCDF file.


## WRT_HIS ERROR: Cannot synchronize/close history netCDF file.

Same as before

## Error in opening the compiled module file.  Check INCLUDE paths. 

Error arising when compiling the code with AGRIF option on `Lemaitre4` cluster.

### Error log

```bash
insert_node_.f(13): error #7002: Error in opening the compiled module file.  Check INCLUDE paths.   [AGRIF_TYPES]
      use Agrif_Types, only : Agrif_tabvars
----------^
insert_node_.f(13): error #6580: Name in only-list does not exist or is not accessible.   [AGRIF_TABVARS]
      use Agrif_Types, only : Agrif_tabvars
------------------------------^
insert_node_.f(139): error #7002: Error in opening the compiled module file.  Check INCLUDE paths.   [AGRIF_TYPES]
      use Agrif_Types, only : Agrif_tabvars
----------^
insert_node_.f(139): error #6580: Name in only-list does not exist or is not accessible.   [AGRIF_TABVARS]
      use Agrif_Types, only : Agrif_tabvars
------------------------------^
insert_node_.f(248): error #7002: Error in opening the compiled module file.  Check INCLUDE paths.   [AGRIF_TYPES]
      use Agrif_Types, only : Agrif_tabvars
----------^
insert_node_.f(248): error #6580: Name in only-list does not exist or is not accessible.   [AGRIF_TABVARS]
      use Agrif_Types, only : Agrif_tabvars
------------------------------^
compilation aborted for insert_node_.f (code 1)
gmake: *** [Makedefs:17: insert_node.o] Error 1
```

Before this error there is another one related to the AGRIF module compilation:
```bash
AGRIF_FILES/modgrids.F90(3): error #7002: Error in opening the compiled module file.  Check INCLUDE paths.   [AGRIF_TYPES]
    use Agrif_Types
--------^
AGRIF_FILES/modgrids.F90(74): error #6457: This derived type name has not been declared.   [AGRIF_PROC_LIST]
    type(Agrif_Proc_List)              :: proc_def_list             !< List of procs that will integrate this grid
---------^
AGRIF_FILES/modgrids.F90(75): error #6457: This derived type name has not been declared.   [AGRIF_PROC_LIST]
    type(Agrif_Proc_List)              :: proc_def_in_parent_list   !< List of procs that will integrate this grid (defined as in the parent grid)
---------^
AGRIF_FILES/modgrids.F90(76): error #6457: This derived type name has not been declared.   [AGRIF_PROC_LIST]
    type(Agrif_Proc_List)              :: required_proc_list        !< List of procs that are required for this grid
---------^
AGRIF_FILES/modgrids.F90(111): error #6457: This derived type name has not been declared.   [AGRIF_PROC_LIST]
    type(Agrif_Proc_List) :: proclist
---------^
AGRIF_FILES/modgrids.F90(40): error #6457: This derived type name has not been declared.   [AGRIF_VARIABLE]
    type(Agrif_Variable),   dimension(:), allocatable :: tabvars    !< List of grid variables
---------^
AGRIF_FILES/modgrids.F90(41): error #6457: This derived type name has not been declared.   [AGRIF_VARIABLE_C]
    type(Agrif_Variable_c), dimension(:), allocatable :: tabvars_c  !< List of character grid variables
---------^
AGRIF_FILES/modgrids.F90(42): error #6457: This derived type name has not been declared.   [AGRIF_VARIABLE_R]
    type(Agrif_Variable_r), dimension(:), allocatable :: tabvars_r  !< List of real      grid variables
---------^
AGRIF_FILES/modgrids.F90(43): error #6457: This derived type name has not been declared.   [AGRIF_VARIABLE_L]
    type(Agrif_Variable_l), dimension(:), allocatable :: tabvars_l  !< List of logical   grid variables
---------^
AGRIF_FILES/modgrids.F90(44): error #6457: This derived type name has not been declared.   [AGRIF_VARIABLE_I]
    type(Agrif_Variable_i), dimension(:), allocatable :: tabvars_i  !< List of integer   grid variables
---------^
AGRIF_FILES/modgrids.F90(72): error #6457: This derived type name has not been declared.   [AGRIF_RECTANGLE]
    type(Agrif_Rectangle),  pointer    :: rect_in_parent => NULL()
---------^
AGRIF_FILES/modgrids.F90(85): error #6457: This derived type name has not been declared.   [AGRIF_VARIABLES_LIST]
    type(Agrif_Variables_List), pointer :: variables => NULL()
---------^
AGRIF_FILES/modgrids.F90(40): error #6404: This name does not have a type, and must have an explicit type.   [TABVARS]
    type(Agrif_Variable),   dimension(:), allocatable :: tabvars    !< List of grid variables
---------------------------------------------------------^
AGRIF_FILES/modgrids.F90(41): error #6404: This name does not have a type, and must have an explicit type.   [TABVARS_C]
    type(Agrif_Variable_c), dimension(:), allocatable :: tabvars_c  !< List of character grid variables
---------------------------------------------------------^
AGRIF_FILES/modgrids.F90(42): error #6404: This name does not have a type, and must have an explicit type.   [TABVARS_R]
    type(Agrif_Variable_r), dimension(:), allocatable :: tabvars_r  !< List of real      grid variables
---------------------------------------------------------^
AGRIF_FILES/modgrids.F90(43): error #6404: This name does not have a type, and must have an explicit type.   [TABVARS_L]
    type(Agrif_Variable_l), dimension(:), allocatable :: tabvars_l  !< List of logical   grid variables
---------------------------------------------------------^
AGRIF_FILES/modgrids.F90(44): error #6404: This name does not have a type, and must have an explicit type.   [TABVARS_I]
    type(Agrif_Variable_i), dimension(:), allocatable :: tabvars_i  !< List of integer   grid variables
---------------------------------------------------------^
AGRIF_FILES/modgrids.F90(72): error #6404: This name does not have a type, and must have an explicit type.   [RECT_IN_PARENT]
    type(Agrif_Rectangle),  pointer    :: rect_in_parent => NULL()
------------------------------------------^
AGRIF_FILES/modgrids.F90(85): error #6404: This name does not have a type, and must have an explicit type.   [VARIABLES]
    type(Agrif_Variables_List), pointer :: variables => NULL()
-------------------------------------------^
compilation aborted for AGRIF_YOURFILES/modgrids.f90 (code 1)
```


```bash
$ ifx --version
ifx (IFX) 2023.2.0 20230721
Copyright (C) 1985-2023 Intel Corporation. All rights reserved.
```
(both for `NIC5` and for `lemaitre4`)



## make: Circular par_pisces.mod <- par_pisces.o dependency dropped.


### Error log

```bash
make: Circular par_pisces.mod <- par_pisces.o dependency dropped.
m2c    -o par_pisces.o par_pisces.mod
make: m2c: Command not found
make: *** [<builtin>: par_pisces.o] Error 127
rm par_pisces.mod
```

icx: error: unknown argument: '-no-prec-div'


## UCX  ERROR failed to insert region

[1777320049.865034] [lm4-w003:2341734:0]          rcache.c:887  UCX  ERROR failed to insert region 0x3a35000 [0x3907740..0x39ad940]: Element already exists

corrupted size vs. prev_size

