* cla_lay : extracted from clay_lay.mag (fixed), hand-edited per course flow
* nfet->CMOSN, pfet->CMOSP, n-well (w_n4_46#)->vdd, substrate (Gnd)->gnd
* sizes are in lambda: needs .option scale=0.09u (as in your other post-layout tests)
.subckt cla_lay p0 p1 p2 p3 g0 g1 g2 g3 c0 phi c1 c2 c3 c4
M1000 nf g0 x1 gnd CMOSN w=14 l=2
+  ad=672 pd=264 as=224 ps=88
M1001 c4 x4 gnd gnd CMOSN w=4 l=2
+  ad=24 pd=20 as=208 ps=124
M1002 vdd c2 x2 vdd CMOSP w=4 l=6
+  ad=608 pd=344 as=52 ps=30
M1003 nf g3 x4 gnd CMOSN w=14 l=2
+  ad=0 pd=0 as=112 ps=44
M1004 x2 phi vdd vdd CMOSP w=8 l=2
+  ad=0 pd=0 as=0 ps=0
M1005 c1 x1 gnd gnd CMOSN w=4 l=2
+  ad=24 pd=20 as=0 ps=0
M1006 gnd phi nf gnd CMOSN w=14 l=2
+  ad=0 pd=0 as=0 ps=0
M1007 x2 p1 x1 gnd CMOSN w=14 l=2
+  ad=224 pd=88 as=0 ps=0
M1008 x3 p2 x2 gnd CMOSN w=14 l=2
+  ad=210 pd=86 as=0 ps=0
M1009 nf phi gnd gnd CMOSN w=14 l=2
+  ad=0 pd=0 as=0 ps=0
M1010 x1 c0 y gnd CMOSN w=14 l=2
+  ad=0 pd=0 as=112 ps=44
M1011 c2 x2 vdd vdd CMOSP w=14 l=2
+  ad=84 pd=40 as=0 ps=0
M1012 vdd c4 x4 vdd CMOSP w=4 l=6
+  ad=0 pd=0 as=52 ps=30
M1013 x4 phi vdd vdd CMOSP w=8 l=2
+  ad=0 pd=0 as=0 ps=0
M1014 c3 x3 gnd gnd CMOSN w=4 l=2
+  ad=24 pd=20 as=0 ps=0
M1015 vdd c1 x1 vdd CMOSP w=4 l=6
+  ad=0 pd=0 as=52 ps=30
M1016 x4 p3 x3 gnd CMOSN w=14 l=2
+  ad=0 pd=0 as=0 ps=0
M1017 c4 x4 vdd vdd CMOSP w=14 l=2
+  ad=84 pd=40 as=0 ps=0
M1018 c1 x1 vdd vdd CMOSP w=14 l=2
+  ad=84 pd=40 as=0 ps=0
M1019 vdd c3 x3 vdd CMOSP w=4 l=6
+  ad=0 pd=0 as=52 ps=30
M1020 x3 phi vdd vdd CMOSP w=8 l=2
+  ad=0 pd=0 as=0 ps=0
M1021 x1 phi vdd vdd CMOSP w=8 l=2
+  ad=0 pd=0 as=0 ps=0
M1022 c3 x3 vdd vdd CMOSP w=14 l=2
+  ad=84 pd=40 as=0 ps=0
M1023 nf g1 x2 gnd CMOSN w=14 l=2
+  ad=0 pd=0 as=0 ps=0
M1024 c2 x2 gnd gnd CMOSN w=4 l=2
+  ad=24 pd=20 as=0 ps=0
M1025 nf g2 x3 gnd CMOSN w=14 l=2
+  ad=0 pd=0 as=0 ps=0
M1026 y p0 nf gnd CMOSN w=14 l=2
+  ad=0 pd=0 as=0 ps=0
C0 phi c1 0.16fF
C1 x3 c3 0.06fF
C2 x3 nf 0.05fF
C3 x3 x4 0.14fF
C4 c3 gnd 0.04fF
C5 nf gnd 0.31fF
C6 vdd c3 0.31fF
C7 vdd c3 0.34fF
C8 x3 x2 0.12fF
C9 x3 phi 0.15fF
C10 x4 gnd 0.08fF
C11 g0 nf 0.13fF
C12 c1 x1 0.06fF
C13 vdd x4 0.04fF
C14 x4 vdd 0.10fF
C15 x2 gnd 0.15fF
C16 phi gnd 0.13fF
C17 p1 nf 0.13fF
C18 g3 nf 0.13fF
C19 vdd x2 0.04fF
C20 vdd phi 0.14fF
C21 x2 vdd 0.10fF
C22 vdd phi 1.94fF
C23 c4 gnd 0.04fF
C24 c4 vdd 0.31fF
C25 c4 vdd 0.34fF
C26 p3 nf 0.13fF
C27 c2 gnd 0.04fF
C28 c0 nf 0.06fF
C29 p2 nf 0.13fF
C30 gnd x1 0.17fF
C31 c2 vdd 0.31fF
C32 c2 vdd 0.34fF
C33 x4 nf 0.03fF
C34 vdd x1 0.04fF
C35 c1 gnd 0.04fF
C36 vdd x1 0.10fF
C37 g1 nf 0.13fF
C38 c3 phi 0.16fF
C39 x2 nf 0.05fF
C40 vdd c1 0.31fF
C41 vdd c1 0.34fF
C42 x4 phi 0.07fF
C43 c4 x4 0.06fF
C44 x2 phi 0.15fF
C45 x3 gnd 0.11fF
C46 c4 phi 0.02fF
C47 x3 vdd 0.04fF
C48 x3 vdd 0.10fF
C49 nf g2 0.13fF
C50 nf x1 0.05fF
C51 c2 x2 0.06fF
C52 c2 phi 0.16fF
C53 vdd vdd 0.35fF
C54 x2 x1 0.12fF
C55 phi x1 0.15fF
C56 p0 nf 0.13fF
C57 nf gnd 0.33fF
C58 g3 gnd 0.21fF
C59 p3 gnd 0.21fF
C60 g2 gnd 0.21fF
C61 p2 gnd 0.21fF
C62 g1 gnd 0.21fF
C63 p1 gnd 0.21fF
C64 g0 gnd 0.21fF
C65 c0 gnd 0.22fF
C66 p0 gnd 0.21fF
C67 gnd gnd 0.13fF
C68 x4 gnd 0.14fF
C69 c4 gnd 0.14fF
C70 x3 gnd 0.45fF
C71 c3 gnd 0.14fF
C72 x2 gnd 0.06fF
C73 c2 gnd 0.14fF
C74 vdd gnd 0.59fF
C75 x1 gnd 0.40fF
C76 c1 gnd 0.14fF
C77 phi gnd 0.84fF
C78 vdd gnd 0.49fF
.ends
