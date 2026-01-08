export CUDA_VISIBLE_DEVICES=0

nohup pmemd.cuda -O -i md.in -o ./md_2/MD_200ns.out -p complex.parm7 -c Eql04-EqlOnlyStage03.rst7 \
-r ./md_2/MD_200ns.rst -inf ./md_2/MD_200ns.info -x ./md_2/MD_200ns.nc > ./md_2/nohup.out 2>&1 &