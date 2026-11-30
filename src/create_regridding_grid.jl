using NCDatasets, DataStructures

longrid = -18.5:0.01:-9.5
latgrid = 26.:0.01:30.5

outputdir = "../input/"
mkpath(outputdir)
outputfile = joinpath(outputdir, "regulargrid.nc.1")
isfile(outputfile) ? rm(outputfile) : @debug("ok")

ds = NCDataset(outputfile, "c")

# Dimensions

ds.dim["lon"] = length(longrid)
ds.dim["lat"] = length(latgrid)

# Declare variables

nclongitude = defVar(ds,"lon", collect(longrid), ("lon",), attrib = OrderedDict(
    "units"                     => "degrees east",
))

nclatitude = defVar(ds,"lat", collect(latgrid), ("lat",), attrib = OrderedDict(
    "units"                     => "degrees north",
))

close(ds)

