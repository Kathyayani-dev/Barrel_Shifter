# code for environment configuration class
  ...
  class env_config extends uvm_object;
  `uvm_object_utils(env_config)

  bit has_agent=1;
  int has_no_of_agents=1;
  bit has_scoreboard=1;

  wr_config w_cfg[];
  rd_config r_cfg[];

  function new(string name = "env_config");
    super.new(name);
  endfunction

endclass
...
