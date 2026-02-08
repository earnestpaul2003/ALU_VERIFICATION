`include "uvm_macros.svh";
import uvm_pkg::*;

`include "seq_item.sv"
`include "sequence.sv"
`include "seqr.sv"
`include "interface.sv"
`include "driver.sv"
`include "monitor.sv"
`include "agent.sv"
`include "scoreboard.sv"
`include "env.sv"
`include "test.sv"
`include "dut.sv"

module top ;
alu vif ();
dut d1 (.a(vif.a),.b(vif.b),.sel(vif.sel),.result(vif.result));
initial begin
    uvm_config_db #(virtual alu)::set(null,"*","vif",vif);
    run_test("test");
  end
endmodule

 



