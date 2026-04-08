class mem_agent extends uvm_agent;
mem_sqr sqr;
mem_drv drv;
`uvm_component_utils(mem_agent)

function new(string name="",uvm_component parent);
	super.new(name,parent);
endfunction

function void build_phase(uvm_phase phase);
	super.build_phase(phase);
	sqr=mem_sqr::type_id::create("sqr",this);
	drv=mem_drv::type_id::create("drv",this);
endfunction

function void connect_phase(uvm_phase phase);
	drv.seq_item_port.connect(sqr.seq_item_export);
endfunction
endclass
