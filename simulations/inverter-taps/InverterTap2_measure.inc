.options plotwinsize=0 numdgt=15 measdgt=12
.meas tran t_clk2_first WHEN V(clk2)=0.35 RISE=1
.meas tran t_clk2_second WHEN V(clk2)=0.35 RISE=2
.meas tran t_data WHEN V(data_in)=0.35 RISE=1
.save V(clk) V(clk2) V(clk3) V(data_in) V(out1) V(out2) V(out3)
