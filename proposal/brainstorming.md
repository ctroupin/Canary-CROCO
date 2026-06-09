# Problem to solve

"Effect of climate changes on the dynamics of the Canary Current Upwelling System"

- Climate change = large scale (time & space) modification of the global ocean and atmosphere dynamics
- Particular focus on the wind, which is responsible for many processes around the islands
- Recently strong (extreme) wind events like Storm Therese, with strong winds and precipitations

# What we know now?

## Context

- Canary islands in the Canary Current
- Canary upwelling system, one of the 4 main EBUS → productivity
- Islands perturbation of the general flow (atmospheric & oceanic) → wakes, difference of vegetation, eddies, filaments (@SANGcoaRA)
- Coastal upwelling creating by Trade winds → sensitivity to wind (@BAKUN)
- Upwelling filaments → export upwelled water toward the open ocean
- Interactions with the eddies
- Eddies transport water properties over long distance (including chlorophyll-a concentration)
- Recent event with intense precipitation, leading to river runoffs (not usual in the area)

# What could be the solution

- Numerical modelling with high spatial resolution (on the scale of an island)
- Different atmospheric forcing from different scenarios and also sensitivity experiments 

## Implementation

1. Model implementation in the past → validation for periods where we have more data than now 
2. Simulations of 3 specific events: Delta (2005), Hermine (2021) and Therese (2026)
3. Sensitivity experiments → what happens if the wind direction is modified (angle with respect to the islands etc)
4. Simulations with climate scenarios → need to dig much deeper for this part

### Diagnostics

- Surface temperature → only a facet of the problem but also complex area translating the air-sea interactions, interactions with the coast etc
- Salinity with specific FOCUS on river mouths → not a lot of in situ measurements, satellite imagery not enough resolution
- Mixed layer depth: variable that summarises different variables and processes (ocean & atmosphere), not easy to capture properly 
- Eddy tracking → detection of eddies based on sea-level anomalies → test on GLORYS, IBI model, atlimetry (AVISO) + numerical model results


# Why do we want to solve that?

- Complex and rich areas in terms of oceanography
- Different scales at play: climate scale, general circulation (Canary current), coastal upwelling mesoscale (eddies) + filaments, eddy instability
- Influence of wind is well known (compare vegatations sotavento vs barlovento) on land, but what happens in the ocean?
- Having a validated, small-scale model is a necessity : biological impaact (not addressed here but see section about Open Science)
- Impact on eddy generation by the island for instance goes beyond the island dynamics


# MISC

## Choice of the code

CROCO = evolution of ROMS, widely used for high-resolution modelling (including in my thesis)
Large user community
Non-hydrostatic option (to check if that makes sense)
Use of AGRIF for the nesting (Adaptative Grid Refinement in Fortran)
Possibility of 2-way nesting → child grid brings back information to the parent grid

## Papers

1. Comparison of eddy properties in the Canary Islands using alimetry, global and regional modlls 
2. Impact of tropical storms on the water properties of the Canary Islands: a numerical study
3. Downscaling of climate scenarios in the Canary Islands: the impact of wind

## Datasets

Results from the experiments made available in netCDF format adopting existing technologies for their distribution (Thredds, ERDDAP, STAC, ...)

## Code

The CROCO code is open source hence it is not necessary to re-publish it, but will publish all the configuation files (param.h, cppdefs.h) in order to ensure the reproduciblity (other researchers can run the same simulation or start from our work to have their own simulations)

# The group

GHER 
→ part of FOCUS research unit, dedicated to oceanic and freshwater → good context for discussion
→ long expertise in numerical modelling and process studies 
→ processing of satellite measurements (in particular SST but not only!) → 
→ strong involment on the European Scene with projects related to data analysis, data assimilation and open science

Usage of computing resources from the CÉCI → used shared resources 
Compilation of the code on machine adapted to MPI
- NIC5: 
- Lemaitre4: 

GHER lack of expertise in collection of in situ measurementrs but:
- existing knowledge by other groups and labs in the same research unit
- collaboration with different research units at the University of Las Palmas de Gran Canaria → cite them


Table with projects and assets

Assets                  & Project name  & Objective                                     & 
Open science + FAIRness & FAIR-EASE     & Deployment of data anaysis tools on the cloud & 
                        & EMODnet       & Data exchange, data processing                & 
                        & SeaDataCloud  &                                               & 
                        & PHIDIAS       & High-performance computing                    & 


## Questions to solve?

### Already existing models in the area? 

There was a lot of modelling effort by the ULPGC (Mason et al.) but more focused on climatological (vs. inter-annual) forcing, and also process-oriented studies (Troupin et al.). Study by Yeray Santana, with the goal to couple with a biogeochemical model.
In a more operational frame, the Spanish Harbour authority (Puertos del Estado) runs simulations over small regions since their main focus is one harbours and also more oriented toward the forecast and the wave-related variables. Different context and objectives, yet it can be usefeul for comparison purposes.

### CROCO and not ROMS or another model? 

CROCO is a modelling system with a code that was developed from ROMS. 
ROMS has proven a solid, widely used model for high-resolution modelling of the ocean, in particular in coastal zones.
The code is free and open source, in line with our general desire to have a fully open project.

