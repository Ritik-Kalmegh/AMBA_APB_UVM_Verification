class apb_slave_agent extends uvm_agent;
  `uvm_component_utils(apb_slave_agent)
  apb_slave_monitor op_mon;
  slave_agent_config		  h_slave_agent_cfg;
  
  function new(string name="apb_slave_agent",uvm_component parent);
    super.new(name,parent);
     `uvm_info("apb_slave_agent","inside apb_slave_agent new",UVM_MEDIUM)
  endfunction

  
  function void build_phase(uvm_phase phase);
		super.build_phase(phase);
    `uvm_info("apb_slave_agent","Inside apb_slave_agent build phase",UVM_LOW)
    
    if(!uvm_config_db#(slave_agent_config)::get(this,"","slave_agent_config",h_slave_agent_cfg)) begin
      `uvm_fatal("apb_slave_agent","apb_slave_agent config not collected properly")
		end

		//h_slave_agent_cfg.build_configs();
    
    if(h_slave_agent_cfg.has_slave_monitor == 1) begin
		  op_mon=apb_slave_monitor::type_id::create("op_mon",this);
	 	 end
    
  endfunction


  
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    `uvm_info("apb_slave_agent","inside apb_slave_agent connect phase",UVM_MEDIUM)
  endfunction
  
  task run_phase(uvm_phase phase);
    super.run_phase(phase);
    `uvm_info("apb_slave_agent","inside apb_slave_agent run phase",UVM_MEDIUM)
  endtask
endclass