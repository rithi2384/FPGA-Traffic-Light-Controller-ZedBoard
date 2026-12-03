## 100 MHz Clock
set_property PACKAGE_PIN Y9 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -period 10.000 -name sys_clk [get_ports clk]

## Traffic Light LEDs
## LD0 - RED
set_property PACKAGE_PIN T22 [get_ports {lights[0]}]

## LD1 - YELLOW
set_property PACKAGE_PIN T21 [get_ports {lights[1]}]

## LD2 - GREEN
set_property PACKAGE_PIN U22 [get_ports {lights[2]}]

set_property IOSTANDARD LVCMOS33 [get_ports {lights[*]}]

## Centre Push Button - RESET
set_property PACKAGE_PIN P16 [get_ports reset]
set_property IOSTANDARD LVCMOS18 [get_ports reset]
