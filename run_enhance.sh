#! /bin/bash

./vtr_flow/scripts/run_vtr_flow.py $1 $2 -start vpr -end vpr --max_router_iterations 1500 --pres_fac_mult 1 --initial_pres_fac 5 --acc_fac 5
