class mem_seq extends uvm_sequence#(mem_tx);
`uvm_object_utils(mem_seq)
mem_tx tx_t;
function new(string name="");
	super.new(name);
endfunction

task pre_body();
endtask
task body();
	$display("printing the memory_item");
	`uvm_do_with(req,{req.wr_rd==1;})
	tx_t=new("this");
	$cast(tx_t,req);
	`uvm_do_with(req,{req.wr_rd==0;req.addr==tx_t.addr;})
endtask
task pos_body();
endtask
endclass


//5write and 5 reads
class mem_con_wr_rd extends mem_seq;
`uvm_object_utils(mem_con_wr_rd)
mem_tx tx_t;
function new(string name="");
	super.new(name);
endfunction
task body();
	$display("printing the memory_item");
	repeat(5)begin
		`uvm_do_with(req,{req.wr_rd==1;})
		tx_t=new("this");
		$cast(tx_t,req);
		`uvm_do_with(req,{req.wr_rd==0;req.addr==tx_t.addr;})
	end
endtask
endclass


//5 write after 5 read
class mem_5wr_5rd extends mem_seq;
`uvm_object_utils(mem_5wr_5rd)
mem_tx tx1,tx_t[$];
function new(string name="");
	super.new(name);
endfunction
task body();
	$display("printing the memory_item");
	repeat(5)begin
		`uvm_do_with(req,{req.wr_rd==1;})
		tx_t.push_back(req);
		end
		repeat(5)begin
		 //tx_t=new("this");
		//$cast(tx_t,req);
		tx1=tx_t.pop_back();
		`uvm_do_with(req,{req.wr_rd==0;req.addr==tx1.addr;})
    	end
endtask

endclass
