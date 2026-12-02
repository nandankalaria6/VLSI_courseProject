## =====================================================================
##  Constraints for cla4_top.v  (Part III, 4-bit CLA)
##  Board : RealDigital Boolean Board  (Spartan-7 XC7S50-CSGA324)
##  Nandan Kalaria, 2025102089
##
##  What is where on the board
##    SW0 - SW3  : A[3:0]            (SW0 = A0, the least significant bit)
##    SW4 - SW7  : B[3:0]            (SW4 = B0)
##    SW8        : Cin
##    BTN0       : reset (hold while pressing to clear)
##    LED0 - LED3: Sum[3:0]          LED4 : Cout
##    PMOD A pins 1-4 : oscilloscope probes (clk, Cin, S3, Cout)
## =====================================================================

## ---- 100 MHz board clock ----
set_property -dict { PACKAGE_PIN F14  IOSTANDARD LVCMOS33 } [get_ports clk_board]
create_clock -period 10.000 -name clk_board [get_ports clk_board]

## ---- slide switches: A, B, Cin ----
set_property -dict { PACKAGE_PIN V2  IOSTANDARD LVCMOS33 } [get_ports {sw[0]}]   ;# SW0 -> A0
set_property -dict { PACKAGE_PIN U2  IOSTANDARD LVCMOS33 } [get_ports {sw[1]}]   ;# SW1 -> A1
set_property -dict { PACKAGE_PIN U1  IOSTANDARD LVCMOS33 } [get_ports {sw[2]}]   ;# SW2 -> A2
set_property -dict { PACKAGE_PIN T2  IOSTANDARD LVCMOS33 } [get_ports {sw[3]}]   ;# SW3 -> A3
set_property -dict { PACKAGE_PIN T1  IOSTANDARD LVCMOS33 } [get_ports {sw[4]}]   ;# SW4 -> B0
set_property -dict { PACKAGE_PIN R2  IOSTANDARD LVCMOS33 } [get_ports {sw[5]}]   ;# SW5 -> B1
set_property -dict { PACKAGE_PIN R1  IOSTANDARD LVCMOS33 } [get_ports {sw[6]}]   ;# SW6 -> B2
set_property -dict { PACKAGE_PIN P2  IOSTANDARD LVCMOS33 } [get_ports {sw[7]}]   ;# SW7 -> B3
set_property -dict { PACKAGE_PIN P1  IOSTANDARD LVCMOS33 } [get_ports {sw[8]}]   ;# SW8 -> Cin

## ---- push button: reset ----
set_property -dict { PACKAGE_PIN J2  IOSTANDARD LVCMOS33 } [get_ports btn_rst]   ;# BTN0

## ---- LEDs: result ----
set_property -dict { PACKAGE_PIN G1  IOSTANDARD LVCMOS33 } [get_ports {led[0]}]  ;# LED0 -> S0
set_property -dict { PACKAGE_PIN G2  IOSTANDARD LVCMOS33 } [get_ports {led[1]}]  ;# LED1 -> S1
set_property -dict { PACKAGE_PIN F1  IOSTANDARD LVCMOS33 } [get_ports {led[2]}]  ;# LED2 -> S2
set_property -dict { PACKAGE_PIN F2  IOSTANDARD LVCMOS33 } [get_ports {led[3]}]  ;# LED3 -> S3
set_property -dict { PACKAGE_PIN E1  IOSTANDARD LVCMOS33 } [get_ports {led[4]}]  ;# LED4 -> Cout

## ---- oscilloscope probe pins on the PMOD A header ----
set_property -dict { PACKAGE_PIN B13 IOSTANDARD LVCMOS33 } [get_ports probe_clk]   ;# PMOD A pin 1
set_property -dict { PACKAGE_PIN A13 IOSTANDARD LVCMOS33 } [get_ports probe_cin]   ;# PMOD A pin 2
set_property -dict { PACKAGE_PIN B14 IOSTANDARD LVCMOS33 } [get_ports probe_s3]    ;# PMOD A pin 3
set_property -dict { PACKAGE_PIN A14 IOSTANDARD LVCMOS33 } [get_ports probe_cout]  ;# PMOD A pin 4

## ---- bank voltage (removes a Vivado warning) ----
set_property CFGBVS VCCO        [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
