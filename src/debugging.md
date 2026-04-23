ERROR: LoadError: UndefVarError: `ExponentialCoordinate` not defined in `Main`
Suggestion: check for spelling errors or missing imports.
Stacktrace:
 [1] top-level scope
   @ ~/Projects/GranCanaria-Wake/src/antarctic.jl:39
 [2] include(mapexpr::Function, mod::Module, _path::String)
   @ Base ./Base.jl:307
 [3] top-level scope
   @ REPL[4]:1
in expression starting at /home/ctroupin/Projects/GranCanaria-Wake/src/antarctic.jl:39



julia> heatmap(grid.immersed_boundary.bottom_height)
ERROR: ArgumentError: 
    Conversion failed for Heatmap (With conversion trait CellGrid()) with args:
        Tuple{Field{Center, Center, Nothing, Nothing, LatitudeLongitudeGrid{Float64, Periodic, Bounded, Bounded, Oceananigans.Grids.StaticVerticalDiscretization{OffsetArrays.OffsetVector{Float64, StepRangeLen{Float64, Base.TwicePrecision{Float64}, Base.TwicePrecision{Float64}, Int64}}, OffsetArrays.OffsetVector{Float64, StepRangeLen{Float64, Base.TwicePrecision{Float64}, Base.TwicePrecision{Float64}, Int64}}, Float64, Float64}, Float64, Float64, OffsetArrays.OffsetVector{Float64, StepRangeLen{Float64, Base.TwicePrecision{Float64}, Base.TwicePrecision{Float64}, Int64}}, OffsetArrays.OffsetVector{Float64, StepRangeLen{Float64, Base.TwicePrecision{Float64}, Base.TwicePrecision{Float64}, Int64}}, Float64, Float64, OffsetArrays.OffsetVector{Float64, StepRangeLen{Float64, Base.TwicePrecision{Float64}, Base.TwicePrecision{Float64}, Int64}}, OffsetArrays.OffsetVector{Float64, StepRangeLen{Float64, Base.TwicePrecision{Float64}, Base.TwicePrecision{Float64}, Int64}}, OffsetArrays.OffsetVector{Float64, CuArray{Float64, 1, CUDA.DeviceMemory}}, OffsetArrays.OffsetVector{Float64, CuArray{Float64, 1, CUDA.DeviceMemory}}, OffsetArrays.OffsetVector{Float64, CuArray{Float64, 1, CUDA.DeviceMemory}}, OffsetArrays.OffsetVector{Float64, CuArray{Float64, 1, CUDA.DeviceMemory}}, Float64, Float64, GPU{CUDABackend}, Int64}, Tuple{Colon, Colon, Colon}, OffsetArrays.OffsetArray{Float64, 3, CuArray{Float64, 3, CUDA.DeviceMemory}}, Float64, FieldBoundaryConditions{BoundaryCondition{Oceananigans.BoundaryConditions.Periodic, Nothing}, BoundaryCondition{Oceananigans.BoundaryConditions.Periodic, Nothing}, Oceananigans.BoundaryConditions.NoFluxBoundaryCondition, Oceananigans.BoundaryConditions.NoFluxBoundaryCondition, Nothing, Nothing, Nothing, @NamedTuple{bottom_and_top::Nothing, south_and_north::KernelAbstractions.Kernel{CUDABackend, KernelAbstractions.NDIteration.StaticSize{(16, 16)}, KernelAbstractions.NDIteration.StaticSize{(1440, 1)}, typeof(Oceananigans.BoundaryConditions.gpu__fill_south_and_north_halo!)}, west_and_east::KernelAbstractions.Kernel{CUDABackend, KernelAbstractions.NDIteration.StaticSize{(254, 1)}, Oceananigans.Utils.OffsetStaticSize{(1:254, 1:1)}, typeof(Oceananigans.BoundaryConditions.gpu__fill_periodic_west_and_east_halo!)}}, @NamedTuple{bottom_and_top::Tuple{Nothing, Nothing}, south_and_north::Tuple{Oceananigans.BoundaryConditions.NoFluxBoundaryCondition, Oceananigans.BoundaryConditions.NoFluxBoundaryCondition}, west_and_east::Tuple{BoundaryCondition{Oceananigans.BoundaryConditions.Periodic, Nothing}, BoundaryCondition{Oceananigans.BoundaryConditions.Periodic, Nothing}}}}, Nothing, Nothing}} 
    Got converted to: Tuple{Field{Center, Center, Nothing, Nothing, LatitudeLongitudeGrid{Float64, Periodic, Bounded, Bounded, Oceananigans.Grids.StaticVerticalDiscretization{OffsetArrays.OffsetVector{Float64, StepRangeLen{Float64, Base.TwicePrecision{Float64}, Base.TwicePrecision{Float64}, Int64}}, OffsetArrays.OffsetVector{Float64, StepRangeLen{Float64, Base.TwicePrecision{Float64}, Base.TwicePrecision{Float64}, Int64}}, Float64, Float64}, Float64, Float64, OffsetArrays.OffsetVector{Float64, StepRangeLen{Float64, Base.TwicePrecision{Float64}, Base.TwicePrecision{Float64}, Int64}}, OffsetArrays.OffsetVector{Float64, StepRangeLen{Float64, Base.TwicePrecision{Float64}, Base.TwicePrecision{Float64}, Int64}}, Float64, Float64, OffsetArrays.OffsetVector{Float64, StepRangeLen{Float64, Base.TwicePrecision{Float64}, Base.TwicePrecision{Float64}, Int64}}, OffsetArrays.OffsetVector{Float64, StepRangeLen{Float64, Base.TwicePrecision{Float64}, Base.TwicePrecision{Float64}, Int64}}, OffsetArrays.OffsetVector{Float64, CuArray{Float64, 1, CUDA.DeviceMemory}}, OffsetArrays.OffsetVector{Float64, CuArray{Float64, 1, CUDA.DeviceMemory}}, OffsetArrays.OffsetVector{Float64, CuArray{Float64, 1, CUDA.DeviceMemory}}, OffsetArrays.OffsetVector{Float64, CuArray{Float64, 1, CUDA.DeviceMemory}}, Float64, Float64, GPU{CUDABackend}, Int64}, Tuple{Colon, Colon, Colon}, OffsetArrays.OffsetArray{Float64, 3, CuArray{Float64, 3, CUDA.DeviceMemory}}, Float64, FieldBoundaryConditions{BoundaryCondition{Oceananigans.BoundaryConditions.Periodic, Nothing}, BoundaryCondition{Oceananigans.BoundaryConditions.Periodic, Nothing}, Oceananigans.BoundaryConditions.NoFluxBoundaryCondition, Oceananigans.BoundaryConditions.NoFluxBoundaryCondition, Nothing, Nothing, Nothing, @NamedTuple{bottom_and_top::Nothing, south_and_north::KernelAbstractions.Kernel{CUDABackend, KernelAbstractions.NDIteration.StaticSize{(16, 16)}, KernelAbstractions.NDIteration.StaticSize{(1440, 1)}, typeof(Oceananigans.BoundaryConditions.gpu__fill_south_and_north_halo!)}, west_and_east::KernelAbstractions.Kernel{CUDABackend, KernelAbstractions.NDIteration.StaticSize{(254, 1)}, Oceananigans.Utils.OffsetStaticSize{(1:254, 1:1)}, typeof(Oceananigans.BoundaryConditions.gpu__fill_periodic_west_and_east_halo!)}}, @NamedTuple{bottom_and_top::Tuple{Nothing, Nothing}, south_and_north::Tuple{Oceananigans.BoundaryConditions.NoFluxBoundaryCondition, Oceananigans.BoundaryConditions.NoFluxBoundaryCondition}, west_and_east::Tuple{BoundaryCondition{Oceananigans.BoundaryConditions.Periodic, Nothing}, BoundaryCondition{Oceananigans.BoundaryConditions.Periodic, Nothing}}}}, Nothing, Nothing}}
    Heatmap requires to convert to argument types Tuple{Union{AbstractVector{T} where T<:Real, Makie.EndPoints, AbstractMatrix{T} where T<:Real}, Union{AbstractVector{T} where T<:Real, Makie.EndPoints, AbstractMatrix{T} where T<:Real}, AbstractMatrix{<:Union{Float32, Float64, ColorTypes.Colorant}}}, which convert_arguments didn't succeed in.
    To fix this overload convert_arguments(P, args...) for Heatmap or CellGrid() and return an object of type Tuple{Union{AbstractVector{T} where T<:Real, Makie.EndPoints, AbstractMatrix{T} where T<:Real}, Union{AbstractVector{T} where T<:Real, Makie.EndPoints, AbstractMatrix{T} where T<:Real}, AbstractMatrix{<:Union{Float32, Float64, ColorTypes.Colorant}}}.`

Stacktrace:
 [1] argument_error(PTrait::CellGrid, P::Type, args::Tuple{Field{…}}, user_kw::Dict{Symbol, Any}, converted::Tuple{Field{…}})
   @ Makie ~/.julia/packages/Makie/4JW9B/src/compute-plots.jl:698
 [2] (Heatmap)(user_args::Tuple{Field{Center, Center, Nothing, Nothing, LatitudeLongitudeGrid{…}, Tuple{…}, OffsetArrays.OffsetArray{…}, Float64, FieldBoundaryConditions{…}, Nothing, Nothing}}, user_attributes::Dict{Symbol, Any})
   @ Makie ~/.julia/packages/Makie/4JW9B/src/compute-plots.jl:746
 [3] _create_plot(F::Function, attributes::Dict{Symbol, Any}, args::Field{Center, Center, Nothing, Nothing, LatitudeLongitudeGrid{…}, Tuple{…}, OffsetArrays.OffsetArray{…}, Float64, FieldBoundaryConditions{…}, Nothing, Nothing})
   @ Makie ~/.julia/packages/Makie/4JW9B/src/figureplotting.jl:328
 [4] #heatmap#39
   @ ~/.julia/packages/Makie/4JW9B/src/recipes.jl:517 [inlined]
 [5] heatmap(args::Field{Center, Center, Nothing, Nothing, LatitudeLongitudeGrid{…}, Tuple{…}, OffsetArrays.OffsetArray{…}, Float64, FieldBoundaryConditions{…}, Nothing, Nothing})
   @ Makie ~/.julia/packages/Makie/4JW9B/src/recipes.jl:515
 [6] top-level scope
   @ REPL[6]:1
Some type information was truncated. Use `show(err)` to see complete types.


ERROR: LoadError: Out of GPU memory trying to allocate 1.738 GiB
Effective GPU memory usage: 99.03% (7.589 GiB/7.664 GiB)
Memory pool usage: 892.714 MiB (1.688 GiB reserved)

Stacktrace:
  [1] _pool_alloc
    @ ~/.julia/packages/CUDA/wPaDI/src/memory.jl:666 [inlined]
  [2] macro expansion
    @ ~/.julia/packages/CUDA/wPaDI/src/memory.jl:623 [inlined]
  [3] macro expansion
    @ ./timing.jl:461 [inlined]
  [4] pool_alloc
    @ ~/.julia/packages/CUDA/wPaDI/src/memory.jl:622 [inlined]
  [5] (::CUDA.var"#650#651"{CUDA.DeviceMemory, Int64})()
    @ CUDA ~/.julia/packages/CUDA/wPaDI/src/array.jl:92
  [6] cached_alloc(f::CUDA.var"#650#651"{CUDA.DeviceMemory, Int64}, key::Tuple{UnionAll, CuDevice, DataType, Int64})
    @ GPUArrays ~/.julia/packages/GPUArrays/w335n/src/host/alloc_cache.jl:36
  [7] CuArray{Float64, 2, CUDA.DeviceMemory}(::UndefInitializer, dims::Tuple{Int64, Int64})
    @ CUDA ~/.julia/packages/CUDA/wPaDI/src/array.jl:91
  [8] CuArray
    @ ~/.julia/packages/CUDA/wPaDI/src/array.jl:437 [inlined]
  [9] CuArray
    @ ~/.julia/packages/CUDA/wPaDI/src/array.jl:442 [inlined]
 [10] CuArray
    @ ~/.julia/packages/CUDA/wPaDI/src/array.jl:451 [inlined]
 [11] on_architecture
    @ ~/.julia/packages/Oceananigans/S5GVJ/ext/OceananigansCUDAExt.jl:68 [inlined]
 [12] set_to_array!(u::Field{Center, Center, Nothing, Nothing, LatitudeLongitudeGrid{…}, Tuple{…}, OffsetArrays.OffsetArray{…}, Float32, FieldBoundaryConditions{…}, Nothing, Nothing}, a::Matrix{Float64})
    @ Oceananigans.Fields ~/.julia/packages/Oceananigans/S5GVJ/src/Fields/set!.jl:102
 [13] set!(u::Field{Center, Center, Nothing, Nothing, LatitudeLongitudeGrid{…}, Tuple{…}, OffsetArrays.OffsetArray{…}, Float32, FieldBoundaryConditions{…}, Nothing, Nothing}, a::Matrix{Float64})
    @ Oceananigans.Fields ~/.julia/packages/Oceananigans/S5GVJ/src/Fields/set!.jl:35
 [14] _regrid_bathymetry(target_grid::LatitudeLongitudeGrid{…}, metadata::Metadatum{…}; height_above_water::Nothing, minimum_depth::Int64, interpolation_passes::Int64, major_basins::Int64)
    @ ClimaOcean.Bathymetry ~/.julia/packages/ClimaOcean/CynaM/src/Bathymetry.jl:122
 [15] _regrid_bathymetry
    @ ~/.julia/packages/ClimaOcean/CynaM/src/Bathymetry.jl:89 [inlined]
 [16] #regrid_bathymetry#1
    @ ~/.julia/packages/ClimaOcean/CynaM/src/Bathymetry.jl:81 [inlined]
 [17] regrid_bathymetry
    @ ~/.julia/packages/ClimaOcean/CynaM/src/Bathymetry.jl:73 [inlined]
 [18] #regrid_bathymetry#3
    @ ~/.julia/packages/ClimaOcean/CynaM/src/Bathymetry.jl:148 [inlined]
 [19] top-level scope
    @ ~/Projects/GranCanaria-Wake/src/antarctic.jl:73
 [20] include(mapexpr::Function, mod::Module, _path::String)
    @ Base ./Base.jl:307
 [21] top-level scope
    @ REPL[31]:1
in expression starting at /home/ctroupin/Projects/GranCanaria-Wake/src/antarctic.jl:73
Some type information was truncated. Use `show(err)` to see complete types.
