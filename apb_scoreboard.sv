`include "defines.svh"

class apb_scoreboard;
apb_transaction mon_in2scb_trans,mon2scb_trans;
mailbox #(apb_transaction) mb_ms;
mailbox #(apb_transaction) mb_in;
int match=0;
int miss=0;

function new(mailbox #(apb_transaction) mb_ms,mailbox #(apb_transaction) mb_in);
 this.mb_ms=mb_ms;
 this.mb_in=mb_in;
endfunction

task start();
for(int i=0;i<`num_transactions;i++)
 begin
  mon_in2scb_trans=new();
  mon2scb_trans=new();
  mb_in.get(mon_in2scb_trans);
  mb_ms.get(mon2scb_trans);
  
  if(mon_in2scb_trans.write_read==1)
    begin
     if(/*mon_in2scb_trans.psel===mon2scb_trans.psel &&*/ mon_in2scb_trans.addr_in==mon2scb_trans.paddr && /*mon_in2scb_trans.penable==mon2scb_trans.penable &&*/ mon_in2scb_trans.wdata_in==mon2scb_trans.pwdata && mon_in2scb_trans.strb_in==mon2scb_trans.pstrb && mon_in2scb_trans.pslverr==mon2scb_trans.error && mon_in2scb_trans.pready==mon2scb_trans.transfer_done)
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
     end 
  else 
   begin     
      if(/*mon_in2scb_trans.psel===mon2scb_trans.psel &&*/ mon_in2scb_trans.addr_in==mon2scb_trans.paddr && /*mon_in2scb_trans.penable==mon2scb_trans.penable &&*/ mon_in2scb_trans.prdata==mon2scb_trans.rdata_out && mon_in2scb_trans.pslverr==mon2scb_trans.error && mon_in2scb_trans.pready==mon2scb_trans.transfer_done)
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
    end
    $display("SCOREBOARD:matches = %0d , misses:%0d", match,miss); 
 end
endtask

endclass
