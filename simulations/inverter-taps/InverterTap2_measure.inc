.save V(DATA) V(CLK0) V(CLK1) V(CLK2) V(Q1) V(Q2) V(Q3) V(F2:N001) V(F2:N002)
.meas tran data50 WHEN V(DATA)=0.35 RISE=1
.meas tran clk50 WHEN V(CLK1)=0.35 RISE=1
.meas tran clk2_50 WHEN V(CLK1)=0.35 RISE=2
