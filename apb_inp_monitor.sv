`include "defines.svh"

class apb_input_monitor;
    apb_transaction in_trans;
    mailbox #(apb_transaction) mb_in;
    virtual apb_if.in_mon vif;


    function new(mailbox #(apb_transaction) mb_in,
                 virtual apb_if.in_mon vif);
        this.mb_in = mb_in;
        this.vif   = vif;
    endfunction

    task start();
    repeat(6) @(vif.in_mon_cb);
        for(int i=0;i<`num_transactions;i++)
        begin
               
                in_trans = new();
                in_trans.transfer = vif.in_mon_cb.transfer;
                in_trans.write_read = vif.in_mon_cb.write_read;
                in_trans.addr_in= vif.in_mon_cb.addr_in;
                in_trans.wdata_in = vif.in_mon_cb.wdata_in;
                in_trans.strb_in = vif.in_mon_cb.strb_in;
                in_trans.prdata = vif.in_mon_cb.prdata;
                in_trans.pready= vif.in_mon_cb.pready;
                in_trans.pslverr= vif.in_mon_cb.pslverr;
                
                $display("INPUT MONITOR @ %0t addr=%0h transfer=%0b write=%0b  wdata=%0h strb=%0b pready=%0b prdata=%0h pslverr=%0b", $time,in_trans.addr_in,in_trans.transfer,in_trans.write_read,          in_trans.wdata_in,in_trans.strb_in,in_trans.pready,in_trans.prdata,in_trans.pslverr);
                $display("INPUT MONITOR:SENDING TO SCOREBOARD");
                 mb_in.put(in_trans);
                 repeat(1) @(vif.in_mon_cb);
                 
           
        end
    endtask
    
endclass
