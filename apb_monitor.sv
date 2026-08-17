`include "defines.svh"

class apb_monitor;
apb_transaction mon_trans;
mailbox #(apb_transaction) mb_ms;
virtual apb_if.mon vif;
 
covergroup mon_cg ;/*@(vif.mon_cb)*/
paddr_cp: coverpoint mon_trans.paddr {    bins low= {[0:2147483647]};
                             bins high={[2147483648:4294967295]};}
psel_cp: coverpoint mon_trans.psel {bins psel1[]={0,1}; }
penable_cp: coverpoint mon_trans.penable {bins penable1[]={0,1}; }
pwrite_cp: coverpoint mon_trans.pwrite {bins pwrite1[]={0,1}; }
transfer_done_cp: coverpoint mon_trans.transfer_done {bins transfer_done1[]={0,1}; }
error_cp: coverpoint mon_trans.error {bins error1[]={0,1}; }
pstrb_cp: coverpoint mon_trans.pstrb {bins pstrb1[]={0,1}; }
pwdata_cp: coverpoint mon_trans.pwdata {bins low= {[0:2147483647]};
                             bins high={[2147483648:4294967295]};}
rdata_cp: coverpoint mon_trans.rdata_out {bins low= {[0:127]}; bins high={[128:255]};}
pselXpenable : cross psel_cp,penable_cp;
endgroup

function new(mailbox #(apb_transaction) mb_ms,virtual apb_if.mon vif);
 this.mb_ms=mb_ms;
 this.vif=vif;
 mon_cg=new();
endfunction

/*task start();    MY TASK
repeat(4) @(vif.mon_cb);   //wait for 3+1 clock cycle ..after driver has driven the data
for(int i=0;i<`num_transactions;i++)
begin
 mon_trans=new();
 //repeat(3) @(vif.mon_cb);
  mon_trans.paddr=vif.mon_cb.paddr;
  mon_trans.psel=vif.mon_cb.psel;
  mon_trans.penable=vif.mon_cb.penable;
  mon_trans.pwrite=vif.mon_cb.pwrite;
  mon_trans.pwdata=vif.mon_cb.pwdata;
  mon_trans.transfer_done=vif.mon_cb.transfer_done;
  mon_trans.error=vif.mon_cb.error;
  mon_trans.rdata_out=vif.mon_cb.rdata_out;
  mon_trans.pstrb=vif.mon_cb.pstrb;
  //repeat(2) @(vif.mon_cb);
  mon_cg.sample(); 
  $display("OUTPUT MONITOR at time = %0t:paddr=%0h,psel=%0d,penable=%0d,pwrite=%0d,transfer_done=%0d,pwdata=%0h,rdata_out=%0h,pstrb=%0d,error=%0d",$time, mon_trans.paddr,mon_trans.psel,mon_trans.penable,mon_trans.pwrite,mon_trans.transfer_done,mon_trans.pwdata,mon_trans.rdata_out,mon_trans.pstrb,mon_trans.error);
  $display("OUTPUT MONITOR:SENDING TO SCOREBOARD");
  mb_ms.put(mon_trans);
 
 repeat(1) @(vif.mon_cb);
 
  end
  endtask*/task start();

  for(int i=0; i<`num_transactions; i++)
  begin

    //------------------- SETUP -----------------------
    @(vif.mon_cb iff (vif.mon_cb.psel && !vif.mon_cb.penable));

    mon_trans = new();

    mon_trans.paddr          = vif.mon_cb.paddr;
    mon_trans.psel           = vif.mon_cb.psel;
    mon_trans.penable        = vif.mon_cb.penable;
    mon_trans.pwrite         = vif.mon_cb.pwrite;
    mon_trans.pwdata         = vif.mon_cb.pwdata;
    mon_trans.pstrb          = vif.mon_cb.pstrb;
    mon_trans.rdata_out      = vif.mon_cb.rdata_out;
    mon_trans.transfer_done  = vif.mon_cb.transfer_done;
    mon_trans.error          = vif.mon_cb.error;

    mon_cg.sample();

    $display("OUTPUT MONITOR (SETUP) @ %0t : paddr=%0h psel=%0b penable=%0b pwrite=%0b pwdata=%0h pstrb=%0b",
              $time,
              mon_trans.paddr,
              mon_trans.psel,
              mon_trans.penable,
              mon_trans.pwrite,
              mon_trans.pwdata,
              mon_trans.pstrb);

    mb_ms.put(mon_trans);

    //------------------- ACCESS ----------------------
    @(vif.mon_cb iff (vif.mon_cb.psel && vif.mon_cb.penable));


            
    mon_trans = new();

    mon_trans.paddr          = vif.mon_cb.paddr;
    mon_trans.psel           = vif.mon_cb.psel;
    mon_trans.penable        = vif.mon_cb.penable;
    mon_trans.pwrite         = vif.mon_cb.pwrite;
    mon_trans.pwdata         = vif.mon_cb.pwdata;
    mon_trans.pstrb          = vif.mon_cb.pstrb;
    mon_trans.rdata_out      = vif.mon_cb.rdata_out;
    mon_trans.transfer_done  = vif.mon_cb.transfer_done;
    mon_trans.error          = vif.mon_cb.error;

    mon_cg.sample();

    $display("OUTPUT MONITOR (ACCESS) @ %0t : paddr=%0h psel=%0b penable=%0b pwrite=%0b pwdata=%0h pstrb=%0b",
              $time,
              mon_trans.paddr,
              mon_trans.psel,
              mon_trans.penable,
              mon_trans.pwrite,
              mon_trans.pwdata,
              mon_trans.pstrb);

    mb_ms.put(mon_trans);

    //------------------- IDLE ------------------------
    @(vif.mon_cb iff (!vif.mon_cb.psel && vif.mon_cb.transfer_done));

    mon_trans = new();

    mon_trans.paddr          = vif.mon_cb.paddr;
    mon_trans.psel           = vif.mon_cb.psel;
    mon_trans.penable        = vif.mon_cb.penable;
    mon_trans.pwrite         = vif.mon_cb.pwrite;
    mon_trans.pwdata         = vif.mon_cb.pwdata;
    mon_trans.pstrb          = vif.mon_cb.pstrb;
    mon_trans.rdata_out      = vif.mon_cb.rdata_out;
    mon_trans.transfer_done  = vif.mon_cb.transfer_done;
    mon_trans.error          = vif.mon_cb.error;

    mon_cg.sample();

    $display("OUTPUT MONITOR (IDLE) @ %0t : paddr=%0h transfer_done=%0b error=%0b",
              $time,
              mon_trans.paddr,
              mon_trans.transfer_done,
              mon_trans.error);

    mb_ms.put(mon_trans);

  end

endtask
  
  
  
  endclass



