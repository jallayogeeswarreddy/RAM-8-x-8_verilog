//======================================================
// Project      : 8x8 RAM Design Using Verilog HDL
// Engineer     : Jalla Yogeeswar Reddy
// File Name    : RAM.v
// Description  : 8-bit wide, 8-depth synchronous
//                read/write RAM with active-high
//                asynchronous reset.
//======================================================

module RAM (
module RAM
  (input rst,clk,w_enb,
   input [2:0] w_addr,
   input [2:0] r_addr,
   input [7:0] d_in,
   output  reg [7:0] d_out);
  reg [7:0] mem[7:0];
  integer i;
  always@(posedge clk or posedge rst)
    begin
      if(rst)begin
        for( i = 0; i< 8; i = i+1)
          mem[i]<= 0;
          d_out <= 0;
        
      end
      else 
        if(w_enb)
         mem[w_addr] <= d_in;
        else if(w_enb == 0 )
         d_out <= mem[r_addr];
    end
endmodule
