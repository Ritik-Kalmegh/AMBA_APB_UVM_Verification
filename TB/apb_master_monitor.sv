class apb_master_monitor extends uvm_monitor;
  `uvm_component_utils(apb_master_monitor)
   virtual apb_interface vif;
   uvm_analysis_port#(apb_sequence_item) master_mon2scbd;
   apb_sequence_item h_pkt;
  
  function new(string name="apb_master_monitor",uvm_component parent);
    super.new(name,parent);
    `uvm_info("apb_master_monitor","inside apb_master_monitor new",UVM_MEDIUM)
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
     master_mon2scbd=new("master_mon2scbd",this);
     h_pkt=apb_sequence_item::type_id::create("h_pkt");
    
    if(!uvm_config_db #(virtual apb_interface)::get(this,"","intf1",vif))begin 
      `uvm_fatal("apb_master_monitor","danger !!")
    end 
    `uvm_info("apb_master_monitor","inside apb_master_monitor build phase",UVM_MEDIUM)
  endfunction
  
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    if(!uvm_config_db #(virtual apb_interface)::get(this,"","intf1",vif)) 
      begin
        `uvm_fatal("apb_master_monitor","config get unsuccess at apb_master_monitor!!")
      end
    else
        begin
        `uvm_info("apb_master_monitor","config get success at apb_master_monitor!!",UVM_MEDIUM)
        end
    `uvm_info("apb_master_monitor","inside apb_master_monitor connect phase",UVM_MEDIUM)
  endfunction
  
  task run_phase(uvm_phase phase);
    super.run_phase(phase);
    `uvm_info("apb_master_monitor","inside apb_master_monitor run phase",UVM_MEDIUM)
    
    forever begin
      @(posedge vif.pclk);
      if(vif.preset==1 && vif.pwrite==1  && vif.psel==1 &&vif.penable==1 && vif.pwdata>0 && vif.paddr>0)
      begin
        h_pkt=apb_sequence_item::type_id::create("h_pkt");
        h_pkt.paddr=vif.paddr;
        h_pkt.pwrite=vif.pwrite;
        h_pkt.pwdata=vif.pwdata;
        h_pkt.psel=vif.psel;
        h_pkt.penable=vif.penable;
        master_mon2scbd.write(h_pkt);
        `uvm_info("apb_master_monitor","Input data packet is received !!!",UVM_MEDIUM)
        h_pkt.print();
      end
      end
    
  endtask
  
endclass