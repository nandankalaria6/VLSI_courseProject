* Item 11: post-layout average power and PDP (extracted adder4), critical-path pattern
.include TSMC_180nm.txt
.include adder4_lay.sp
.param T=1.31n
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
Vc0 c0_in 0 PULSE(0 1.8 {1.5*T} 20p 20p {T-20p} {2*T})
.control
set num_threads=2
tran 1p 16n
let t1 = 4*1.31e-9
let t2 = 12*1.31e-9
let pvdd = -1.8*vdd#branch
let pclk = -v(clk)*vclk#branch
meas tran P_vdd AVG pvdd FROM=$&t1 TO=$&t2
meas tran P_clk AVG pclk FROM=$&t1 TO=$&t2
meas tran t_phi_s3 TRIG v(phi) VAL=0.9 RISE=1 TD=$&t1 TARG v(s3) VAL=0.9 FALL=1 TD=$&t1
let P_tot = P_vdd + P_clk
let PDP_fJ = P_tot*t_phi_s3*1e15
let E_fJ = P_tot*1.31e-9*1e15
print P_vdd P_clk P_tot t_phi_s3 PDP_fJ E_fJ
.endc
.end
