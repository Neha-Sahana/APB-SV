`include "defines.svh"

/*class apb_scoreboard;
apb_transaction mon2scb_trans,drv2scb_trans;
//mon_in2scb_trans;
mailbox #(apb_transaction) mb_ms;
mailbox #(apb_transaction) mb_ds;
int match=0;
int miss=0;
int count;
apb_transaction dummy;
function new(mailbox #(apb_transaction) mb_ms,mailbox #(apb_transaction) mb_ds);
 this.mb_ms=mb_ms;
 this.mb_ds=mb_ds;
endfunction

task start();
count=0;
for(int i=0;i<`num_transactions;i++)
 begin
  drv2scb_trans=new();
  mon2scb_trans=new();
  //mb_in.get(mon_in2scb_trans);
  
  mb_ms.get(mon2scb_trans);
  mb_ds.get(drv2scb_trans);
  
        

mb_ms.get(mon2scb_trans);  // idle (transfer_done = 1)

  if(drv2scb_trans.write_read==1)
     begin 
     if (mon2scb_trans.psel===1 && mon2scb_trans.penable==0 && mon2scb_trans.pwdata==0 && mon2scb_trans.pstrb==0 && mon2scb_trans.error==0 && mon2scb_trans.transfer_done==0 &&count==0) 
    begin ++match; 
    count++; 
    $display("DATA MATCH SUCCESSFUL(SETUP). MATCH count = %0d,count=%0d",match,count); 
    $display("S=========================================================================================="); 
    end 
    else if (mon2scb_trans.psel===1 && mon2scb_trans.paddr==drv2scb_trans.addr_in && mon2scb_trans.penable==1 && drv2scb_trans.wdata_in==0 && drv2scb_trans.strb_in==0 && drv2scb_trans.pslverr==0 && mon2scb_trans.transfer_done==0 && count==1) 
    begin ++match;
     ++count; 
    $display("DATA MATCH SUCCESSFUL(ACCESS). MATCH count = %0d,count=%0d",match,count); 
    $display("S=========================================================================================="); 
    end 
    else if (mon2scb_trans.psel===0 && mon2scb_trans.paddr==drv2scb_trans.addr_in && mon2scb_trans.penable==0 && drv2scb_trans.wdata_in==mon2scb_trans.pwdata && drv2scb_trans.strb_in==mon2scb_trans.pstrb && drv2scb_trans.pslverr==mon2scb_trans.error && mon2scb_trans.transfer_done==1 && count==2) 
    begin ++match; count=0; 
    $display("DATA MATCH SUCCESSFUL(Transfer high and IDLE). MATCH count = %0d,count=%0d",match,count); $display("S=========================================================================================="); 
    end
  
    
   else
     begin
     ++miss;
       $display("DATA FAILED. MISS count = %0d",miss); 
       $display("S==========================================================================================");
       end
       $display("--------------------------------------------------------------------------");
$display("SCOREBOARD @ %0t", $time);
$display("ADDR     : EXP=%0h  ACT=%0h", drv2scb_trans.addr_in,  mon2scb_trans.paddr);
$display("WDATA    : EXP=%0h  ACT=%0h", drv2scb_trans.wdata_in, mon2scb_trans.pwdata);
$display("PSTRB    : EXP=%0b  ACT=%0b", drv2scb_trans.strb_in,  mon2scb_trans.pstrb);
$display("PSLVERR  : EXP=%0b  ACT=%0b", drv2scb_trans.pslverr,  mon2scb_trans.error);
$display("PREADY   : EXP=%0b  ACT=%0b", drv2scb_trans.pready,   mon2scb_trans.transfer_done);
$display("--------------------------------------------------------------------------");
     end 
  /*else 
   begin     
      if(/*mon_in2scb_trans.psel===mon2scb_trans.psel && mon_in2scb_trans.addr_in==mon2scb_trans.paddr && /*mon_in2scb_trans.penable==mon2scb_trans.penable && mon_in2scb_trans.prdata==mon2scb_trans.rdata_out && mon_in2scb_trans.pslverr==mon2scb_trans.error && mon_in2scb_trans.pready==mon2scb_trans.transfer_done)
      begin
       ++match;
       $display("DATA MATCH SUCCESSFUL. MATCH count = %0d",match); 
       $display("S==========================================================================================");
       end
      else
       begin
       ++miss;
       $display("DATA FAILED. MISS count = %0d",miss); 
       $display("S==========================================================================================");
       end
       $display("--------------------------------------------------------------------------");
$display("SCOREBOARD READ CHECK @ %0t", $time);
$display("ADDR      : EXP=%0h  ACT=%0h", mon_in2scb_trans.addr_in,  mon2scb_trans.paddr);
$display("PRDATA    : EXP=%0h  ACT=%0h", mon_in2scb_trans.prdata,   mon2scb_trans.rdata_out);
$display("PSLVERR   : EXP=%0b  ACT=%0b", mon_in2scb_trans.pslverr,  mon2scb_trans.error);
$display("PREADY    : EXP=%0b  ACT=%0b", mon_in2scb_trans.pready,   mon2scb_trans.transfer_done);
$display("--------------------------------------------------------------------------");
    end
    $display("SCOREBOARD:matches = %0d , misses:%0d", match,miss); 
    end
endtask

endclass*/





