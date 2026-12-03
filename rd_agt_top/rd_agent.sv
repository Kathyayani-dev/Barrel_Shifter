# code for Read agent class
  ...
  class rd_agt extends uvm_agent;
  `uvm_component_utils(rd_agt)


  rd_config r_cfg;
  rd_mon mon;

  function new(string name= "rd_agt",uvm_component parent);
    super.new(name,parent);
  endfunction

  function void build_phase(uvm_phase phase);
   super.build_phase(phase);

     if(!uvm_config_db#(rd_config)::get(this,"","rd_config",r_cfg))
     `uvm_fatal(get_type_name(),"FAILED")


     mon=rd_mon::type_id::create("mon",this);

       endfunction

endclass

...
