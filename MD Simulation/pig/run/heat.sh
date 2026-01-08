export CUDA_VISIBLE_DEVICES=1
pmemd.cuda -O -i NVT.in -p complex.parm7 -c min2.rst7 -o NVT.out -x NVT.nc -r NVT.rst7 -inf NVT.info -ref min2.rst7
