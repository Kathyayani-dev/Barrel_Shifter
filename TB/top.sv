# code for Top Module
  ...
  module top();

   import uvm_pkg::*;
   import pkg::*;
   `include "uvm_macros.svh"

   bit clk = 0;
   always #5 clk = ~clk;

   barrel_if vif(clk);
   barrel_shifter DUT (.clk(clk),
                       .data(vif.data),
                       .shift(vif.shift),
                       .dir(vif.dir),
                       .result(vif.result)
                       );
    initial
       begin
          uvm_config_db#(virtual barrel_if)::set(null,"*","vif",vif);
           run_test("test");
        end


endmodule
...
