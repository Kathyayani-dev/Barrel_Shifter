# code for environment class
  ...
  class env extends uvm_env;
  `uvm_component_utils(env)

  env_config e_cfg;
  rd_top r_top;
  wr_top w_top;
  scoreboard scb;

  function new(string name = "env",uvm_component parent);
    super.new(name,parent);
  endfunction

 function void build_phase(uvm_phase phase);
  super.build_phase(phase);
  if(!uvm_config_db#(env_config)::get(this,"","env_config",e_cfg))
     `uvm_fatal(get_type_name(),"FAILED")

  if(e_cfg.has_agent)

   begin

     w_top=wr_top::type_id::create("w_top",this);
     r_top=rd_top::type_id::create("r_top",this);

   end

   scb=scoreboard::type_id::create("scb",this);

  endfunction

  function void connect_phase(uvm_phase phase);
       super.connect_phase(phase);

    w_top.w_agt[0].monh.ap.connect(scb.wr_fifo.analysis_export);
   r_top.r_agt[0].mon.aph.connect(scb.rd_fifo.analysis_export);

  endfunction

endclass

...
