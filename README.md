# MD Simulation & RosettaEnergy Analysis

This repository contains Molecular Dynamics (MD) simulation setups, execution scripts, and Rosetta energy analysis tools for various species.

## Project Structure

```text
.
├── MD Simulation/             # MD Simulation setups organized by species
│   ├── bombina/               # Bombina simulations
│   ├── bovine/                # Bovine simulations
│   ├── chicken/               # Chicken simulations
│   ├── human/                 # Human simulations
│   ├── mouse/                 # Mouse simulations
│   └── pig/                   # Pig simulations
│       └── [Each species folder contains]:
│           ├── Preparation/   # Setup files for ligands and receptors
│           │   ├── ligand/    # Ligand parameterization scripts 
│           │   ├── receptor/  # Receptor structure processing 
│           │   └── tleap/     # System building scripts 
│           └── run/           # Simulation execution and analysis
│               ├── Analysis/  # Post-simulation analysis results
│               │   ├── 1.RMSD/ # Root Mean Square Deviation scripts
│               │   ├── 2.RMSF/ # Root Mean Square Fluctuation scripts
│               │   ├── 3.CAVER/# Tunnel and cavity analysis
│               │   └── 4.GBSA/ # MMPBSA binding free energy calculation
│               ├── md_1, 2, 3 # Independent MD run directories
│               ├── *.in       # AMBER input files (min, heat, eql, md)
│               └── *.sh       # Submission and execution scripts
│
└── RosettaEnergy/             # Rosetta Energy calculations
    ├── apo structure/         # Input apo structures for energy calculation
    └── deltaG.py              # Script to calculate ΔG energy changes
```

## Directory Details

### MD Simulation
Each species folder is divided into `Preparation` and `run`.
- **Preparation**: Contains the necessary files for system building:
  - **ligand**: Shell scripts for ligand parameterization (e.g., Antechamber, Parmchk).
  - **receptor**: Structures processed through tools like H++ for optimal protonation states.
  - **tleap**: Input files for the `tleap` module to build the topology and coordinates, including ion concentration calculations.
- **run**: Contains the simulation input files (`.in`) and submission scripts (`.sh`).
  - **Analysis**: Organized by analysis type:
    - **1.RMSD**: `cpptraj` scripts for calculating stability.
    - **2.RMSF**: `cpptraj` scripts for calculating per-residue flexibility.
    - **3.CAVER**: Configuration for tunnel and channel detection.
    - **4.GBSA**: Input files for `MMPBSA.py` binding free energy analysis.
  - **md_1, 2, 3**: Working directories for replicate simulations.

### RosettaEnergy
- **apo structure**: Stores the crystal or modeled structures in their apo form.
- **deltaG.py**: A Python script designed to process energy outputs and calculate binding free energy changes.

## Usage

### Running MD Simulations
1. Navigate to the `MD Simulation/[species]/run` directory.
2. Execute the desired stage using the provided shell scripts (e.g., `bash heat.sh`, `bash NPT.sh`).
3. Monitor output in the `md_1`, `md_2`, etc., directories.

### Energy Analysis
1. Use the `RosettaEnergy/deltaG.py` script to analyze structure energies.
2. Ensure you have the necessary Rosetta environment configured.
