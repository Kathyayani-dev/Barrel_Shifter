# code for write driver
  ...
  class wr_drv extends uvm_driver#(wr_xtn);
  `uvm_component_utils(wr_drv)


  wr_config w_cfg;
  virtual barrel_if.DRV vif;

  function new(string name= "wr_drv",uvm_component parent);
    super.new(name,parent);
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

        //$display("simple");

   forever begin
       // $display("simple");
       seq_item_port.get_next_item(req);

       drive_item(req);
         //$display("s1");
       seq_item_port.item_done();
   end

  endtask

    task drive_item(wr_xtn req);
     @(vif.drv_cb);

      vif.drv_cb.data <= req.data;
      vif.drv_cb.shift <= req.shift;
      vif.drv_cb.dir <= req.dir;

  `uvm_info(get_type_name(),$sformatf("driven data=%0b shift=%0b dir=%0b",req.data,req.shift,req.dir),UVM_MEDIUM)
  endtask

endclass

...
