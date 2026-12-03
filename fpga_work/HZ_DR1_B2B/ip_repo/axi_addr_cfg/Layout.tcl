# The Command Lines that defined the layout and widget properties.

set Tab_Tab_0 [add_tab -name {Tab_0} -col_count {1}]

set Spin_Box_C_S_AXI_DATA_WIDTH [add_param -parent {Tab_0} -name {C_S_AXI_DATA_WIDTH} -widget {Spin Box}]
set_widget_prop -widget_id $Spin_Box_C_S_AXI_DATA_WIDTH -prop {Display Name} -value {C_S_AXI_DATA_WIDTH}

set Spin_Box_C_S_AXI_ADDR_WIDTH [add_param -parent {Tab_0} -name {C_S_AXI_ADDR_WIDTH} -widget {Spin Box}]
set_widget_prop -widget_id $Spin_Box_C_S_AXI_ADDR_WIDTH -prop {Display Name} -value {C_S_AXI_ADDR_WIDTH}