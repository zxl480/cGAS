export CUDA_VISIBLE_DEVICES=1

pmemd -O -i NPT.in -p complex.parm7 -c NVT.rst7 -o NPT_cpu.out -x NPT_cpu.nc -r NPT_cpu.rst7 -inf NPT_cpu.info -ref NVT.rst7 &&\
pmemd.cuda -O -i Eql03-EqlOnlyStage01.in -o Eql03-EqlOnlyStage01.out -p complex.parm7 -c NPT_cpu.rst7 -x Eql03-EqlOnlyStage01.nc -r Eql03-EqlOnlyStage01.rst7 -inf Eql03-EqlOnlyStage01.info -ref NPT_cpu.rst7 &&\
pmemd.cuda -O -i Eql04-EqlOnlyStage02.in -o Eql04-EqlOnlyStage02.out -p complex.parm7 -c Eql03-EqlOnlyStage01.rst7 -x Eql04-EqlOnlyStage02.nc -r Eql04-EqlOnlyStage02.rst7 -inf Eql04-EqlOnlyStage02.info -ref Eql03-EqlOnlyStage01.rst7 &&\
pmemd.cuda -O -i Eql04-EqlOnlyStage03.in -o Eql04-EqlOnlyStage03.out -p complex.parm7 -c Eql04-EqlOnlyStage02.rst7 -r Eql04-EqlOnlyStage03.rst7 -inf Eql04-EqlOnlyStage03.info -x Eql04-EqlOnlyStage03.nc -ref Eql04-EqlOnlyStage02.rst7