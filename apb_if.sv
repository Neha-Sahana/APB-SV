`include "defines.svh"

interface apb_if(input bit pclk,presetn);
logic[`data_width-1:0] prdata,wdata_in;  //inputs
logic pready,transfer,write_read,pslverr;
logic [`addr_width-1:0] addr_in;

logic [(`data_width/8)-1:0] strb_in;
logic [`addr_width-1:0] paddr;  //outputs
logic psel,penable,pwrite,transfer_done,error;
logic [`data_width-1:0] pwdata,rdata_out;
logic [(`data_width/8)-1:0] pstrb;

clocking drv_cb @(posedge pclk);
default input #0 output #0;
output prdata,wdata_in,strb_in,pready,transfer,write_read,pslverr,addr_in;
input presetn;
endclocking

clocking mon_cb @(posedge pclk);
default input #0 output #0;
input transfer,paddr,psel,penable,pwrite,transfer_done,error,pwdata,rdata_out,pstrb;
endclocking

clocking in_mon_cb @(posedge pclk);
    default input #0 output #0;

    input presetn;
    
    input transfer;
    input write_read;
    input addr_in;
    input wdata_in;
    input strb_in;

    input prdata;
    input pready;
    input pslverr;
endclocking

modport in_mon(clocking in_mon_cb);
modport drv(clocking drv_cb);
modport mon(clocking mon_cb);

endinterface


