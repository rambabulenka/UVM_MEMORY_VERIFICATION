class mem_wr_rd_test extends uvm_test;
mem_env env;
`uvm_component_utils(mem_wr_rd_test)

function new(string name="",uvm_component parent);
	super.new(name,parent);
endfunction

function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	env=mem_env::type_id::create("env",this);
endfunction

function void end_of_elaboration_phase(uvm_phase phase);
	uvm_top.print_topology();
endfunction

task run_phase(uvm_phase phase);
mem_seq seq;
seq=mem_seq::type_id::create("seq");
phase.raise_objection(this);
seq.start(env.agent.sqr);
phase.drop_objection(this);
endtask

endclass

class mem_5wr_5rd_test extends mem_wr_rd_test;
`uvm_component_utils(mem_5wr_5rd_test)

function new(string name="",uvm_component parent);
	super.new(name,parent);
endfunction

task run_phase(uvm_phase phase);
mem_5wr_5rd seq1;
seq1=mem_5wr_5rd::type_id::create("seq1");
phase.raise_objection(this);
seq1.start(env.agent.sqr);
phase.drop_objection(this);
endtask


endclass


class test_10w_10r extends mem_wr_rd_test;
	 apb_10w_10r 10_w_10_r;

	 10_w_10_r=apb_10w_10r::type_id::create("10_w_10_r");
		phase.raise_objection(this);
		10_w_10_r.start(env.agent.sqr);
		phase.drop_objection(this);
endclass

module top;


initial begin
run_phase("");
end
endmodule
