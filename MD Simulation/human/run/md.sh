export CUDA_VISIBLE_DEVICES=1

nohup pmemd.cuda -O -i md.in -o ./md_1/MD_200ns.out -p complex.parm7 -c Eql04-EqlOnlyStage03.rst7 \
-r ./md_1/MD_200ns.rst -inf ./md_1/MD_200ns.info -x ./md_1/MD_200ns.nc > ./md_1/nohup.out 2>&1 &