#!/bin/bash
pdb4amber -i GTP.pdb -o GTP_H.pdb --reduce
antechamber -i GTP_H.pdb -fi pdb -o GTP.mol2 -fo mol2 -c bcc -s 2 -nc -4 -rn GTP -at gaff2
parmchk2 -i GTP.mol2 -f mol2 -o GTP.frcmod