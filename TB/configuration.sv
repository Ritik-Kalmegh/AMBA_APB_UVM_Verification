class master_agent_config extends uvm_object;
	`uvm_object_utils(master_agent_config)

	uvm_active_passive_enum is_active;

	bit has_master_seqr;
	bit has_master_driver;
	bit has_master_monitor;


	function new(string name = "master_agent_config");
		super.new(name);
		is_active = UVM_ACTIVE;
		 has_master_seqr = 1'b1;
		 has_master_driver = 1'b1;
		 has_master_monitor = 1'b1;
		 `uvm_info("master_agent_config","Inside new",UVM_LOW)
	endfunction
endclass


class slave_agent_config extends uvm_object;
	`uvm_object_utils(slave_agent_config)

	uvm_active_passive_enum is_passive;

	
	bit has_slave_monitor;


	function new(string name = "master_agent_config");
		super.new(name);
		is_passive = UVM_PASSIVE;
		 has_slave_monitor = 1'b1;
		 `uvm_info("master_agent_config","Inside new",UVM_LOW)
	endfunction
endclass


class env_config extends uvm_object;
	`uvm_object_utils(env_config)

	bit has_master_agent;
	bit has_slave_agent;
	bit has_vseqr;
	bit has_scoreboard;
	bit has_cov_collect;
	
	function new(string name = "env_config");
		super.new(name);
	endfunction

       function void build_configs();
	   has_master_agent = 1'b1;
	   has_slave_agent = 1'b1;
	   has_vseqr = 1'b1;
	   has_scoreboard = 1'b1;
	   has_cov_collect = 1'b1;
	endfunction

endclass