#### The main assets of CROCO for our project
- Open source and community driven
- Optimised for HPC
- evolution of ROMS-AGRIF

In addition we have a previous experience with ROMS, allowing us to deal with the steep learning curve at the beginning

#### Main advantages of CROCO vs ROMS

- non hydrostatic capability → to be tested (what about the computation time and resources?)
- online nesting (vs offline nesting: the nesting in done after the main run, the initial and boundary conditions need to be extracted from the parent solution, then the new simulai(ion can be run.)) The online nesting allows for a child model that feeds back to the parent model.

The non hydrostatic is particulary relevant when one deals with small-scale (submesoscale) processes, typically when the horizontal scale is not negligible with respect to the vertical scale or when the vertical acceleration is not negligible when compared to the gravity. For the simulations at the scale of an island, typically 300 meters by 300 meters horizontally. 

https://croco-ocean.gitlabpages.inria.fr/croco_doc/model/model.appendices.romscompare.html

#### Why the GLORYS model instead of the IBI model?

The Irish-Biscay-Iberia model has a finer resolution than the global model GLORYS, yet it seems it doesn't properly reproduce fine-scale features, in particular the eddies generated south of the islands.

CHECK with Borja & Francis about that to see if this is true. → yes but unpublished result.
Maybe a publication: "eddy census in the Canary Islands regions using altimetry, regional and global models."

Limit of the IBI domain too close to the Islands west and south, making it difficult to study the eddy generation.

Rivers?

## Eddy tracking

- Already several different algorithms for the detection of eddies, usually based on sea-level anomalies (from model or from altimetry). 
- Chose an algorithm that we know has been previously, successfuly used in the region of interest (). Comparing different algorithm not in the scope of this work, would not bring additional value.
AI-based eddy detection? Not sure it would be useful. CHECK IF EXISTS

# Work packages

The work is organised around four workpackages, three of them are successive, one of them if continueus.

WP1: code compilation, installation, deployment, preparation onf input files, configuration on HPC infrastructure (CÉCI), simulations, optimisation, validation, sensitivity.
WP2: simlulation around specific events. Analysis of atmospheric forcing. 
WP3: simulation using climate change forcing.
WP4: publication & outreach


## WP4 Publication & outreach

Along the project time line, ensure the visibility of the outcome and the availability of the results.
Ensure FAIRness of the model configuration. Reroducibility. Enhance trust in the result and in the science in general.
Publication of scientific results → scientific journal
Publication of configuration and scripts for input files → GitHub
Publication of output files (netCDF) + versioning → Zenodo



Persons to contacts


Baptiste Moure      & IMEDEA        & Fine-scale numerical modelling
Nikos               & SOCIB         & Submesoscale in situ experiments (gliders etc)
Mar Benavides       & Southampton   & Biology
Borja               & ULPGC         & Eddies 
Francis             & ULPGC         & Process studies






## Storm Delta

November 2005
- wind gust : 152 km/h at the airport of La Palma and close to 250 km/h in the Izaña observatory (2,360 m altitude),

CO2

### ESTOC

European Time Series Oceanographic Station of the Canary Islands (ESTOC) located 60 nautical miles north of Gran Canaria and with a depth of 3,670 metres.


Validation & diagnostics

spatial/surface → Sea surface temperature → checking if range and structures are correct
time series → ESTOC, Puertos del Estado → time variations, specific events
profiles → thermocline etc
eddy detection → Eddy corridor (Sangrà et al.; https://www.sciencedirect.com/science/article/abs/pii/S0967063709001733)



pip install setuptools
pip install zarr

Why this eddyTracker? 
- Already experience with it

### Modelling efforts

previous modelling effort focused on process studies using a climatological forcing

10.1175/JPO-D-17-0156.1
Vertical Velocity Dynamics and Mixing in an Anticyclone near the Canary Islands 
→ using existing model by Mason et al. 2009 & 2010

10.1175/JPO-D-16-0235.1
Ageostrophic Secondary Circulation in a Subtropical Intrathermocline Eddy 
→ PUMP campaign, eddy

10.3389/fmars.2026.1757436
Oceanward surface transport from the NW African upwelling zone by coastal jet detachment and filaments


## Usage

Particle tracking (OceanParcels) 




LelloucheJ.-M.GreinerE.Le GalloudecO.GarricG.RegnierC.DrevillonM.et al. (2018). Recent updates to the Copernicus Marine Service global ocean monitoring and forecasting real-time 112° high-resolution system. Ocean. Sci.14, 1093–1126. doi: 10.5194/os-14-1093-2018

DelandmeterP.van SebilleE. (2019). The Parcels v2.0 Lagrangian framework: new field interpolation schemes. Geosci. Model. Dev.12, 3571–3584. doi: 10.5194/gmd-12-3571-2019

AznarR.SotilloM. G.CailleauS.LorenteP.LevierB.Amo-BaladrónA.et al. (2016). Strengths and weaknesses of the CMEMS forecasted and reanalyzed solutions for the Iberia–Biscay–Ireland (IBI) waters. J. Mar. Syst.159, 1–14. doi: 10.1016/j.jmarsys.2016.02.007
