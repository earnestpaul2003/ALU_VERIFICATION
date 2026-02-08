class seq_item extends uvm_sequence_item;
`uvm_object_utils(seq_item)

rand logic [3:0] a,b;
rand logic [1:0]sel;
logic [4:0]result;

function new (string name="seq_item");
super.new(name);
endfunction 

endclass 
