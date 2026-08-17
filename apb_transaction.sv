`include "defines.svh"

class apb_transaction;
rand logic unsigned[`data_width-1:0] prdata,wdata_in;
rand logic transfer,write_read,pslverr,pready;
rand logic [`addr_width-1:0] addr_in;
rand logic [(`data_width/8)-1:0] strb_in;
logic [`addr_width-1:0] paddr;
logic psel,penable,pwrite,transfer_done,error;
logic [`data_width-1:0] pwdata,rdata_out;
logic [(`data_width/8)-1:0] pstrb;


constraint c2{
             
              transfer==1;}


virtual function apb_transaction copy();
copy=new();
copy.prdata=this.prdata;
copy.wdata_in=this.wdata_in;
copy.strb_in=this.strb_in;
copy.pready=this.pready;
copy.transfer=this.transfer;
copy.write_read=this.write_read;
copy.pslverr=this.pslverr;
copy.addr_in=this.addr_in;
copy.strb_in=this.strb_in;
return copy;
endfunction
endclass

/*class apb_transaction1 extends apb_transaction;
 constraint pready_high {pready==1;}
 
 virtual function apb_transaction copy();
  apb_transaction1 copy1;
  copy1=new();
 copy1.prdata=this.prdata;
 copy1.wdata_in=this.wdata_in;
 copy1.strb_in=this.strb_in;
 copy1.pready=this.pready;
 copy1.transfer=this.transfer;
 copy1.write_read=this.write_read;
 copy1.pslverr=this.pslverr;
 copy1.addr_in=this.addr_in;
 copy1.strb_in=this.strb_in;
  return copy1;
  endfunction
endclass*/


