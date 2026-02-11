module fi(
input[7:0]data_in,
output[7:0]data_out,
input rd,wr,clk,rst
output reg full,empty
);
  reg[4:0]rd_add_ptr,wr_add_ptr;
  wire[4:0] w1,w2;

module memory (data_in,
rd, wr,
add_rd_ptr,
add_wr_ptr,
empty,
full,
clk
data_out
);

assign w1 = add_wr_ptr + 1'b1;
assign w2 = add_rd_ptr + 1'b1;

always@(posedge clk,posedge rst)begin
if(rst)
wr_add_ptr = 5'b00000;
wr_rd_ptr = 5'b00000;
else if(wr_add_ptr = wr_add_ptr+1'b1)
else if(rd_add_ptr = rd_add_ptr+1'b1)
endmodule