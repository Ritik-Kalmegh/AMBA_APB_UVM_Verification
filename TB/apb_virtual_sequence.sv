class apb_virtual_sequence extends uvm_sequence;
  `uvm_object_utils(apb_virtual_sequence)
  `uvm_declare_p_sequencer(apb_virtual_sequencer)
  apb_sequence h_seqq;
 // mul_wr_rd h_seqq2;
  
  function new(string name="apb_virtual_sequence");
    super.new(name);
    `uvm_info("apb_virtual_sequence","inside apb_virtual_sequence new",UVM_MEDIUM)
  endfunction
  
  
 virtual task body();
      `uvm_info("apb_virtual_sequence","inside apb_virtual_sequence body task",UVM_MEDIUM)

   if(p_sequencer==null) begin
     `uvm_fatal("seq err","p_sequencer is null")
   end
   
   if(p_sequencer.h_ip_seqr==null) begin
     `uvm_fatal("seq err","p_sequencer.h_ip_seqr is null")
   end
   
   h_seqq=apb_sequence::type_id::create("h_seqq");
  // h_seqq2=mul_wr_rd::type_id::create("h_seqq2");
   
   if(!h_seqq) begin
     `uvm_fatal("seq err","failed to create sequence instance")
   end
   
//    if(!h_seqq2) begin
//      `uvm_fatal("seq err","failed to create sequence instance")
//    end
   h_seqq.start(p_sequencer.h_ip_seqr);
   //h_seqq2.start(p_sequencer.h_ip_seqr);
  endtask
endclass