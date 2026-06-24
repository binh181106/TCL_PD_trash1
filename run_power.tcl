
addRing -nets {VDD VSS} -type core_rings \
       -layer {top metal9 bottom metal9 left metal10 right metal10} \
        -width 3.0 -spacing 1.6 -offset 1

addStripe -nets {VDD VSS} \
          -direction vertical \
          -layer metal6 \
          -width 1.0 \
          -spacing 1.0 \
          -set_to_set_distance 10 \

addStripe -nets {VDD VSS} \
          -direction horizontal \
          -layer metal5 \
          -width 1.0 \
          -spacing 1.0 \
          -set_to_set_distance 10 \

addStripe -nets {VDD VSS} \
          -direction vertical \
          -layer metal10 \
          -width 1.0 \
          -spacing 1.6 \
          -set_to_set_distance 20 

addStripe -nets {VDD VSS} \
          -direction horizontal \
          -layer metal9 \
          -width 1.0 \
          -spacing 1.6 \
          -set_to_set_distance 20 


sroute -connect { corePin } \
       -layerChangeRange { metal1 metal6 } \
       -blockPinTarget { nearestTarget } \
       -allowJogging 1 \
       -crossoverViaLayerRange { metal1 metal6 } \
       -nets { VDD VSS }
saveDesign ../outputs/power.enc