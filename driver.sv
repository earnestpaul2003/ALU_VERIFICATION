class driver extends uvm_driver #(seq_item);

`uvm_component_utils (driver)

virtual alu vif;

seq_item s1;

function new (string name ="driver", uvm_component parent);
super.new(name,parent);
endfunction

function void build_phase (uvm_phase phase);
super.build_phase(phase);
if(!uvm_config_db # (virtual alu)::get (this,"" ,"vif", vif))
 `uvm_fatal ("DRV", "virtual interface is not done")
else
`uvm_info("DRV","get value",UVM_LOW)
endfunction

task run_phase (uvm_phase phase);
super.run_phase (phase);
forever begin

seq_item_port.get_next_item (s1);

vif.a =s1.a;
vif.b=s1.b;
vif.sel=s1.sel;
#1;
seq_item_port.item_done();
end

endtask
endclass





 
