using NCDatasets
using Test

function get_grid(grdfile::AbstractString)
    NCDataset(grdfile) do nc 
        longrid = nc["lon_rho"][:,:]
        latgrid = nc["lat_rho"][:,:]
        depth = nc["h"][:,:]
        @info(extrema(longrid));
        @info(extrema(latgrid));
        return longrid, latgrid, depth
    end
end

function get_grid_buld(blkfile::AbstractString)
    
    NCDataset(blkfile) do nc
        lon = nc["lon"][:]
        lat = nc["lat"][:]
        nlon = length(lon)
        nlat = length(lat)
        return lon, lat
    end
end 

function get_grid_ini(inifile::AbstractString)
    
    NCDataset(inifile) do nc
        field = nc["temp"][:,:,:,:]
        return size(field)[1], size(field)[2]
    end
end 

function get_grid_bnd(bndfile::AbstractString)
    
    NCDataset(bndfile) do nc
        return nc.dim["xi_rho"], nc.dim["eta_rho"]
    end
end 

function get_rect(longrid, latgrid)
    
    lonrect = reduce(vcat, (longrid[1,:], longrid[:,end], longrid[end,:], longrid[:,1], longrid[1,:]))
    latrect = reduce(vcat, (latgrid[1,:], latgrid[:,end], latgrid[end,:], latgrid[:,1], latgrid[1,:]));

    return lonrect, latrect
end

function read_field(resfile::AbstractString; varname::AbstractString = "temp")
    NCDataset(resfile) do nc
        field3D = nc[varname][:, :, 1, :]
        field3D[field3D.==0] .= NaN
        times = nc["time"][:]
        return field3D, times
    end
end

function extract_T(resfile::AbstractString)

    NCDataset(resfile) do nc
        thedates = nc["time"][:]
        T = nc["temp"][:, :, end, :]
        T[T.==0] .= NaN
        return thedates::Vector{DateTime}, T::Array{Float32,3}
    end
end

function add_json_coast(
    ax,
    jsonfile::AbstractString = "/media/ctroupin/T7Shield/data/Coastline/LaPalma_coast2.geojson",
)

    data = GeoJSON.read(read(jsonfile, String))
    for contour in data.geometry
        lines!.(ax, contour, color = :black, linewidth = 0.5) # 
    end
    return nothing
end