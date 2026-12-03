# code for Test Packages
  ...
  package pkg;

  import uvm_pkg::*;
  `include "uvm_macros.svh"

  `include "wr_config.sv"
  `include "rd_config.sv"
  `include "env_config.sv"

  `include "wr_xtn.sv"

  `include "wr_seqs.sv"
  `include "wr_seqr.sv"
  `include "wr_drv.sv"
  `include "wr_mon.sv"
  `include "wr_agt.sv"
  `include "wr_top.sv"

  `include "rd_mon.sv"
  `include "rd_agt.sv"
 `include "rd_top.sv"

 `include "scoreboard.sv"
 `include "env.sv"
 `include "test.sv"

endpackage
...
