#!/bin/bash
pdb4amber -i ATP.pdb -o ATP_H.pdb --reduce
antechamber -i ATP_H.pdb -fi pdb -o ATP.mol2 -fo mol2 -c bcc -s 2 -nc -4 -rn ATP -at gaff2
parmchk2 -i ATP.mol2 -f mol2 -o ATP.frcmod