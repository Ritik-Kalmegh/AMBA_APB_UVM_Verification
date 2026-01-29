class apb_sequence extends uvm_sequence#(apb_sequence_item);
  `uvm_object_utils(apb_sequence)
  apb_sequence_item h_pkt;
  bit [4:0][31:0] addr_arr;
  int add;
  int i;
  function new(string name ="apb_sequence");
    super.new(name);
    `uvm_info("apb_sequence","inside apb_sequence new",UVM_MEDIUM)
  endfunction
  
  virtual task body();
  
  	single_write();
  	single_read();
  // #10;
    
    repeat(16) begin 
    single_write();
  	single_read();
   end
  //  #10;
   mul_write_start();
   mul_read_start();
    
  endtask
  
  
  
  virtual task single_write();
    h_pkt=apb_sequence_item::type_id::create("h_pkt");
    start_item(h_pkt);
    h_pkt.randomize();
    h_pkt.pwrite='b1;
    add=h_pkt.paddr;
    finish_item(h_pkt);
    
   
  endtask
  
  
  virtual task single_read();
    start_item(h_pkt);
    h_pkt.pwrite='b0;
    h_pkt.paddr=add;
    finish_item(h_pkt);
  endtask
  
  virtual task mul_write_start();
    i=0;
    repeat(5) begin 
    h_pkt=apb_sequence_item::type_id::create("h_pkt");
    start_item(h_pkt);
    h_pkt.randomize();
      h_pkt.pwrite='b1;
      addr_arr[i]=h_pkt.paddr;
    finish_item(h_pkt);
      i++;
    end
  endtask
  
   virtual task mul_read_start();
    i=0;
     repeat(5) begin 
    	start_item(h_pkt);
      	h_pkt.pwrite='b0;
      	h_pkt.paddr=addr_arr[i];
    	finish_item(h_pkt);
      i++;
    end
  endtask
endclass
    




// class mul_wr_rd extends apb_sequence;
//   `uvm_object_utils(mul_wr_rd)
//   apb_sequence_item h_pkt;
  
//   function new(string name =" mul_wr_rd");
//     super.new(name);
//     `uvm_info(" mul_wr_rd","inside  mul_wr_rd new",UVM_MEDIUM)
//   endfunction
  
//   virtual task body();
// //     repeat(11) begin
// //    mul_write_start();
// //    #15;
// //    mul_write_end();
    
// //    mul_read_start();
// //    mul_read_end();
// //     end
//   endtask
  
//   virtual task mul_write_start();
//      h_pkt=apb_sequence_item::type_id::create("h_pkt");
//    // repeat(10) begin
//     start_item(h_pkt);
//      assert(h_pkt.randomize());
//     h_pkt.paddr=32'b01;
   
//     h_pkt.psel='b1;
//     h_pkt.pwrite='b1;
//     h_pkt.penable='b1;
//    // end
//     finish_item(h_pkt);
    
//     if(h_pkt==null) begin
//       `uvm_fatal("seq err","packet is not generated")
//     end
//      h_pkt.print();
//     `uvm_info("seq",$sformatf("Done generation of data is %s items",h_pkt), UVM_MEDIUM)
//     `uvm_info("apb seq","inside seq task body",UVM_MEDIUM)
//   endtask
  
//    virtual task mul_write_end();
//    //  h_pkt=apb_sequence_item::type_id::create("h_pkt");
//     start_item(h_pkt);
//     h_pkt.psel='b0;
//     h_pkt.pwrite='b0;
//     h_pkt.penable='b0;
//     finish_item(h_pkt);
    
//     if(h_pkt==null) begin
//       `uvm_fatal("seq err","packet is not generated")
//     end
//      h_pkt.print();
//     `uvm_info("seq",$sformatf("Done generation of data is %s items",h_pkt), UVM_MEDIUM)
//     `uvm_info("apb seq","inside seq task body",UVM_MEDIUM)
//   endtask
  
//    virtual task mul_read_start();
//      h_pkt=apb_sequence_item::type_id::create("h_pkt");
//     start_item(h_pkt);
//     h_pkt.paddr=32'b01;
//     h_pkt.psel='b1;
//     h_pkt.pwrite='b0;
//     h_pkt.penable='b1;
//     finish_item(h_pkt);
    
//     if(h_pkt==null) begin
//       `uvm_fatal("seq err","packet is not generated")
//     end
//      h_pkt.print();
//     `uvm_info("seq",$sformatf("Done generation of data is %s items",h_pkt), UVM_MEDIUM)
//     `uvm_info("apb seq","inside seq task body",UVM_MEDIUM)
//   endtask
  
//    virtual task mul_read_end();
//  //    h_pkt=apb_sequence_item::type_id::create("h_pkt");
//     start_item(h_pkt);
//     h_pkt.psel='b0;
//     h_pkt.pwrite='b0;
//     h_pkt.penable='b0;
//     finish_item(h_pkt);
    
//     if(h_pkt==null) begin
//       `uvm_fatal("seq err","packet is not generated")
//     end
//      h_pkt.print();
//     `uvm_info("seq",$sformatf("Done generation of data is %s items",h_pkt), UVM_MEDIUM)
//     `uvm_info("apb seq","inside seq task body",UVM_MEDIUM)
//   endtask
// endclass