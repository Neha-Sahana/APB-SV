`include "defines.svh"

class apb_ref_model;
apb_transaction ref_trans;
mailbox #(apb_transaction) mb_dr;
mailbox #(apb_transaction) mb_rs;

function new(mailbox #(apb_transaction) mb_dr,mailbox #(apb_transaction) mb_rs);
 this.mb_dr=mb_dr;
 this.mb_rs=mb_rs;
endfunction

task start();
  for(int i=0;i<`num_transactions;i++)
  begin
  ref_trans=new();
  mb_dr.get(ref_trans);
  if(ref_trans.transfer) begin
  ref_trans.psel=0;
  ref_trans.penable=0;

  //#1;
  
  ref_trans.paddr  = ref_trans.addr_in;
  ref_trans.pwrite = ref_trans.write_read;
  ref_trans.pwdata = ref_trans.wdata_in;
  ref_trans.pstrb  = ref_trans.strb_in;
  ref_trans.psel=1;
  ref_trans.penable=0;
 // #1;

  ref_trans.transfer_done=ref_trans.pready;
  ref_trans.error = ref_trans.pslverr;
// Compute expected outputs
if (ref_trans.pready && ref_trans.transfer) begin
      ref_trans.psel=1;
  ref_trans.penable=0;
   end
   else if(!ref_trans.pready && ref_trans.transfer) begin
            ref_trans.psel=1;
           ref_trans.penable=1;
    end
    else if(ref_trans.pready && !ref_trans.transfer)
    begin
      ref_trans.psel=0;
      ref_trans.penable=0;
  end
  else 
    begin
      ref_trans.psel=1;
      ref_trans.penable=1;
  end
    
    if (!ref_trans.write_read) 
        ref_trans.rdata_out = ref_trans.prdata;
        
    else
        ref_trans.rdata_out = 0
        ;end
        mb_rs.put(ref_trans);
        $display("REF MODEL at time=%0d: paddr=%0h psel=%0d penable=%0d pwrite=%0d transfer_done=%0d pwdata=%0h rdata_out=%0h pstrb=%0b error=%0d",$time,
               ref_trans.paddr,
               ref_trans.psel,
               ref_trans.penable,
               ref_trans.pwrite,
               ref_trans.transfer_done,
               ref_trans.pwdata,
               ref_trans.rdata_out,
               ref_trans.pstrb,
               ref_trans.error);


  end
endtask
endclass 



























  /* @(vif.ref_cb) ;
   ref_trans.psel=0;
   ref_trans.penable=0;
     if( ref_trans.transfer==1)
      begin
       /*@(vif.ref_cb);
        ref_trans.psel=1;
        ref_trans.penable=0;
        ref_trans.paddr=ref_trans.addr_in;
        ref_trans.pwrite=ref_trans.write_read;
        ref_trans.pwdata=ref_trans.wdata_in;
        ref_trans.pstrb=ref_trans.strb_in;
        //@(vif.ref_cb); 
        
        if(vif.ref_cb.pready) begin
        ref_trans.psel=1;
        ref_trans.penable=1;
        end
        else
          begin
        ref_trans.psel=0;
        ref_trans.penable=0;
        end
        
           if(!ref_trans.pslverr) begin
              ref_trans.rdata_out=ref_trans.prdata;
              ref_trans.transfer_done=1;
              ref_trans.error=0;
              ref_trans.psel=0;
              ref_trans.penable=0;
           end
           else 
            begin
              ref_trans.error=ref_trans.pslverr;
              ref_trans.rdata_out='hz;
              ref_trans.transfer_done=0;
              ref_trans.psel=0;
              ref_trans.penable=0;
         end    
         mb_rs.put(ref_trans);       	
         $display("REF MODEL at time=%0d: paddr=%0h psel=%0d penable=%0d pwrite=%0d transfer_done=%0d pwdata=%0h rdata_out=%0h pstrb=%0h error=%0d",$time,
               ref_trans.paddr,
               ref_trans.psel,
               ref_trans.penable,
               ref_trans.pwrite,
               ref_trans.transfer_done,
               ref_trans.pwdata,
               ref_trans.rdata_out,
               ref_trans.pstrb,
               ref_trans.error);
               
 end
      else
      begin
        @(vif.ref_cb) ;
        ref_trans.psel=0;
        ref_trans.penable=0;
        ref_trans.error=ref_trans.pslverr;
        ref_trans.rdata_out='hz;
        ref_trans.transfer_done=0;
        ref_trans.paddr='hz;
        ref_trans.pwrite='hz;
        ref_trans.pwdata='hz;
        ref_trans.pstrb='hz;
        mb_rs.put(ref_trans); 
        $display("REF MODEL at time:%0d : paddr=%0h psel=%0d penable=%0d pwrite=%0d transfer_done=%0d pwdata=%0h rdata_out=%0h pstrb=%0h error=%0d",$time,
               ref_trans.paddr,
               ref_trans.psel,
               ref_trans.penable,
               ref_trans.pwrite,
               ref_trans.transfer_done,
               ref_trans.pwdata,
               ref_trans.rdata_out,
               ref_trans.pstrb,
               ref_trans.error);
          
           end
  end
endtask*/

