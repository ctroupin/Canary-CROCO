# NetCDF compilation on NIC6

For the compilation on `NIC6` computer, we used directly the pre-compiled libraries, available with the `module load` commands.

Note that for the CROCO compilation, you may want to work through an interactive job, allowing you to use a computing node.

## Start the interactive job

The slurm script look like:
```bash
#!/bin/bash
#SBATCH --job-name=JobNAME
#SBATCH --time=01:01:00 # hh:mm:ss
#
#SBATCH --ntasks=1
#SBATCH --nodes=1
#SBATCH --mem-per-cpu=1200 # megabytes
#SBATCH --partition=batch
#
#SBATCH --mail-user=ctroupin@uliege.be
#SBATCH --mail-type=ALL

# Start tmux
tmux new -d -s "$SLURM_JOB_ID"

# Run tmux commands to setup the session
tmux split-window -h # this will setup two panes, splitting the screen horizontally

# Run commands inside the Tmux session
tmux send-keys -t "$SLURM_JOB_ID" "echo hello world" Enter

# Finally, make job wait for user to connected
sleep 1h
```

The job is submitted with
```bash
sbatch interactive.sh 
```

and the connection (with the correct `JOBID`):
```bash
JOBID=79607; srun --jobid $JOBID --pty tmux a -t $JOBID
```

## Load the required modules

```bash
module --force purge
module load releases/2025b
module load netCDF/4.9.3-gompi-2025b
module load netCDF-Fortran/4.6.2-gompi-2025b
``` 

## Compile the CROCO code

Ensure that in `jobcomp`, the path to the source code is correct:
```bash
SOURCE1=${HOME}/croco-v2.1.3/OCEAN
```


```bash
cd /home/ulg/gher/ctroupin/croco-v2.1.3/OCEAN
./jobcomp
```

If the compilation is successful, you will see something like this:

```bash
    .,:looddddddd:            ,;'  
  .cdddo;;oo'....            .ldd; 
 ,ddddd,                    ;odoc. 
.oddddo:               .'';odoc    
'dddddd;':,  .;;  .;;. :ccdo;      
.oddddddddooooddoooddooodl.        
 .oddddddddddddddddddddddl;;       
  .,ldddddddddddddddddddoc:lolo'.. 
    ;ddc;::::::::::codo,     .';:, 
   .ccc             ,cc,           
                                   
CROCO is OK
```


> [!NOTE]
> When we test different tiling options, the different CROCO executables are renamed as `croco_8_4`, `croco_4_8`, `croco_2_16`, ...
