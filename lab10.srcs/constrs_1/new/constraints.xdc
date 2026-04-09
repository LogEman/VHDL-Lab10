#######################################################################
## CLOCK INPUT (100 MHz onboard oscillator)
#######################################################################
set_property PACKAGE_PIN W5 [get_ports {clk}]
set_property IOSTANDARD LVCMOS33 [get_ports {clk}]
create_clock -add -name sys_clk_pin -period 10.00 -waveform {0 5}
[get_ports {clk}]
#######################################################################
## SWITCHES - initial_value[3:0]
#######################################################################
set_property PACKAGE_PIN V17 [get_ports {initial_value[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {initial_value[0]}]
set_property PACKAGE_PIN V16 [get_ports {initial_value[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {initial_value[1]}]
set_property PACKAGE_PIN W16 [get_ports {initial_value[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {initial_value[2]}]
set_property PACKAGE_PIN W17 [get_ports {initial_value[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {initial_value[3]}]
#######################################################################
## PUSH BUTTONS - enable, load, clear (ACTIVE HIGH)
#######################################################################
## Center button (btnC) -> enable
set_property PACKAGE_PIN W15 [get_ports {enable}]
set_property IOSTANDARD LVCMOS33 [get_ports {enable}]
## Up button (btnU) -> load
set_property PACKAGE_PIN V15 [get_ports {load}]
set_property IOSTANDARD LVCMOS33 [get_ports {load}]
## Left button (btnL) -> clear
set_property PACKAGE_PIN W14 [get_ports {clear}]
set_property IOSTANDARD LVCMOS33 [get_ports {clear}]
#######################################################################
## 7-SEGMENT DISPLAY SEGMENTS (ACTIVE LOW)
#######################################################################
## seg(6)=a ... seg(0)=g
set_property PACKAGE_PIN W7 [get_ports {seg[6]}] ; # a
set_property IOSTANDARD LVCMOS33 [get_ports {seg[6]}]
set_property PACKAGE_PIN W6 [get_ports {seg[5]}] ; # b
set_property IOSTANDARD LVCMOS33 [get_ports {seg[5]}]
set_property PACKAGE_PIN U8 [get_ports {seg[4]}] ; # c
set_property IOSTANDARD LVCMOS33 [get_ports {seg[4]}]
set_property PACKAGE_PIN V8 [get_ports {seg[3]}] ; # d
set_property IOSTANDARD LVCMOS33 [get_ports {seg[3]}]
set_property PACKAGE_PIN U5 [get_ports {seg[2]}] ; # e
set_property IOSTANDARD LVCMOS33 [get_ports {seg[2]}]
set_property PACKAGE_PIN V5 [get_ports {seg[1]}] ; # f
set_property IOSTANDARD LVCMOS33 [get_ports {seg[1]}]
set_property PACKAGE_PIN U7 [get_ports {seg[0]}] ; # g
set_property IOSTANDARD LVCMOS33 [get_ports {seg[0]}]
#######################################################################
## 7-SEGMENT DISPLAY ANODES (ACTIVE LOW)
#######################################################################
## an(3)=leftmost digit, an(0)=rightmost digit
set_property PACKAGE_PIN W4 [get_ports {an[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {an[3]}]
set_property PACKAGE_PIN V4 [get_ports {an[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {an[2]}]
set_property PACKAGE_PIN U4 [get_ports {an[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {an[1]}]
set_property PACKAGE_PIN U2 [get_ports {an[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {an[0]}]
