# code for write sequence class
  ...
  class wr_seqs extends uvm_sequence#(wr_xtn);
  `uvm_object_utils(wr_seqs)

    function new(string name = "wr_seqs");
     super.new(name);
  endfunction

endclass

class wr_seq1 extends wr_seqs;
  `uvm_object_utils(wr_seq1)

    function new(string name = "wr_seq1");
     super.new(name);
    endfunction

    task body();
    // wr_xtn req;
       repeat(5)
         begin

           req=wr_xtn::type_id::create("req");

            start_item(req);
            assert(req.randomize());
            finish_item(req);

        end

  endtask

endclass

...
