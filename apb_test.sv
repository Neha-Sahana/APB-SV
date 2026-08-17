`include "defines.svh"

class apb_test;
virtual apb_if.drv drv_vif;
virtual apb_if.mon mon_vif;
virtual apb_if.in_mon mon_ip_vif;

apb_env env;

function new(virtual apb_if.drv drv_vif,virtual apb_if.mon mon_vif,virtual apb_if.in_mon mon_ip_vif);
this.drv_vif=drv_vif;
this.mon_vif=mon_vif;
this.mon_ip_vif=mon_ip_vif;
endfunction

task run();
 env=new(drv_vif,mon_vif,mon_ip_vif);
 env.build;
 env.start();
endtask
endclass

/*class test1 extends apb_test;
 apb_transaction1 trans;
  function new(virtual apb_if.drv drv_vif,virtual apb_if.mon mon_vif,virtual apb_if.in_mon mon_ip_vif);
    super.new(drv_vif,mon_vif,mon_ip_vif);
  endfunction

  task run();
    env=new(drv_vif,mon_vif,mon_ip_vif);
    env.build;
    begin 
    trans = new();
    env.generator.blueprint= trans;
    end
    env.start();
  endtask
endclass*/
