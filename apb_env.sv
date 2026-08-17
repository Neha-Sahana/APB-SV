`include "defines.svh"

class apb_env;
virtual apb_if.drv drv_vif;
virtual apb_if.mon mon_vif;
virtual apb_if.in_mon mon_ip_vif;
 
mailbox #(apb_transaction) mb_ms;
mailbox #(apb_transaction) mb_gd;
mailbox #(apb_transaction) mb_ds;
//mailbox #(apb_transaction) mb_in;

apb_generator generator;
apb_driver driver;
apb_monitor monitor;
apb_scoreboard scoreboard;
//apb_input_monitor inp_mon;

function new(virtual apb_if.drv drv_vif,virtual apb_if.mon mon_vif,virtual apb_if.in_mon mon_ip_vif);
this.drv_vif=drv_vif;
this.mon_vif=mon_vif;
this.mon_ip_vif= mon_ip_vif;
endfunction

task build();
 begin
  mb_gd=new(); 
  mb_ms=new();
  mb_ds=new();
  generator=new(mb_gd);
  driver = new(mb_gd,drv_vif,mb_ds);
  //inp_mon= new(mb_in,mon_ip_vif);
  monitor=new(mb_ms,mon_vif);
  scoreboard=new(mb_ms,mb_ds);
 end
endtask

task start();
 fork               //fork-join
  generator.start();
  driver.start();
  //inp_mon.start();
  monitor.start();
  scoreboard.start();
 join
endtask
endclass
