class mem_drv extends uvm_driver#(mem_tx);
//mem_tx tx;
`uvm_component_utils(mem_drv)

virtual mem_inf vif;


function new(string name="",uvm_component parent);
	super.new(name,parent);
endfunction

function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	vif=top.pif;
endfunction
task run_phase(uvm_phase phase);
	forever begin
		seq_item_port.get_next_item(req);
		drive_tx(req);
		req.print();
		seq_item_port.item_done();
	end
endtask
task drive_tx(mem_tx tx);
	//the logic is to send the data to DUT
	@(vif.mem_clock);
	vif.mem_clock.valid<=1;
	vif.mem_clock.addr<=tx.addr;
	vif.mem_clock.wr_rd<=tx.wr_rd;
	if(vif.mem_clock.wr_rd==1) vif.mem_clock.wdata<=tx.wdata;
	wait(vif.mem_clock.ready==1);
	if(vif.mem_clock.wr_rd==0) tx.rdata=vif.mem_clock.rdata;
	@(vif.mem_clock);
	vif.mem_clock.valid<=0;
endtask
endclass
