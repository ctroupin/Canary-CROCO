
## Result processing

Various commands that could be useful for the result analysis.

### Subsetting

Often we only want to have the results at the surface:

 
```bash
module load NCO
ncks -d s_rho,-1 croco_canary_avg.nc last_avg.nc 
```
 
or at the surface for the last time step:
```bash
module load NCO
ncks -d time,-1, -d s_rho,-1 croco_canary_avg.nc last_avg.nc 
```

for instance
```bash
ncks -d time,-1, -d s_rho,-1 croco_canary_avg.00085.nc last_00085.nc
ncks -d time,-1, -d s_rho,-1 croco_canary_avg.00085.nc.1 last_00085.nc.1
```

If we want to only extract the temperature:
```bash
ncks -v temp croco_canary_avg.00085.nc temp_croco_canary_avg.00085.nc
```

```bash
ncks -v temp -d s_rho,-1 croco_canary_avg.00085.nc.1 ok.nc
```

All this is packed in the script [../src/extract_surface_temp.sh](extract_surface_temp.sh).

## Create animation

### Install `ffmpeg`

### 

1. Create one figure per time step
2. Run command:
```bash
ffmpeg -framerate 24 -pattern_type glob -i "*_nest.png" -c:v libx264 -preset slow -crf 18 -pix_fmt yuv420p croco_anim.mp4
```