module memory(clk,rst,wr_rd,addr,wdata,rdata,valid,ready);
parameter WIDTH=16;
parameter DEPTH=16;
parameter ADDR_WIDTH=$clog2(DEPTH);
input clk,rst,wr_rd,valid;
input [WIDTH-1:0]wdata;
input [ADDR_WIDTH-1:0]addr;
output reg[WIDTH-1:0]rdata;
output reg ready;
reg[WIDTH-1:0]mem[DEPTH-1:0];

always@(posedge clk)begin
if(rst==1)begin
	ready=0;
	rdata=0;
	for(int i=0;i<DEPTH-1;i++)begin
		mem[i]=0;
	end
end
else begin
	if(valid==1)begin
		ready=1;
			if(wr_rd==1)begin
				mem[addr]=wdata;
			end
			else begin
				rdata=mem[addr];
			end
	end
	else begin
		ready=0;
	end
end
end
endmodule
