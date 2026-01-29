class apb_test extends uvm_test;
  `uvm_component_utils(apb_test)
  
  apb_environment             h_apb_env;
  apb_virtual_sequence        h_apb_vseq;
  apb_sequence                h_apb_seq;
  env_config 			      h_env_cfg;
  master_agent_config		  h_master_agent_cfg;
  slave_agent_config		  h_slave_agent_cfg;
 // apb_cov_collector		      h_cov;

  
  function new(string name="apb_test",uvm_component parent);
    super.new(name,parent);
    `uvm_info("apb_test","inside apb_test new",UVM_MEDIUM)
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    h_apb_env=apb_environment::type_id::create("h_apb_env",this);
    h_apb_vseq=apb_virtual_sequence::type_id::create("h_apb_vseq");
    h_apb_seq=apb_sequence::type_id::create("h_apb_seq");
    h_env_cfg=env_config::type_id::create("h_env_cfg");
    h_master_agent_cfg=master_agent_config::type_id::create("h_master_agent_cfg");
    h_slave_agent_cfg=slave_agent_config::type_id::create("h_slave_agent_cfg");
   // h_cov=apb_cov_collector::type_id::create("h_cov");

    
    `uvm_info("apb_test","inside apb_test build phase",UVM_MEDIUM)
    uvm_config_db #(env_config)::set(this,"*","env_config",h_env_cfg);
    uvm_config_db #(master_agent_config)::set(this,"*","master_agent_config",h_master_agent_cfg);
    uvm_config_db #(slave_agent_config)::set(this,"*","slave_agent_config",h_slave_agent_cfg);
  endfunction
  
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    `uvm_info("apb_test","inside apb_test connect phase",UVM_MEDIUM)
  endfunction
  
   function void end_of_elaboration_phase(uvm_phase phase);
    super.end_of_elaboration_phase(phase);
    uvm_top.print_topology();
  endfunction
  
  task run_phase(uvm_phase phase);
    super.run_phase(phase);
    phase.raise_objection(this);
    h_apb_vseq.start(h_apb_env.h_vseqr);
    #50;
    phase.drop_objection(this);
    `uvm_info("apb_test","inside apb_test run phase",UVM_MEDIUM)
  endtask
endclass
  
  