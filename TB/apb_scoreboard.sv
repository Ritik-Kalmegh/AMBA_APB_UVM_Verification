class apb_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(apb_scoreboard)
 
  `uvm_analysis_imp_decl(_ip_imp)
  `uvm_analysis_imp_decl(_op_imp)
  
  uvm_analysis_imp_ip_imp #(apb_sequence_item,apb_scoreboard) master_mon2scbd_imp_port;
  uvm_analysis_imp_op_imp #(apb_sequence_item,apb_scoreboard) slave_mon2scbd_imp_port;
  
   apb_sequence_item h_pkt;
  apb_sequence_item g_exp_data_q[$], g_act_data_q[$];
  apb_sequence_item act_data,exp_data;
  //int array_ip[bit[31:0]];
  //int array_op[bit[31:0]];
  int pass_cnt=0;
  int fail_cnt=0;
  
  function new(string name="apb_scoreboard",uvm_component parent);
    super.new(name,parent);
    `uvm_info("apb_scoreboard","inside apb_scoreboard new",UVM_MEDIUM)
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
     `uvm_info("apb_scoreboard","inside apb_scoreboard build phase",UVM_MEDIUM)
     master_mon2scbd_imp_port=new("master_mon2scbd_imp_port",this);
     slave_mon2scbd_imp_port=new("slave_mon2scbd_imp_port",this);
    h_pkt=apb_sequence_item::type_id::create("h_pkt");
  endfunction
  
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    `uvm_info("apb_scoreboard","inside apb_scoreboard connect phase",UVM_MEDIUM)
  endfunction
  
  function void write_ip_imp(apb_sequence_item h_pkt);
     int a,b;
    a=h_pkt.pwdata;
    b=h_pkt.prdata;
    $display("a=%0d,b=%0d",a,b);
    g_exp_data_q.push_back(h_pkt);
    
//     array_ip[h_pkt.paddr]=h_pkt.pwdata;
//     $display("Array_ip is : %p",array_ip);
    
    `uvm_info("seq",$sformatf("Inside the apb_scoreboard apb_master_monitor values are %s items ",h_pkt.sprint()),UVM_MEDIUM);
   
  endfunction
  
  function void write_op_imp(apb_sequence_item h_pkt);
    int a,b;
    a=h_pkt.pwdata;
    b=h_pkt.prdata;
    $display("a=%0d,b=%0d",a,b);
    if(h_pkt.prdata>0) begin
      g_act_data_q.push_back(h_pkt);
    end
//       array_op[h_pkt.paddr]=h_pkt.prdata;
//       $display("Array_op is : %p",array_op);
      
      
      `uvm_info("seq",$sformatf("Inside the scoreboard apb_slave_monitor values are %s items ",h_pkt.sprint()),UVM_MEDIUM);
    
 endfunction
 
  
  task run_phase(uvm_phase phase);
    super.run_phase(phase);
    `uvm_info("apb_scoreboard","inside apb_scoreboard run phase",UVM_MEDIUM)
    forever begin 
      
     
      `uvm_info("RUN_PHASE", $sformatf("Length of ip_queue and op_queue is %0d and %0d respectively",g_exp_data_q.size(),g_act_data_q.size()), UVM_LOW)
      compare_it();
    end 
  endtask
  
  virtual task compare_it();
    act_data=new();
    exp_data=new();
      wait(g_exp_data_q.size()>0);
      wait(g_act_data_q.size()>0);
    act_data = g_act_data_q.pop_front();
    exp_data = g_exp_data_q.pop_front();
    //wait(act_data>0);
    if(exp_data.pwdata == act_data.prdata) begin
      pass_cnt++;
      `uvm_info("COMAPRE", $sformatf("PASSED ,At time : %0t Exp_data is MATCHED with ACT_DATA ----expx_data = %0d ,act_data =%0d",$time,exp_data.pwdata,act_data.prdata), UVM_LOW)
    end

    else
      begin
        `uvm_info("COMAPRE", $sformatf("FAILED ,At time : %0t Exp_data is NOT MATCHED with ACT_DATA ----expx_data = %0d ,act_data =%0d",$time,exp_data.pwdata,act_data.prdata), UVM_LOW)
        fail_cnt++;
      end
  endtask
	
 virtual function void report_phase(uvm_phase phase);
    `uvm_info("REPORT_PHASE", $sformatf("Scoreboard results: Passed = %0d, Failed = %0d", pass_cnt, fail_cnt), UVM_NONE)
    if (fail_cnt > 0) begin
      `uvm_error("REPORT_PHASE", $sformatf("Test FAILED with %0d mismatches", fail_cnt))
    end else begin
      `uvm_info("REPORT_PHASE", "Test PASSED with all data matching", UVM_NONE)
    end
  endfunction
  
endclass