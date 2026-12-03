# The Command Lines that defined the parameter attributes.

set_param -param_id {AXI_DATA_WIDTH} -data_type {Integer} -min {-2147483648} -max {2147483647}
set_param -param_id {AXI_ADDR_WIDTH} -data_type {Integer} -min {-2147483648} -max {2147483647}
set_param -param_id {AXI_ID_WIDTH} -data_type {Integer} -min {-2147483648} -max {2147483647}
set_param -param_id {FIFO_ADDR_WIDTH} -data_type {Integer} -min {-2147483648} -max {2147483647}
set_param -param_id {AXI_ID_Display} -data_type {String} -validator {[-0-9]*('[BbOoDdHh])?(-)?[0-9a-fA-F_]+}
set_param -param_id {AXI_BURST_LEN_Display} -data_type {String} -validator {[-0-9]*('[BbOoDdHh])?(-)?[0-9a-fA-F_]+}
set_param -param_id {AXI_ID} -data_type {Integer} -value {updateRelValue $AXI_ID_Display}
set_param -param_id {AXI_BURST_LEN} -data_type {Integer} -value {updateRelValue $AXI_BURST_LEN_Display}
# The Tcl Procs that used in parameter dependency.

proc updateRelValue { value } {
 set tmp $value
 return $tmp
}