# code for scoreboard 
  ...
  class scoreboard extends uvm_scoreboard;

  `uvm_component_utils(scoreboard)

  uvm_tlm_analysis_fifo #(wr_xtn) wr_fifo;
  uvm_tlm_analysis_fifo #(wr_xtn) rd_fifo;

  wr_xtn wr_txn;
  wr_xtn rd_txn;

  bit [3:0] expected_q[$];
  bit [3:0] result;

  function new(string name="scoreboard", uvm_component parent);
    super.new(name,parent);
    wr_fifo = new("wr_fifo",this);
    rd_fifo = new("rd_fifo",this);
  endfunction

  task run_phase(uvm_phase phase);

    wr_txn = wr_xtn::type_id::create("wr_txn");
    rd_txn = rd_xtn::type_id::create("rd_txn");

    fork

    //---------------------------------
    // WRITE SIDE
    //---------------------------------
    forever begin

      wr_fifo.get(wr_txn);

      if(wr_txn.dir == 1'b0) begin
        case(wr_txn.shift)
          2'b00: result = wr_txn.data;
          2'b01: result = {wr_txn.data[2:0],1'b0};
          2'b10: result = {wr_txn.data[1:0],2'b00};
          2'b11: result = {wr_txn.data[0],3'b000};
        endcase
      end
 else begin
        case(wr_txn.shift)
          2'b00: result = wr_txn.data;
          2'b01: result = {1'b0,wr_txn.data[3:1]};
          2'b10: result = {2'b00,wr_txn.data[3:2]};
          2'b11: result = {3'b000,wr_txn.data[3]};
        endcase
      end

      expected_q.push_back(result);

      `uvm_info("SB",
        $sformatf("Expected=%0b Queue=%0d",result,expected_q.size()),
        UVM_LOW)

    end

    //---------------------------------
    // READ SIDE
    //---------------------------------
    forever begin

      rd_fifo.get(rd_txn);

      if(expected_q.size() > 0) begin

        result = expected_q.pop_front();

        if(rd_txn.result == result)
          `uvm_info("SB",
            $sformatf("MATCH Exp=%0b Act=%0b",result,rd_txn.result),
            UVM_LOW)
        else
          `uvm_error("SB",
            $sformatf("MISMATCH Exp=%0b Act=%0b",result,rd_txn.result))

      end
 else begin
        `uvm_warning("SB","Queue Empty")
      end

    end

    join

  endtask

endclass
...
  
