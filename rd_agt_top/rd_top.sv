# code for Read Top module
  ...
  class rd_top extends uvm_env;
  `uvm_component_utils(rd_top)

  env_config e_cfg;
  rd_config r_cfg;
  rd_agt r_agt[];

  function new(string name= "rd_top",uvm_component parent);
    super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
   super.build_phase(phase);

if(!uvm_config_db#(env_config)::get(this,"","env_config",e_cfg))
          `uvm_fatal(get_type_name(),"FAILED")


         r_agt=new[e_cfg.has_no_of_agents];
         foreach(r_agt[i])
          begin
              r_agt[i]=rd_agt::type_id::create($sformatf("r_agt[%0d]",i),this);
              uvm_config_db#(rd_config)::set(this,$sformatf("r_agt[%0d]*",i),"rd_config",e_cfg.r_cfg[i]);
           end
    endfunction

endclass

...
