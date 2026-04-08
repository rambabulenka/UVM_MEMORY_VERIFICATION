`include"uvm_pkg.sv"
import uvm_pkg::*;

`include"memory.sv"
`include"mem_common.sv"
`include"mem_tx.sv"
`include"mem_inf.sv"
`include"mem_seq_lib.sv"
`include"mem_gen.sv"
`include"mem_bfm.sv"
`include"mem_agent.sv"
`include"mem_env.sv"
`include"mem_test.sv"
module top;
bit clk,rst;
mem_inf pif(clk,rst);

memory dut (.clk(pif.clk),
			.rst(pif.rst),
			.wr_rd(pif.wr_rd),
			.addr(pif.addr),
			.wdata(pif.wdata),
			.rdata(pif.rdata),
			.valid(pif.valid),
			.ready(pif.ready));

initial begin
	clk=0;
	forever #5 clk=~clk;
end

initial begin
	rst=1;
	@(posedge clk);
	rst=0;
end

initial begin
run_test("mem_wr_rd_test");
end
endmodule
