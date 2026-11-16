# NetCDF compilation on NIC5

Before the CROCO code compilation, it might be necessary to compile the netCDF library, in order to ensure that the compiler matches the one that will be used for CROCO (Intel compilers in this case).

The Intel Fortran compiler can be installed with:
```bash
sudo apt install intel-oneapi-compiler-fortran
```

Here we used the Intel compilers already available on the cluster. 

The netCDF compilation involves a few steps collected into a single script [compile_netCDF.sh](../src/compile_netCDF.sh).  

> [!NOTE]
> This script has been tested for the compilation on `NIC5` machine. Some adaptations have to be performed if it has to be executed on another machine.

This script calls `module` commands such as 
```bash
module load releases/2023b
module load intel-compilers
```
which allow one to use pre-installed software on the cluster. Those commands obviously depend on how the cluster manages the libraries (`slurm` is the workload manager for `NIC5` cluster)

> [!NOTE]
> For the compilation, we stick to HDF5 version 1.14.6, since issues were encountered with the version 2.0.0.

If the netCDF compilation is successful, you will find (among other files) two executables: 
- `nc-config` and 
- `nf-config`.

Running one of those files provide all the information concerning the compilation options used for netCDF (see example below). They are used in the `jobcomp` file to get the correct paths of the netCDF library.

```bash
$ ./nf-config --all

This netCDF-Fortran 4.5.2 has been built with the following features: 

  --cc        -> icc
  --cflags    ->  -I/home/ulg/gher/ctroupin/.local/ifx/include -I/home/ulg/gher/ctroupin/.local/ifx/include

  --fc        -> ifx
  --fflags    -> -I/home/ulg/gher/ctroupin/.local/ifx/include
  --flibs     -> -L/home/ulg/gher/ctroupin/.local/ifx/lib -lnetcdff -L/home/ulg/gher/ctroupin/.local/ifx/lib -lnetcdf -lnetcdf -lm 
  --has-f90   -> 
  --has-f03   -> yes

  --has-nc2   -> yes
  --has-nc4   -> yes

  --prefix    -> /home/ulg/gher/ctroupin/.local/ifx
  --includedir-> /home/ulg/gher/ctroupin/.local/ifx/include
  --version   -> netCDF-Fortran 4.5.2
```

