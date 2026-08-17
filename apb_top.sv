`include "defines.svh"
`include "apb_master.sv"
`include "apb_package.sv"
`include "apb_if.sv"

module top();
import apb_package::*;
logic pclk;
logic presetn;

initial begin
 pclk=0;
 forever #10 pclk=~pclk;
end

initial begin
 @(posedge pclk) presetn=1;
 @(posedge pclk) presetn=0;
 @(posedge pclk) presetn=1;
end

apb_if intrf(pclk,presetn);
apb_master duv (intrf.pclk,intrf.presetn,intrf.paddr,intrf.psel,intrf.penable,intrf.pwrite,intrf.pwdata,intrf.pstrb,intrf.prdata,intrf.pready,intrf.pslverr,intrf.transfer,intrf.write_read,intrf.addr_in,intrf.wdata_in,intrf.strb_in,intrf.rdata_out,intrf.transfer_done,intrf.error);

apb_test test=new(intrf.drv,intrf.mon,intrf.in_mon);
//test1 test_1=new(intrf.drv,intrf.mon,intrf.in_mon);

initial
 begin
  test.run();
  //test_1.run();
  #1000;
  $finish();
 end
endmodule
