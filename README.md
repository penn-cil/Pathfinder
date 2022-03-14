# Enhanced Pathfinder

PathFinder routing algorithm has been reported to have a large variation in routing quality under different routing orders. We have confirmed this in our evaluation as shown in the table.

<table>
   <tr><th rowspan = '2'> Benchmark <th colspan='3'> Critical Path Delay (ns) <th colspan='3'> Minimal Channel Width
   <tr>                             <td> Sorted <td> Not Sorted <td> Reversed <td> Sorted <td> Not Sorted <td> Reversed
   <tr> <th rowspan='1'> arm_core   <td> 27.22 <td> 20.07 (-26.3%) <td> 19.81 (-27.2%) <td> 98 <td> 100 <td> 102   
   <tr> <th rowspan='1'> bgm        <td> 23.05 <td> 32.90 (+42.7%) <td> 20.86 (-9.48%) <td> 76 <td> 74 <td> 76
   <tr> <th rowspan='1'> blob_merge <td> 17.12 <td> 15.43 (-9.82%) <td> 15.49 (-9.51%) <td> 58 <td> 58 <td> 60
   <tr> <th rowspan='1'> boundtop   <td> 3.55 <td>  3.55  (0.00%) <td> 3.55 (0.00%) <td> 38 <td> 38 <td> 38
   <tr> <th rowspan='1'> ch_intrinsics   <td> 2.72 <td> 2.72 (0.00%) <td> 2.72 (0.00%) <td> 46 <td> 46 <td> 46
   <tr> <th rowspan='1'> diffeq1   <td> 22.62 <td> 22.43 (-0.85%) <td> 22.58 (-0.17%) <td> 48 <td> 48 <td> 48
   <tr> <th rowspan='1'> diffeq2   <td> 15.85 <td> 16.49 (+4.05%) <td> 16.03 (+1.12%) <td> 40 <td> 40 <td> 40
   <tr> <th rowspan='1'> LU8PEEng   <td> 91.05 <td> 78.64 (-13.6%) <td> 90.70 (-0.38%) <td> 84 <td> 88 <td> 86
   <tr> <th rowspan='1'> mkDelayWorker32B <td> 7.53 <td> 7.52 (-0.07%) <td> 7.52 (-0.09%) <td> 38 <td> 38 <td> 38
   <tr> <th rowspan='1'> mkPktMerge  <td> 4.24 <td> 4.24 (-0.10%) <td> 4.23 (-0.21%) <td> 36 <td> 36 <td> 36
   <tr> <th rowspan='1'> mkSMAdapter4B   <td> 9.81 <td> 9.69 (-1.26%) <td> 11.41 (+16.2%) <td> 50 <td> 50 <td> 50
   <tr> <th rowspan='1'> or1200      <td> 15.72 <td> 18.28 (+16.3%) <td> 14.80 (-5.83%) <td> 64 <td> 64 <td> 64
   <tr> <th rowspan='1'> raygentop   <td> 8.52 <td> 7.90 (-7.23%) <td> 9.23 (+8.39%) <td> 52 <td> 52 <td> 52
   <tr> <th rowspan='1'> sha        <td> 13.17 <td> 13.54 (+2.83%) <td> 13.76 (+4.50%) <td> 56 <td> 52 <td> 56
   <tr> <th rowspan='1'> spree   <td> 13.14 <td> 13.03 (-0.90%) <td> 13.11 (-0.23%) <td> 62 <td> 62 <td> 62
   <tr> <th rowspan='1'> stereovision0   <td> 5.18 <td> 4.22 (-18.6%) <td> 4.20 (-18.9%) <td> 48 <td> 48 <td> 48
   <tr> <th rowspan='1'> stereovision1   <td> 10.94 <td> 11.26 (+2.89%) <td> 8.53 (-22.1%) <td> 72 <td> 74 <td> 74
   <tr> <th rowspan='1'> stereovision3   <td> 2.67 <td> 2.64 (-1.09%) <td> 2.86 (+7.19%) <td> 36 <td> 36 <td> 36
</table>

We can find that the critical path delay varies up to 42.7% under different routing orders. More importantly, the
default routing order (Sorted) does not work optimally for 14 out of 18 evaluated benchmarks.
      
The root cause of this large variation is the inappropriate definition of the routing congestion problem in the PathFinder
algorithm, which causes an issue in the congestion coefficient updating strategy and eventually leads to a strong order
dependence. More details on this problem is discussed in our paper.
      
By identifying the inherent problem in the PathFinder algorithm, we propose an enhanced PathFinder algorithm with redefined
routing congestion problems and a new congestion coefficient updating strategy to fully resolve the order dependence issue. 
Part of the evaluation results are shown in the following table. We can see that the enhanced PathFinder algorithm can effectively
reduce the variation, which is lower than 1% for most benchmarks. More details of the enhanced PathFinder algorithm and more
results can be found in our paper.
      
