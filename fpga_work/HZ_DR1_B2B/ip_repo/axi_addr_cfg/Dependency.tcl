# The Command Lines that defined the parameter attributes.

set_param -param_id {C_S_AXI_DATA_WIDTH} -data_type {Integer} -min {-2147483648} -max {2147483647}
set_param -param_id {C_S_AXI_ADDR_WIDTH} -data_type {Integer} -min {-2147483648} -max {2147483647}
# The Tcl Procs that used in parameter dependency.

proc updateRelValue { value } {
 set tmp $value
 return $tmp
}