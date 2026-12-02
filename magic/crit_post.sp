* Item 9: post-layout critical path, A=1111 B=0000, C0 0->1 (extracted adder4)
.include TSMC_180nm.txt
.include adder4_lay.sp
.param T=2n
Vdd vdd 0 1.8
Vclk clk 0 PULSE(0 1.8 {T} 20p 20p {T/2-20p} {T})
Va0 a0_in 0 1.8
Va1 a1_in 0 1.8
Va2 a2_in 0 1.8
Va3 a3_in 0 1.8
Vb0 b0_in 0 0
Vb1 b1_in 0 0
Vb2 b2_in 0 0
Vb3 b3_in 0 0
* c0_in toggles: captured 1 at edges 2T,4T,... -> C0 0->1 at 4T
Vc0 c0_in 0 PULSE(0 1.8 {1.5*T} 20p 20p {T-20p} {2*T})
.control
set num_threads=2
tran 1p 12n
* cycle starting at 4n: C0 = 1 ; phi rises at ~5n (evaluate)
meas tran t_clk_c0  TRIG v(clk) VAL=0.9 RISE=1 TD=3.9n TARG v(c0) VAL=0.9 RISE=1 TD=3.9n
meas tran t_clk_phi TRIG v(clk) VAL=0.9 FALL=1 TD=3.9n TARG v(phi) VAL=0.9 RISE=1 TD=3.9n
meas tran t_phi_c1 TRIG v(phi) VAL=0.9 RISE=1 TD=4.5n TARG v(c1) VAL=0.9 RISE=1 TD=4.5n
meas tran t_phi_c2 TRIG v(phi) VAL=0.9 RISE=1 TD=4.5n TARG v(c2) VAL=0.9 RISE=1 TD=4.5n
meas tran t_phi_c3 TRIG v(phi) VAL=0.9 RISE=1 TD=4.5n TARG v(c3) VAL=0.9 RISE=1 TD=4.5n
meas tran t_phi_c4 TRIG v(phi) VAL=0.9 RISE=1 TD=4.5n TARG v(c4) VAL=0.9 RISE=1 TD=4.5n
meas tran t_phi_s0 TRIG v(phi) VAL=0.9 RISE=1 TD=4.5n TARG v(s0) VAL=0.9 CROSS=1 TD=4.5n
meas tran t_phi_s1 TRIG v(phi) VAL=0.9 RISE=1 TD=4.5n TARG v(s1) VAL=0.9 FALL=1 TD=4.5n
meas tran t_phi_s2 TRIG v(phi) VAL=0.9 RISE=1 TD=4.5n TARG v(s2) VAL=0.9 FALL=1 TD=4.5n
meas tran t_phi_s3 TRIG v(phi) VAL=0.9 RISE=1 TD=4.5n TARG v(s3) VAL=0.9 FALL=1 TD=4.5n
meas tran t_clk_so3 TRIG v(clk) VAL=0.9 RISE=1 TD=5.9n TARG v(so3) VAL=0.9 FALL=1 TD=5.9n
meas tran t_pre_c4 TRIG v(phi) VAL=0.9 FALL=1 TD=5.5n TARG v(c4) VAL=0.9 FALL=1 TD=5.5n
wrdata crit_wave.txt v(clk) v(phi) v(c0) v(c3) v(c4) v(s3) v(so3) v(co)
.endc
.end
