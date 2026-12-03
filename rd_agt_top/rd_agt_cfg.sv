# code for Read Agent Configuration
  ...
  class rd_config extends uvm_object;
  `uvm_object_utils(rd_config)

    virtual barrel_if vif;
     uvm_active_passive_enum is_active = UVM_PASSIVE;

  function new(string name = "rd_config");
     super.new(name);
  endfunction

endclass
...
