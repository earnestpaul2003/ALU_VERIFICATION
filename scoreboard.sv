class scoreboard extends uvm_scoreboard;

`uvm_component_utils (scoreboard)

uvm_analysis_imp #(seq_item , scoreboard)aap;

function new(string name="scoreboard",uvm_component parent);
super.new(name,parent);
aap = new("aap",this);
endfunction

function void write (seq_item sb);

bit [4:0]exp;

case (sb.sel)

0:exp=sb.a+sb.b;
1:exp=sb.a-sb.b;
2:exp=sb.a&sb.b;
3:exp=sb.a|sb.b;

default :exp=0;
endcase

if (exp==sb.result)
`uvm_info ("passed",$sformatf("a=%0d,b=%0d,sel=%0d,result=%0d",sb.a,sb.b,sb.sel,sb.result),UVM_LOW)
else 
`uvm_error ("failed",$sformatf ("a=%0d,b=%0d,sel=%0d,exp=%0d",sb.a,sb.b,sb.sel,exp))

endfunction
endclass