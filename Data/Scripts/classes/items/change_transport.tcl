$start
$replace 
Schubkarren food transport
$with
Schubkarren wood transport
$end

$if:HIDE_BARROW

$start
$replace
	class_defaultanim schubkarren.standard

	obj_init {
		call scripts/misc/autodef.tcl
		set_anim this schubkarren.standard 0 $ANIM_STILL
$with
	class_defaultanim schubkarren.standard

	// Barrow mod: hide the barrow while it is in an inventory. The engine shows a filled
	// barrow in the hand of the gnome and only switches its visibility, so the model is swapped
	// for an invisible one. Checked every second and directly when a gnome takes or drops it.
	def_event evt_timer0
	handle_event evt_timer0 {
		global ANIM_STILL barrow_anim barrow_tick
		set barrow_tick [gettime]
		set show [expr {![is_contained this] || [get_instore this]}]
		if {$show} {set a schubkarren.standard} {set a fenris_dummy.standard}
		if {![info exists barrow_anim] || $barrow_anim != $a} {
			set barrow_anim $a
			if {$show} {set_anim this $a 0 $ANIM_STILL} {set_anim this $a 0 0}
		}
	}

	// show: 1 = barrow model, 0 = invisible, auto = invisible while in an inventory (not in a store)
	method update_anim {show} {
		global ANIM_STILL barrow_anim barrow_tick
		if {![info exists barrow_tick] || [gettime] - $barrow_tick > 3} {
			// timer not running (barrows from savegames before this change): start it
			set barrow_tick [gettime]
			catch {timer_unset this 0}
			timer_event this evt_timer0 -repeat -1 -interval 1 -userid 0
		}
		if {$show == "auto"} {
			set show [expr {![is_contained this] || [get_instore this]}]
		}
		if {$show} {set a schubkarren.standard} {set a fenris_dummy.standard}
		if {![info exists barrow_anim] || $barrow_anim != $a} {
			set barrow_anim $a
			if {$show} {set_anim this $a 0 $ANIM_STILL} {set_anim this $a 0 0}
		}
	}

	obj_init {
		call scripts/misc/autodef.tcl
		set_anim this schubkarren.standard 0 $ANIM_STILL
		set barrow_anim schubkarren.standard
		set barrow_tick [gettime]
		timer_event this evt_timer0 -repeat -1 -interval 1 -userid 0
$end

$ifend

$if:!HIDE_BARROW

$start
$replace
	class_defaultanim schubkarren.standard

	obj_init {
		call scripts/misc/autodef.tcl
		set_anim this schubkarren.standard 0 $ANIM_STILL
$with
	class_defaultanim schubkarren.standard

	// Barrow mod with the setting "hide barrow" off: barrows that were hidden while the setting
	// was on get their model back (savegames). Their timer does it once and stops itself.
	def_event evt_timer0
	handle_event evt_timer0 {
		global ANIM_STILL barrow_anim
		if {[info exists barrow_anim] && $barrow_anim != "schubkarren.standard"} {
			set barrow_anim schubkarren.standard
			set_anim this schubkarren.standard 0 $ANIM_STILL
		}
		timer_unset this 0
	}

	method update_anim {show} {
		global ANIM_STILL barrow_anim
		if {[info exists barrow_anim] && $barrow_anim != "schubkarren.standard"} {
			set barrow_anim schubkarren.standard
			set_anim this schubkarren.standard 0 $ANIM_STILL
		}
	}

	obj_init {
		call scripts/misc/autodef.tcl
		set_anim this schubkarren.standard 0 $ANIM_STILL
$end

$ifend
