$start
$before
	// Sonderfall Kiepe
$put
	// Barrow mod: keep the model of carried barrows up to date (also barrows from older savegames)
	foreach barrow_item [inv_list this] {
		if {[get_objclass $barrow_item] == "Schubkarren"} {call_method $barrow_item update_anim auto}
	}

$end
