# Build the bitstream. Run from hw/:  td_commands_prompt.exe build.tcl
# Output: ../build/HZ_DR1_B2B.bit and its timing summary, HZ_DR1_B2B_phy.ts
#
# TD 6.2.1's launch_runs does not work from the command line (it starts a program that
# does not exist and still reports success), so this runs TD's own flow script directly.
set hw   [pwd]
set flow [file join [file dirname [file dirname [info nameofexecutable]]] scripts DefaultFlow.tcl]
set out  [file join [file dirname $hw] build]

# Settings that TD writes to each run's settings.cfg
set prj_name       HZ_DR1_B2B
set top_model_name system_top
set device_name    dr1_90.db
set package_name   DR1M90GEG400
set speed          2
set area_option    -packarea
set arr_filter     false
set drHoldFix      on
set parent         ../syn_1
set ADCList        ../../constraints/io.adc
set SDCList        ../../constraints/timing.sdc
set ip             ../../design_0/ip
set IpSDCList [list \
	design_0_ARM_Processor_System_0 $ip/design_0_ARM_Processor_System_0/design_0_ARM_Processor_System_0.sdc \
	design_0_dvp_to_axis_0          $ip/design_0_dvp_to_axis_0/design_0_dvp_to_axis_0.tcl]

if {[catch {
	file mkdir $out
	file delete $out/$prj_name.bit $out/${prj_name}_phy.ts
	set f [open $prj_name.al]; set project [read $f]; close $f
	foreach {run start_step end_step} {syn_1 read_design opt_gate  phy_1 opt_place bitgen} {
		set dir $hw/${prj_name}_Runs/$run
		file delete -force $dir
		file mkdir $dir
		cd $dir
		# same project, seen from two directories down
		set f [open $prj_name.prj w]
		puts -nonewline $f [string map {{File Path="} {File Path="../../}} $project]
		close $f
		# the flow only reads settings.cfg when alRun is unset; leave it empty
		close [open settings.cfg w]
		source $flow
		close_project
	}
	file copy $prj_name.bit ${prj_name}_phy.ts $out
} err]} {
	puts "BUILD FAILED: $err"
} else {
	puts "BUILD OK: $out/$prj_name.bit"
}
exit
