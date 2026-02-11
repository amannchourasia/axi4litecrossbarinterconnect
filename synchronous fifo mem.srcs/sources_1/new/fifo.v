module fifo(
input [7:0]data_in,
output [7:0]data_out,
input wr,rd,clk,rst, 
output reg full,empty
    );
    reg [4:0]rd_add_ptr, wr_add_ptr;
    wire [4:0] w1,w2;
    
memory x1(
rd_add_ptr ,wr_add_ptr ,
rd, wr ,
data_in,
data_out,
full,
empty ,
clk
    );
    
    assign w1=wr_add_ptr+1'b1;
    assign w2=rd_add_ptr+1'b1;
always @(posedge clk ,posedge rst) begin
       if (rst) begin
       rd_add_ptr<=5'b00000; 
       wr_add_ptr<=5'b00000;
       end
       else if (wr)wr_add_ptr <= wr_add_ptr+1'b1;
       else if (rd)rd_add_ptr <= rd_add_ptr+1'b1;
end 
always @(posedge clk, posedge rst) begin
if (rst) begin empty<=1'b1 ;
       full<=1'b0;
       end
else if(w2==wr_add_ptr && rd) 
 empty<=1'b1;
else if (rd_add_ptr==wr_add_ptr && wr)
 empty<=1'b0; 
 
 else if(w1==rd_add_ptr && wr) 
 full<=1'b1;
else if(wr_add_ptr==rd_add_ptr && rd)
 full<=1'b0;
end
endmodule
module memory(
input [4:0] addr_rd ,addr_wr ,
input rd, wr ,
input [7:0]data_in,
output reg[7:0]data_out,
input full,
input empty ,
input clk
    );
  reg [7:0]mem[31:0];
  
  always @(posedge clk ) begin
  data_out=8'bxxxxxxxx;
  if (rd & ~empty) data_out=mem[addr_rd];
  if (wr & ~full ) mem[addr_wr]=data_in;   
  end
endmodule
