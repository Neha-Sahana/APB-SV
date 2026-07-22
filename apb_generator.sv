`include "defines.svh"

class apb_generator;
apb_transaction blueprint;
mailbox #(apb_transaction) mb_gd;

function new(mailbox #(apb_transaction) mb_gd);
 blueprint=new();
 this.mb_gd=mb_gd;
endfunction

task start();
for(int i=0;i<`num_transactions;i++)
begin
 assert(blueprint.randomize());
 mb_gd.put(blueprint.copy());
end
endtask
endclass
