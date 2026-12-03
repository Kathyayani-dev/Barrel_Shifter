# code for write monitor class
  ...
  class wr_mon extends uvm_monitor;
  `uvm_component_utils(wr_mon)
    uvm_analysis_port #(wr_xtn) ap;



  wr_config w_cfg;
  virtual barrel_if.MON1 vif;
   wr_xtn txn;

  function new(string name= "wr_mon",uvm_component parent);
    super.new(name,parent);
    ap=new("ap",this);
  endfunction

  function void build_phase(uvm_phase phase);
   super.build_phase(phase);

     if(!uvm_config_db#(wr_config)::get(this,"","wr_config",w_cfg))
     `uvm_fatal(get_type_name(),"FAILED")

       endfunction

  function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

       vif= w_cfg.vif;

  endfunction

  task run_phase(uvm_phase phase);


   forever begin
     collect_data();
   end
  endtask

  task collect_data();

    txn=wr_xtn::type_id::create("txn");

     @(vif.wr_mon);
       #1;
      txn.data = vif.wr_mon.data;
      txn.shift = vif.wr_mon.shift;
      txn.dir = vif.wr_mon.dir;

   `uvm_info(get_type_name(),$sformatf("sampled data=%0b shift=%0b dir=%0b",txn.data,txn.shift,txn.dir),UVM_LOW)
  endtask

endclass

...
