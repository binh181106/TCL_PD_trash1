

#Tie-High và Tie-Low

setTieHiLoMode -cell "LOGIC1_X1 LOGIC0_X1" -maxFanout 20

#Spare Cells
set spare_list {AND2_X1 OR2_X1 INV_X1 DFF_X1}
set count_per_cell 10 ;

foreach cell $spare_list {
    for {set i 0} {$i < $count_per_cell} {incr i} {
        addInst -cell $cell -inst SPARE_ECO_${cell}_${i}
    }
}


specifySpareGate -inst SPARE_ECO_*


setPlaceMode -congEffort high
placeDesign
addTieHiLo
refinePlace
