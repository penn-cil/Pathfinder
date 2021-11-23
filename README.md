# Enhanced Pathfinder


A description on the modification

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
  bibtex entry
```
[2]: https://doi.org/10.1145/3490422.350235
