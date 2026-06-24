# 1. Global Net Connec
clearGlobalNets
globalNetConnect VDD -type pgpin -pin VDD -inst *
globalNetConnect VSS -type pgpin -pin VSS -inst *
globalNetConnect VDD -type tiehi -inst *
globalNetConnect VSS -type tielo -inst *

# 2. Assign SIGNAL Pins
set pg_pins [list "VDD" "VSS"]
set all_ports [get_object_name [get_ports *]]

set signal_pins {}
foreach port $all_ports {
    if {[lsearch -exact $pg_pins $port] == -1} {
        lappend signal_pins $port
    }
}

set total_signal_pins [llength $signal_pins]
set chunk_size [expr {$total_signal_pins / 4}]

set bottom_pins [lrange $signal_pins 0 [expr {$chunk_size - 1}]]
set right_pins  [lrange $signal_pins $chunk_size [expr {($chunk_size * 2) - 1}]]
set top_pins    [lrange $signal_pins [expr {$chunk_size * 2}] [expr {($chunk_size * 3) - 1}]]
set left_pins   [lrange $signal_pins [expr {$chunk_size * 3}] end]

setPinAssignMode -pinEditInBatch true
editPin -pin $left_pins -edge 0 -spreadType EDGE -offsetStart 5.0 -offsetEnd 5.0 -layer metal4    
editPin -pin $top_pins -edge 1 -spreadType EDGE -offsetStart 5.0 -offsetEnd 5.0 -layer metal3
editPin -pin $right_pins -edge 2 -spreadType EDGE -offsetStart 5.0 -offsetEnd 5.0 -layer metal4
editPin -pin $bottom_pins -edge 3 -spreadType EDGE -offsetStart 5.0 -offsetEnd 5.0 -layer metal3
setPinAssignMode -pinEditInBatch false
legalizePin



addWellTap -cell WELLTAP_X1 -cellInterval 20.0 -inRowOffset 10 -checkerboard
verifyWellTap -rule 20 -cell WELLTAP_X1

saveDesign ../outputs/floorplan.enc