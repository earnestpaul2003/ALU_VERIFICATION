class monitor extends uvm_monitor;
`uvm_component_utils(monitor)

uvm_analysis_port #(seq_item)ap;

seq_item s1;

virtual alu vif;


function new(string name="monitor",uvm_component parent);
super.new(name,parent);
ap = new ("ap",this);
endfunction

function void build_phase (uvm_phase phase);
super.build_phase (phase);
if(!uvm_config_db #(virtual alu)::get (this,"" ,"vif", vif))
 `uvm_fatal ("MON","virtual interface is not done")
else
`uvm_info("MON","get value",UVM_LOW)
endfunction

task run_phase (uvm_phase phase);
super.run_phase (phase);
forever begin
	#1;
s1=seq_item ::type_id::create("s1");
s1.a=vif.a;
s1.b=vif.b;
s1.sel=vif.sel;
s1.result=vif.result;
ap.write(s1);
end
endtask 
endclass









