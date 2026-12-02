* critical path adder8_simd simd=1 A=0xFF B=0x00 Cin toggling, T=2.35e-09
.option method=gear gmin=1e-15 abstol=1e-11 chgtol=1e-16
.include TSMC_180nm.txt
.include adder8_simd_lay.sp
Vdd vdd 0 1.8
Vclk clk 0 PULSE(0 1.8 2.35e-09 20p 20p 1.155e-09 2.35e-09)
Va0 a0_in 0 1.8
Vb0 b0_in 0 0
Va1 a1_in 0 1.8
Vb1 b1_in 0 0
Va2 a2_in 0 1.8
Vb2 b2_in 0 0
Va3 a3_in 0 1.8
Vb3 b3_in 0 0
Va4 a4_in 0 1.8
Vb4 b4_in 0 0
Va5 a5_in 0 1.8
Vb5 b5_in 0 0
Va6 a6_in 0 1.8
Vb6 b6_in 0 0
Va7 a7_in 0 1.8
Vb7 b7_in 0 0
Vc0 c0_in 0 PULSE(0 1.8 3.525e-09 20p 20p 2.33e-09 4.7e-09)
Vs simd_in 0 1.8
.control
set num_threads=1
tran 1p 3.525e-08
meas tran t_clk_c0 TRIG v(clk) VAL=0.9 RISE=1 TD=9.3e-09 TARG v(c0) VAL=0.9 RISE=1 TD=9.3e-09
meas tran t_c0_s7 TRIG v(c0) VAL=0.9 RISE=1 TD=9.3e-09 TARG v(s7) VAL=0.9 FALL=1 TD=9.87e-09
meas tran t_phi_s7 TRIG v(phi0) VAL=0.9 RISE=1 TD=9.4e-09 TARG v(s7) VAL=0.9 FALL=1 TD=9.87e-09
meas tran t_phi_s3 TRIG v(phi0) VAL=0.9 RISE=1 TD=9.4e-09 TARG v(s3) VAL=0.9 FALL=1 TD=9.87e-09
meas tran t_phi_c4 TRIG v(phi0) VAL=0.9 RISE=1 TD=9.4e-09 TARG v(c4) VAL=0.9 RISE=1 TD=9.4e-09
meas tran t_phi_c8 TRIG v(phi0) VAL=0.9 RISE=1 TD=9.4e-09 TARG v(c8) VAL=0.9 RISE=1 TD=9.4e-09
meas tran t_c4_cin1 TRIG v(c4) VAL=0.9 RISE=1 TD=9.4e-09 TARG v(cin1) VAL=0.9 RISE=1 TD=9.4e-09
let pvdd = -1.8*vdd#branch
let pclk = -v(clk)*vclk#branch
meas tran P_vdd AVG pvdd FROM=9.4e-09 TO=3.29e-08
meas tran P_clk AVG pclk FROM=9.4e-09 TO=3.29e-08
let P_tot = P_vdd + P_clk
print P_tot
wrdata adder8_simd_s1_B00_crit.txt v(clk) v(phi0) v(c0) v(c4) v(c8) v(s3) v(s7)
set curplottitle="Nandan_Kalaria_2025102089"
plot v(clk) v(s7)+2 v(s3)+4 v(c4)+6 v(c8)+8 v(cin1)+10
.endc
.end