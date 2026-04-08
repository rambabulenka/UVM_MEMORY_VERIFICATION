interface mem_inf(input clk,rst);
 bit[`WIDTH-1:0]wdata;
 bit wr_rd;
 bit[`ADDR_WIDTH-1:0]addr;
 bit[`WIDTH-1:0]rdata;
 bit valid;
 bit ready;

 clocking mem_clock@(posedge clk);
 	default input #0 output #1;
	input ready;
	input rdata;
	output addr;
	output wr_rd;
	output wdata;
	output valid;
 endclocking
endinterface
