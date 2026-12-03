# code for interface of barrel shifter
  ...
  interface barrel_if(input bit clk);
  logic [3:0]data;
  logic [1:0]shift;
  logic dir;
  logic [3:0]result;

  clocking drv_cb @(posedge clk);
    default input #1 output #1;
          output data;
          output shift;
          output dir;
  endclocking

   clocking wr_mon @(posedge clk);
    default input #1 output #1;
          input data;
          input shift;
          input dir;
  endclocking

   clocking rd_mon @(posedge clk);
    default input #1 output #1;
          input result;
  endclocking

   modport DRV(clocking drv_cb);
   modport MON1(clocking wr_mon);
   modport MON2(clocking rd_mon);

endinterface

...
