$if:HIDE_BARROW

$start
$before
	// Sonderfall Kiepe
$put
	// Barrow mod: barrows from savegames made before the barrow hiding get their timer here
	foreach barrow_item [inv_list this] {
		if {[get_objclass $barrow_item] == "Schubkarren"} {call_method $barrow_item update_anim auto}
	}

$end

$ifend
