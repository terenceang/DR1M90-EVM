# The Command Lines that defined the layout and widget properties.

set Tab_Tab_0 [add_tab -name {Tab_0} -col_count {1}]

set Spin_Box_HSIZE [add_param -parent {Tab_0} -name {HSIZE} -widget {Spin Box}]
set_widget_prop -widget_id $Spin_Box_HSIZE -prop {Display Name} -value {HSIZE}

set Spin_Box_VSIZE [add_param -parent {Tab_0} -name {VSIZE} -widget {Spin Box}]
set_widget_prop -widget_id $Spin_Box_VSIZE -prop {Display Name} -value {VSIZE}

set Spin_Box_RGB_MODE [add_param -parent {Tab_0} -name {RGB_MODE} -widget {Spin Box}]
set_widget_prop -widget_id $Spin_Box_RGB_MODE -prop {Display Name} -value {RGB_MODE}

set Spin_Box_DATA_WIDTH [add_param -parent {Tab_0} -name {DATA_WIDTH} -widget {Spin Box}]
set_widget_prop -widget_id $Spin_Box_DATA_WIDTH -prop {Display Name} -value {DATA_WIDTH}