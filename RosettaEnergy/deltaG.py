import pyrosetta
from pyrosetta import init, pose_from_pdb
from pyrosetta.rosetta.core.scoring import ScoreFunctionFactory

# Initialize PyRosetta
init()

# Path to your WT PDB file (predicted via AlphaFold)
wt_pdb_file = "/home/lzl_jy/Desktop/gyc/3.Rosetta/apo structure/mouse.pdb"

# Path to your mutant PDB file (assuming you have it, replace with actual path if available)
mutant_pdb_file = "/home/lzl_jy/Desktop/gyc/3.Rosetta/apo structure/bombina.pdb"

# Create pose objects from PDB files
wt_pose = pose_from_pdb(wt_pdb_file)
mutant_pose = pose_from_pdb(mutant_pdb_file)

# Define a score function (use appropriate one for your task, e.g., ref2015, talaris2014)
scorefxn = ScoreFunctionFactory.create_score_function("ref2015")

# Score the WT structure
wt_score = scorefxn(wt_pose)

# Score the mutant structure
mutant_score = scorefxn(mutant_pose)

# Print the energy scores
print(f"Energy of WT structure: {wt_score}")
print(f"Energy of mutant structure: {mutant_score}")

# Calculate and print the energy difference
energy_difference = mutant_score - wt_score
print(f"Energy difference (mutant - WT): {energy_difference}")
