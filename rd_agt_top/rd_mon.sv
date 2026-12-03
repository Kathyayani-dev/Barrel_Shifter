# code for Read Monitor class
  ...
  lass rd_mon extends uvm_monitor;
  `uvm_component_utils(rd_mon)


  rd_config r_cfg;
  virtual barrel_if.MON2 vif;
  uvm_analysis_port #(wr_xtn) aph;
  wr_xtn trans;

  function new(string name= "rd_mon",uvm_component parent);
    super.new(name,parent);
    aph=new("aph",this);
  endfunction

  function void build_phase(uvm_phase phase);
   super.build_phase(phase);

     if(!uvm_config_db#(rd_config)::get(this,"","rd_config",r_cfg))
     `uvm_fatal(get_type_name(),"FAILED")

       endfunction

  function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

       vif= r_cfg.vif;

  endfunction

   task run_phase(uvm_phase phase);


      forever
        begin
        collect_data();
      end
  endtask

  task collect_data();

     trans=wr_xtn::type_id::create("trans");

      @(vif.rd_mon);
       //#1;
       trans.result = vif.rd_mon.result;

        aph.write(trans);

  `uvm_info(get_type_name(),$sformatf("sampled result=%0d",trans.result),UVM_LOW)
   endtask

endclass
...
