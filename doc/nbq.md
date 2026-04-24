## How to run a non-hydrostatic simulation

> In oneanic models this typically arises with horizontal scales of the order of 1 km resolved with grid intervals of order 100 m. https://data-croco.ifremer.fr/DOC/tutos-v1.2.pdf

### Compilation

There is a flag to turn on in `cppdefs.h`: 
```bash
define  NBQ
```

> NBQ : activate the non-Boussinesq and non-hydrostatic kernel

It is also possible to change the discretisation, for instance:
```bash
# undef UV_HADV_UP3
# undef  UV_HADV_UP5
# define  UV_HADV_WENO5
# undef  UV_HADV_TVD
```

>  Unfortunately, no advection scheme is perfect for all applications.

>  TVD and WENO5 schemes enable sharper shock predictions and as they preserve monotonicity
they do not generate spurious oscillations in the solution.

__Note:__ The WENO5 (_Weighted Essentially Non-Oscillatory_) advection scheme is a high-resolution, fifth-order accurate numerical method used to solve hyperbolic partial differential equations. It computes fluxes by forming a weighted average of three 3rd-order stencils, achieving high accuracy in smooth regions and reducing to 3rd-order near discontinuities to minimize oscillations.

WENO5 is widely used and robust spatial discretization for numerical solution of hyperbolic conservation laws (@https://doi.org/10.1137/050637868)

The tutorial also recommends to use `DIAG_CFL` : activate diagnostics of the CFL criteria, though it is not present in our version of the `cppdefs.h` file.

### Simulation

It is necessary to decrease the value of `dt[sec]` in the file `croco.in`.
In our application, `dt[sec]` was set to 540 for hydrostatic simulations, but has to be decreased to 120 for the non-hydrostatic configuration. 


### References

 Marshall, J., Hill, C., Perelman, L., & Adcroft, A. (1997). Hydrostatic, quasi‐hydrostatic, and nonhydrostatic ocean modeling. Journal of Geophysical Research: Oceans, 102(C3), 5733-5752.