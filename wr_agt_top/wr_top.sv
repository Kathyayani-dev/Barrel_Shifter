# code for Top module 
  ...
  class wr_top extends uvm_env;
  `uvm_component_utils(wr_top)

  env_config e_cfg;
  wr_config w_cfg;
  wr_agt w_agt[];

  function new(string name= "wr_top",uvm_component parent);
    super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
   super.build_phase(phase);

     if(!uvm_config_db#(env_config)::get(this,"","env_config",e_cfg))
          `uvm_fatal(get_type_name(),"FAILED")


    w_agt=new[e_cfg.has_no_of_agents];
    foreach(w_agt[i])
    begin
     w_agt[i]=wr_agt::type_id::create($sformatf("w_agt[%0d]",i),this);
     uvm_config_db#(wr_config)::set(this,$sformatf("w_agt[%0d]*",i),"wr_config",e_cfg.w_cfg[i]);
     end
  endfunction

endclass
...
