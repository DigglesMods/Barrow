$if:HIDE_BARROW

$start
$after
	inv_add this $item
$put

	if {[get_objclass $item] == "Schubkarren"} {call_method $item update_anim auto}
$end

$start
$after
proc beamto_world {item args} {
$put

	if {[get_objclass $item] == "Schubkarren"} {call_method $item update_anim 1}
$end

$start
$before
	if {[vector_dist3d [get_pos this] $pos] > 2.0} {
$put
	if {[get_objclass $item] == "Schubkarren"} {call_method $item update_anim 1}

$end

$ifend