<table>
   <tr><th rowspan = '2'> Benchmark <th colspan='3'> Critical Path Delay (ns) <th colspan='3'> Minimal Channel Width
   <tr>                             <td> Sorted <td> Not Sorted <td> Reversed <td> Sorted <td> Not Sorted <td> Reversed
   <tr> <th rowspan='1'> arm_core   <td> 19.27 <td> 19.26 (-0.07%) <td> 19.27 (+0.02%) <td> 98 <td> 98 <td> 98   
   <tr> <th rowspan='1'> bgm        <td> 20.71 <td> 20.88 (+0.81%) <td> 20.62 (-0.44%) <td> 70 <td> 70 <td> 70
   <tr> <th rowspan='1'> blob_merge <td> 15.57 <td> 15.42 (-0.94%) <td> 15.46 (-0.70%) <td> 58 <td> 60 <td> 58
   <tr> <th rowspan='1'> boundtop   <td> 3.55 <td>  3.55  (0.00%) <td> 3.55 (0.00%) <td> 38 <td> 38 <td> 38
   <tr> <th rowspan='1'> ch_intrinsics   <td> 2.72 <td> 2.72 (0.00%) <td> 2.72 (0.00%) <td> 46 <td> 46 <td> 46
   <tr> <th rowspan='1'> diffeq1   <td> 18.29 <td> 18.32 (+0.20%) <td> 18.27 (-0.08%) <td> 46 <td> 46 <td> 46
   <tr> <th rowspan='1'> diffeq2   <td> 13.77 <td> 13.37 (-2.92%) <td> 13.42 (-2.55%) <td> 40 <td> 40 <td> 40
   <tr> <th rowspan='1'> LU8PEEng   <td> 77.04 <td> 76.94 (-0.14%) <td> 77.30 (+0.33%) <td> 80 <td> 80 <td> 80
   <tr> <th rowspan='1'> mkDelayWorker32B <td> 7.53 <td> 7.52 (-0.07%) <td> 7.54 (+0.12%) <td> 38 <td> 38 <td> 38
   <tr> <th rowspan='1'> mkPktMerge  <td> 4.25 <td> 4.26 (+0.12%) <td> 4.26 (+0.15%) <td> 36 <td> 36 <td> 36
   <tr> <th rowspan='1'> mkSMAdapter4B   <td> 5.84 <td> 5.29 (-9.40%) <td> 5.35 (-8.38%) <td> 48 <td> 50 <td> 50
   <tr> <th rowspan='1'> or1200      <td> 8.79 <td> 8.74 (-0.52%) <td> 8.74 (-0.48%) <td> 62 <td> 64 <td> 64
   <tr> <th rowspan='1'> raygentop   <td> 5.31 <td> 5.27 (-0.69%) <td> 5.36 (+1.04%) <td> 50 <td> 50 <td> 50
   <tr> <th rowspan='1'> sha        <td> 10.17 <td> 10.49 (+3.16%) <td> 10.17 (-0.02%) <td> 52 <td> 50 <td> 52
   <tr> <th rowspan='1'> spree   <td> 11.68 <td> 12.06 (+3.24%) <td> 11.79 (+0.87%) <td> 58 <td> 60 <td> 62
   <tr> <th rowspan='1'> stereovision0   <td> 3.70 <td> 3.70 (-0.12%) <td> 3.70 (+0.03%) <td> 48 <td> 48 <td> 48
   <tr> <th rowspan='1'> stereovision1   <td> 6.76 <td> 6.39 (-5.45%) <td> 5.99 (-11.4%) <td> 70 <td> 70 <td> 72
   <tr> <th rowspan='1'> stereovision3   <td> 2.64 <td> 2.63 (-0.34%) <td> 2.67 (+1.19%) <td> 36 <td> 36 <td> 36
</table>
      

## Usage
Use the provided script to run the enhanced PathFinder
```bash
./run_enhance.sh <blif_name> <architecture_file>
```

__Change Routing Order__

Modify the macro ROUTING_ORDER in vpr/src/route/route_timing.cpp to use different routing orders
- 0: Sorted (default)
- 1: Not sorted
- 2: Reversed
- 3: Random routing order
      
## Modification
- vpr/src/route_route_timing.cpp
   
   - Add macro ROUTING_ORDER at line 55
   - Add code to generate different routing orders at line 280-308
   - Disable the routing predication code at line 647-660
        
        The predication is not accurate for the enhanced PathFinder algorithm
- vtr_flow/scripts/python_libs/vtr/vpr/vpr.py
  
    Comment out the code at line 75-79, otherwise the value of parameter max_router_iterations is not
    pass to vpr
    

## Building
Please follow the building instruction on [vtr-verilog-to-routing][1]

[1]: https://github.com/verilog-to-routing/vtr-verilog-to-routing



## License
The modified code is under MIT license. The license of the original VTR code can be found on [vtr-verilog-to-routing][1]

## Publication
If you use this enhanced PathFinder in your research, please cite [our FPGA'22 paper][2]:
```
  @inproceedings{10.1145/3490422.3502356,
     author = {Zha, Yue and Li, Jing},
     title = {Revisiting PathFinder Routing Algorithm},
     year = {2022},
     isbn = {9781450391498},
     publisher = {Association for Computing Machinery},
     address = {New York, NY, USA},
     url = {https://doi.org/10.1145/3490422.3502356},
     doi = {10.1145/3490422.3502356},
     booktitle = {Proceedings of the 2022 ACM/SIGDA International Symposium on Field-Programmable Gate Arrays},
     pages = {24–34},
     numpages = {11},
     keywords = {pathfinder, vtr 8, routing congestion, fpga routing algorithm},
     location = {Virtual Event, USA},
     series = {FPGA '22}
  }
```
[2]: https://dl.acm.org/doi/abs/10.1145/3490422.3502356
