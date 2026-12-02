## =====================================================================
##  Constraints for simd8_top.v  (Part III, 8-bit SIMD adder)
##  Board : RealDigital Boolean Board  (Spartan-7 XC7S50-CSGA324)
##  Nandan Kalaria, 2025102089
##
##  What is where on the board
##    SW0  - SW7  : A[7:0]           (SW0 = A0)
##    SW8  - SW15 : B[7:0]           (SW8 = B0)
##    BTN0        : reset
##    BTN1        : Cin        (hold = 1)
##    BTN2        : SIMD_MODE  (hold = 1 -> two 4-bit adds; released = one 8-bit add)
##    LED0 - LED7 : Sum[7:0]
##    LED8        : Cout0 (carry out of the low 4 bits)
##    LED9        : Cout1 (carry out of the high 4 bits = 8-bit Cout in mode 0)
##    PMOD A pins 1-4 : oscilloscope probes (clk, S3, S7, Cout1)
## =====================================================================

## ---- 100 MHz board clock ----
set_property -dict { PACKAGE_PIN F14  IOSTANDARD LVCMOS33 } [get_ports clk_board]
create_clock -period 10.000 -name clk_board [get_ports clk_board]

## ---- slide switches: A (SW0-7) and B (SW8-15) ----
set_property -dict { PACKAGE_PIN V2  IOSTANDARD LVCMOS33 } [get_ports {sw[0]}]   ;# SW0  -> A0
set_property -dict { PACKAGE_PIN U2  IOSTANDARD LVCMOS33 } [get_ports {sw[1]}]   ;# SW1  -> A1
set_property -dict { PACKAGE_PIN U1  IOSTANDARD LVCMOS33 } [get_ports {sw[2]}]   ;# SW2  -> A2
set_property -dict { PACKAGE_PIN T2  IOSTANDARD LVCMOS33 } [get_ports {sw[3]}]   ;# SW3  -> A3
set_property -dict { PACKAGE_PIN T1  IOSTANDARD LVCMOS33 } [get_ports {sw[4]}]   ;# SW4  -> A4
set_property -dict { PACKAGE_PIN R2  IOSTANDARD LVCMOS33 } [get_ports {sw[5]}]   ;# SW5  -> A5
set_property -dict { PACKAGE_PIN R1  IOSTANDARD LVCMOS33 } [get_ports {sw[6]}]   ;# SW6  -> A6
set_property -dict { PACKAGE_PIN P2  IOSTANDARD LVCMOS33 } [get_ports {sw[7]}]   ;# SW7  -> A7
set_property -dict { PACKAGE_PIN P1  IOSTANDARD LVCMOS33 } [get_ports {sw[8]}]   ;# SW8  -> B0
set_property -dict { PACKAGE_PIN N2  IOSTANDARD LVCMOS33 } [get_ports {sw[9]}]   ;# SW9  -> B1
set_property -dict { PACKAGE_PIN N1  IOSTANDARD LVCMOS33 } [get_ports {sw[10]}]  ;# SW10 -> B2
set_property -dict { PACKAGE_PIN M2  IOSTANDARD LVCMOS33 } [get_ports {sw[11]}]  ;# SW11 -> B3
set_property -dict { PACKAGE_PIN M1  IOSTANDARD LVCMOS33 } [get_ports {sw[12]}]  ;# SW12 -> B4
set_property -dict { PACKAGE_PIN L1  IOSTANDARD LVCMOS33 } [get_ports {sw[13]}]  ;# SW13 -> B5
set_property -dict { PACKAGE_PIN K2  IOSTANDARD LVCMOS33 } [get_ports {sw[14]}]  ;# SW14 -> B6
set_property -dict { PACKAGE_PIN K1  IOSTANDARD LVCMOS33 } [get_ports {sw[15]}]  ;# SW15 -> B7

## ---- push buttons: reset, Cin, SIMD_MODE ----
set_property -dict { PACKAGE_PIN J2  IOSTANDARD LVCMOS33 } [get_ports btn_rst]   ;# BTN0 -> reset
set_property -dict { PACKAGE_PIN J5  IOSTANDARD LVCMOS33 } [get_ports cin_in]    ;# BTN1 -> Cin
set_property -dict { PACKAGE_PIN H2  IOSTANDARD LVCMOS33 } [get_ports simd_in]   ;# BTN2 -> SIMD_MODE

## ---- LEDs: result ----
set_property -dict { PACKAGE_PIN G1  IOSTANDARD LVCMOS33 } [get_ports {led[0]}]  ;# LED0 -> S0
set_property -dict { PACKAGE_PIN G2  IOSTANDARD LVCMOS33 } [get_ports {led[1]}]  ;# LED1 -> S1
set_property -dict { PACKAGE_PIN F1  IOSTANDARD LVCMOS33 } [get_ports {led[2]}]  ;# LED2 -> S2
set_property -dict { PACKAGE_PIN F2  IOSTANDARD LVCMOS33 } [get_ports {led[3]}]  ;# LED3 -> S3
set_property -dict { PACKAGE_PIN E1  IOSTANDARD LVCMOS33 } [get_ports {led[4]}]  ;# LED4 -> S4
set_property -dict { PACKAGE_PIN E2  IOSTANDARD LVCMOS33 } [get_ports {led[5]}]  ;# LED5 -> S5
set_property -dict { PACKAGE_PIN E3  IOSTANDARD LVCMOS33 } [get_ports {led[6]}]  ;# LED6 -> S6
set_property -dict { PACKAGE_PIN E5  IOSTANDARD LVCMOS33 } [get_ports {led[7]}]  ;# LED7 -> S7
set_property -dict { PACKAGE_PIN E6  IOSTANDARD LVCMOS33 } [get_ports {led[8]}]  ;# LED8 -> Cout0
set_property -dict { PACKAGE_PIN C3  IOSTANDARD LVCMOS33 } [get_ports {led[9]}]  ;# LED9 -> Cout1

## ---- oscilloscope probe pins on the PMOD A header ----
set_property -dict { PACKAGE_PIN B13 IOSTANDARD LVCMOS33 } [get_ports probe_clk]   ;# PMOD A pin 1
set_property -dict { PACKAGE_PIN A13 IOSTANDARD LVCMOS33 } [get_ports probe_s3]    ;# PMOD A pin 2
set_property -dict { PACKAGE_PIN B14 IOSTANDARD LVCMOS33 } [get_ports probe_s7]    ;# PMOD A pin 3
set_property -dict { PACKAGE_PIN A14 IOSTANDARD LVCMOS33 } [get_ports probe_cout]  ;# PMOD A pin 4

## ---- bank voltage (removes a Vivado warning) ----
set_property CFGBVS VCCO        [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]
