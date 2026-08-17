`include "defines.svh"

class apb_driver;
apb_transaction drv_trans;
mailbox #(apb_transaction)mb_gd;
mailbox #(apb_transaction)mb_ds;
virtual apb_if.drv vif;

covergroup dr_cg;
prdata_cp :coverpoint drv_trans.prdata {bins low= {[0:2147483647]};
                             bins high={[2147483648:4294967295]};}
//presetn_cp :coverpoint drv_trans.presetn {bins pr1[]={0,1};}
pready_cp :coverpoint drv_trans.pready {bins pr[]={0,1};}
pslverr_cp :coverpoint drv_trans.pslverr {bins psl1[]={0,1};}
transfer_cp :coverpoint drv_trans.transfer {bins tr1[]={0,1};}
write_read_cp: coverpoint drv_trans.write_read {bins wr1[]={0,1};}
addr_in_cp :coverpoint drv_trans.addr_in { bins low= {[0:2147483647]};
                             bins high={[2147483648:4294967295]};}
strb_in_cp :coverpoint drv_trans.strb_in {bins psrb={[0:15]};}
preadyxtransfer : cross pready_cp,transfer_cp ;
endgroup

function new(mailbox #(apb_transaction)mb_gd,virtual apb_if.drv vif,mailbox #(apb_transaction)mb_ds);
 this.mb_gd=mb_gd;
 this.mb_ds=mb_ds;
 this.vif=vif;
 dr_cg=new();
endfunction

task start();
repeat(3)@(vif.drv_cb);
 // so that the transactions start after reset is deasserted
for(int i=0;i<`num_transactions;i++) //to synchronize with monitor
begin
 drv_trans=new();  
 mb_gd.get(drv_trans);
 if(!vif.drv_cb.presetn)
  
  begin
   vif.drv_cb.prdata<=0;
   vif.drv_cb.wdata_in<=0;
   vif.drv_cb.strb_in<=0;
   vif.drv_cb.pready<=0;
   vif.drv_cb.transfer<=0;
   vif.drv_cb.write_read<=0;
   vif.drv_cb.pslverr<=0;
   vif.drv_cb.addr_in<=0;
   vif.drv_cb.strb_in<=0;
   mb_ds.put(drv_trans);
   $display("==========================================================================================");
   $display("DRIVER hit reset@:%0d",$time);
   repeat(1)@(vif.drv_cb);     //wait for just 1 clock cycle      initially(2)
  end
 else
  //repeat(1) @(vif.drv_cb)
  begin
   
   vif.drv_cb.prdata<=drv_trans.prdata;
   vif.drv_cb.wdata_in<=drv_trans.wdata_in;
   vif.drv_cb.strb_in<=drv_trans.strb_in;
   
   vif.drv_cb.pready<=drv_trans.pready;
   vif.drv_cb.transfer<=drv_trans.transfer;
   vif.drv_cb.write_read<=drv_trans.write_read;
   vif.drv_cb.pslverr<=drv_trans.pslverr;
   vif.drv_cb.addr_in<=drv_trans.addr_in;
   vif.drv_cb.strb_in<=drv_trans.strb_in;
   mb_ds.put(drv_trans);

   dr_cg.sample();
   $display("==========================================================================================");
    $display("DRIVER has driven the data to DUT @:%0d",$time); 
    $display("DRIVER @ %0t : transfer=%0b write_read=%0b addr_in=%0h wdata_in=%0h strb_in=%0b prdata=%0h pready=%0b pslverr=%0b",
         $time,
         vif.drv_cb.transfer,
         vif.drv_cb.write_read,
         vif.drv_cb.addr_in,
         vif.drv_cb.wdata_in,
         vif.drv_cb.strb_in,
         vif.drv_cb.prdata,
         vif.drv_cb.pready,
         vif.drv_cb.pslverr);
    $display("DRIVER:INPUT FUNCTIONAL COVERAGE = %0d", dr_cg.get_coverage()); 

    repeat(3)@(vif.drv_cb);   //wait for just 1 extra cycle   initially(4)
  end
 end
endtask
endclass



/* Driver with pready declared 
   vif.drv_cb.prdata<=drv_trans.prdata;
   vif.drv_cb.wdata_in<=drv_trans.wdata_in;
   vif.drv_cb.strb_in<=drv_trans.strb_in;
   
   vif.drv_cb.pready<=drv_trans.pready;
   vif.drv_cb.transfer<=drv_trans.transfer;
   vif.drv_cb.write_read<=drv_trans.write_read;
   vif.drv_cb.pslverr<=drv_trans.pslverr;
   vif.drv_cb.addr_in<=drv_trans.addr_in;
   vif.drv_cb.strb_in<=drv_trans.strb_in;
   //mb_dr.put(drv_trans);

   dr_cg.sample();
   $display("==========================================================================================");
    $display("DRIVER has driven the data to DUT @:%0d",$time); 
    $display("DRIVER @ %0t : transfer=%0b write_read=%0b addr_in=%0h wdata_in=%0h strb_in=%0b prdata=%0h pready=%0b pslverr=%0b",
         $time,
         vif.drv_cb.transfer,
         vif.drv_cb.write_read,
         vif.drv_cb.addr_in,
         vif.drv_cb.wdata_in,
         vif.drv_cb.strb_in,
         vif.drv_cb.prdata,
         vif.drv_cb.pready,
         vif.drv_cb.pslverr);
    $display("DRIVER:INPUT FUNCTIONAL COVERAGE = %0d", dr_cg.get_coverage()); 

    repeat(1)@(vif.drv_cb);   //wait for just 1 extra cycle   initially(4) */
