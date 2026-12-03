# code for write agent configuration
  ...
  class wr_config extends uvm_object;
  `uvm_object_utils(wr_config)

    virtual barrel_if vif;
     uvm_active_passive_enum is_active = UVM_ACTIVE;

  function new(string name = "wr_config");
     super.new(name);
  endfunction

endclass
...
