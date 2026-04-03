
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



The `-axSSE4.2,AVX` is suggested by the [CECI documentation](https://support.ceci-hpc.be/doc/UsingSoftwareAndLibraries/CompilingSoftwareFromSources/#with-gcc)
According to our test, this hasn't a significant change in the run time.


### MPI tiling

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
| 32    | 1      | 47  (48) 42 43  | 67         |   |
| 16    | 2      | 36  (32)        | 47         |   |
| 8     | 4      | 28  (26)        | 34         |   |
| 4     | 8      | > 15 minutes    | 30         | Not finished  |
| 2     | 16     | > 15 minutes    | 27         | Not finished  |
| 1     | 32     | 19              | 26         |   |
|       |        |                 |            |   |   
| 1     | 64     | ???             | ???        | Error in the input reading | 
| 2     | 32     | 26  (25) 22     | 53         |   |
| 4     | 16     | 26  (fail) 25   | 59         |  Reading mask file failed  |
| 8     | 8      | 27  (28) 29     | 62         |   | 
| 16    | 4      | 34  (37) 36     | 75         |   | 
| 32    | 2      | 49   39         | 107        |   | 
| 64    | 1      | 69  (72)        | 146        |   | 
|       |        |                 |            |   |   
| 2     | 64     | --              |            | Error in the input reading |
| 4     | 32     | 37              |            |  |
| 8     | 16     | 42              |            |  |
| 16    | 8      | 49              |            |  |
| 32    | 4      | 64              |            |  | 