# The Command Lines that defined the layout and widget properties.

set Tab_Tab_0 [add_tab -name {Tab_0} -col_count {1}]

set Spin_Box_AXI_DATA_WIDTH [add_param -parent {Tab_0} -name {AXI_DATA_WIDTH} -widget {Spin Box}]
set_widget_prop -widget_id $Spin_Box_AXI_DATA_WIDTH -prop {Display Name} -value {AXI_DATA_WIDTH}

set Spin_Box_AXI_ADDR_WIDTH [add_param -parent {Tab_0} -name {AXI_ADDR_WIDTH} -widget {Spin Box}]
set_widget_prop -widget_id $Spin_Box_AXI_ADDR_WIDTH -prop {Display Name} -value {AXI_ADDR_WIDTH}

set Spin_Box_AXI_ID_WIDTH [add_param -parent {Tab_0} -name {AXI_ID_WIDTH} -widget {Spin Box}]
set_widget_prop -widget_id $Spin_Box_AXI_ID_WIDTH -prop {Display Name} -value {AXI_ID_WIDTH}

set Spin_Box_FIFO_ADDR_WIDTH [add_param -parent {Tab_0} -name {FIFO_ADDR_WIDTH} -widget {Spin Box}]
set_widget_prop -widget_id $Spin_Box_FIFO_ADDR_WIDTH -prop {Display Name} -value {FIFO_ADDR_WIDTH}

set Line_Edit_AXI_ID_Display [add_param -parent {Tab_0} -name {AXI_ID_Display} -widget {Line Edit}]
set_widget_prop -widget_id $Line_Edit_AXI_ID_Display -prop {Display Name} -value {AXI_ID}

set Line_Edit_AXI_BURST_LEN_Display [add_param -parent {Tab_0} -name {AXI_BURST_LEN_Display} -widget {Line Edit}]
set_widget_prop -widget_id $Line_Edit_AXI_BURST_LEN_Display -prop {Display Name} -value {AXI_BURST_LEN}

set Line_Edit_AXI_BURST_LEN [add_param -parent {} -name {AXI_BURST_LEN} -widget {Line Edit}]

set Line_Edit_AXI_ID [add_param -parent {} -name {AXI_ID} -widget {Line Edit}]