class apb_scoreboard;

  apb_transaction drv_trans;
  apb_transaction mon_trans[3];

  mailbox #(apb_transaction) mb_ds;
  mailbox #(apb_transaction) mb_ms;

  int match = 0;
  int miss  = 0;

  function new(mailbox #(apb_transaction) mb_ms,
               mailbox #(apb_transaction) mb_ds);

    this.mb_ms = mb_ms;
    this.mb_ds = mb_ds;

  endfunction


  task start();

    for(int txn=0; txn<`num_transactions; txn++)
    begin

      drv_trans = new();
      mb_ds.get(drv_trans);

      //----------------------------------------------------
      // Receive SETUP, ACCESS and IDLE
      //----------------------------------------------------

      for(int i=0;i<3;i++)
      begin
        mon_trans[i]=new();
        mb_ms.get(mon_trans[i]);
      end

      //----------------------------------------------------
      // SETUP CHECK
      //----------------------------------------------------

      if(mon_trans[0].psel==1 &&
         mon_trans[0].penable==0)
      begin
        $display("SETUP PASS");
      end
      else
      begin
        miss++;
        $display("SETUP FAIL");
      end

      //----------------------------------------------------
      // ACCESS CHECK
      //----------------------------------------------------

      if(mon_trans[1].psel==1 &&
         mon_trans[1].penable==1 &&
         mon_trans[1].pwrite==drv_trans.write_read &&
         mon_trans[1].paddr==drv_trans.addr_in &&
         mon_trans[1].pwdata==drv_trans.wdata_in &&
         mon_trans[1].pstrb==drv_trans.strb_in)
      begin
        $display("ACCESS PASS");
      end
      else
      begin
        miss++;
        $display("ACCESS FAIL");
      end

      //----------------------------------------------------
      // IDLE CHECK
      //----------------------------------------------------

      if(mon_trans[2].psel==0 &&
         mon_trans[2].penable==0 &&
         mon_trans[2].transfer_done==1 &&
         mon_trans[2].paddr==drv_trans.addr_in &&
         mon_trans[2].pwdata==drv_trans.wdata_in &&
         mon_trans[2].pstrb==drv_trans.strb_in)
      begin
        match++;
        $display("IDLE PASS");
      end
      else
      begin
        miss++;
        $display("IDLE FAIL");
      end

      //----------------------------------------------------
      // Print Summary
      //----------------------------------------------------

      $display("-----------------------------------------------");
      $display("Transaction %0d",txn+1);
      $display("Driver Addr  : %h",drv_trans.addr_in);
      $display("Monitor Addr : %h",mon_trans[2].paddr);
      $display("Driver Data  : %h",drv_trans.wdata_in);
      $display("Monitor Data : %h",mon_trans[2].pwdata);
      $display("Driver Strb  : %b",drv_trans.strb_in);
      $display("Monitor Strb : %b",mon_trans[2].pstrb);
      $display("-----------------------------------------------");

    end

    $display("-------------------------------------");
    $display("TOTAL MATCH = %0d",match);
    $display("TOTAL MISS  = %0d",miss);
    $display("-------------------------------------");

  endtask

endclass
