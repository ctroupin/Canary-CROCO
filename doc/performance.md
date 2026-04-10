
# Performance & optimisation

## Compilation flags

The initial value for the Fortran compilation flags is:

```bash
FFLAGS1="-O2 -mcmodel=medium -fno-alias -i4 -r8 -fp-model precise -axSSE4.2,AVX`
```

We used different AI agents to try to optimise the flags according to `NIC5` caracteristics.

### Claude

`-O3 -mcmodel=medium -fno-alias -convert big_endian -i4 -r8 -fp-model fast=1 -ftz -march=core-avx2 -funroll-loops`

### Gemini

`-O3 -mcmodel=medium -fno-alias -convert big_endian -i4 -r8 -fp-model precise -align array64byte -ipo -mavx2`

### Grok

`-O3 -mcmodel=medium -shared-intel -fno-alias -convert big_endian -i4 -r8 -fp-model precise -align array64byte -ipo -march=znver2 -no-fma -ftz`

The following table details the meaning of your current flags and the recommended improvements for compiling CROCO on the [NIC5 cluster](https://www.ceci-hpc.be/news.html) (CÉCI).

#### Option meaning

Adapted from Gemini prompt:

| Flag                    | Category      | Meaning & Function |
|---|---|---|
| `-O3`                   | Optimization  | Enables aggressive optimizations, including loop transformations (fusion, blocking) and library-level optimizations. |
| `-mcmodel=medium`       | Memory        | Allows the program and its data to exceed 2GB. Essential for large oceanographic grids in CROCO. |
| `-fno-alias`            | Optimization  | Tells the compiler that independent pointers do not point to the same memory location, allowing better vectorization. |
| `-convert big_endian`   | Compatibility | Ensures unformatted files are read/written in big-endian format, matching standard CROCO data conventions. |
| `-i4`                   | Type Definition | Sets the default size of INTEGER to 4 bytes. |
| `-r8`                   | Type Definition | Sets the default size of REAL and COMPLEX to 8 bytes (double precision). |
| `-fp-model fast=1`      | Floating Point | (Current) Prioritizes speed over strict IEEE compliance. May lead to minor numerical drift. |
| `-fp-model precise `    | Floating Point | Ensures strict value safety and reproducibility, which is critical for climate/ocean models. |
| `-ftz`                  | Floating Point | "Flush-to-Zero": Treats very small (denormal) numbers as zero to avoid performance penalties. |
| `-march=core-avx2`      | Architecture | (Current) Tunes specifically for Intel Haswell/Broadwell CPUs; suboptimal for NIC5's AMD nodes. |
| `-mavx2`                | Architecture | Enables AVX2 instructions generically, which is compatible and efficient for AMD EPYC Rome. |
| `-funroll-loops`        | Optimization | Unrolls loops to reduce overhead and improve instruction-level parallelism. |
| `-ipo`                  | Optimization | Enables Interprocedural Optimization across different source files for better global efficiency. |
| `-align array64byte`    | Alignment    | Aligns arrays to 64-byte boundaries to match the cache line size of the AMD CPUs on `NIC5`. |

__Notes:__
1. While `-ipo` was working for a normal compilation, it creates an issue when working with `AGRIF` (`ld: AGRIF/libagrif.a: error adding symbols`). It that case it is necessary to remove the flag.
2. `-fp-model precise` is recommended over `-fp-model fast=1` if one wants to ensure reproducibility.
3. As we are working with AMD CPU, it's better to avoid standard Intel-specific flags like `-xHost`.

## MPI tiling

To test the run time we set up an experiment with only 5 time steps, no nesting, and no output file writing. There is still a short delay before the main time stepping, but it can be neglected for a normal run.

| NP_XI | NP_ETA | Time (s) `NIC5` | Time (s) `Lemaitre4`  | Comment  |
|-------|:------:|-----------------|------------|----------|
| 1     | 1      | 218             |            |   |
| 2     | 1      | 103             |            |   |
| 1     | 2      | 92              |            |   |
| 1     | 4      | 68              |            |   |
| 2     | 2      | 49              |            |   |
| 4     | 1      | 52              |            |   |
| 8     | 1      | 40              |            |   |
|       |        |                 |            |   |   
| 1     | 16     | 28              | 24         |   | 
| 2     | 8      | 29              | 26         |   |
| 4     | 4      | 25              | 31         |   |
| 8     | 2      | 29              | 38         |   |
| 16    | 1      | 42              | 56         |   |
|       |        |                 |            |   |  
| 1     | 32     | 19              | 26         | __Best configuration__  |
| 2     | 16     | > 15 minutes    | 27         | Not finished  |
| 4     | 8      | > 15 minutes    | 30         | Not finished  |
| 8     | 4      | 26              | 34         |   |
| 16    | 2      | 32              | 47         |   |
| 32    | 1      | 43              | 67         |   |
|       |        |                 |            |   |   
| 1     | 64     | ???             | ???        | Error in the input reading | 
| 2     | 32     | 22              | 53         |   |
| 4     | 16     | 25              | 59         | Reading mask file failed  |
| 8     | 8      | 29              | 62         |   | 
| 16    | 4      | 36              | 75         |   | 
| 32    | 2      | 39              | 107        |   | 
| 64    | 1      | 69              | 146        |   | 
|       |        |                 |            |   |   
| 2     | 64     | --              |            | Error in the input reading |
| 4     | 32     | 37              |            |  |
| 8     | 16     | 42              |            |  |
| 16    | 8      | 49              |            |  |
| 32    | 4      | 64              |            |  | 


## Working with `gfortran` 

The compilation is _easier_ since we don't compile the netCDF libraries but just load them.

Results with the `-O3` flag (to be include in the main table)

32  1   → not finished after 5 minutes
16  2   → not finished after 5 minutes
8   4   → not finished after 5 minutes
4   8   201
2   16  103
1   32  51

1   16  58  
2   8   100
4   4   161
8   2   314
16  1   not finished after 10 minutes!

- Mathematical Libraries: Intel Fortran integrates seamlessly with the Intel Math Kernel Library (MKL), which often outperforms other libraries like FFTW or OpenBLAS for linear algebra and fast Fourier transforms.
- ifx is significantly slower than ifort for certain complex numerical tasks.
- gfortran (the GNU compiler) is frequently faster for certain applications or on AMD hardware