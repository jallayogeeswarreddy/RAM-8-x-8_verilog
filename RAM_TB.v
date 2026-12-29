//======================================================
// Project      : 8x8 RAM Design Using Verilog HDL
// File Name    : RAM_TB.v
// Description  : Self-checking testbench for an 8x8 RAM
//                design.
// 
// Verification :
//   1. Initial reset verification
//   2. Reading initialized memory locations
//   3. Writing to all 8 memory locations
//   4. Reading back stored data
//   5. Overwriting existing memory locations
//   6. Expected vs actual output comparison
//
// Simulator    : Icarus Verilog
// Waveform     : EPWave
//======================================================

module RAM_TB;
module RAM_TB;
  reg rst_,clk_,w_enb_;
  reg [2:0] w_addr_;
  reg [2:0] r_addr_;
  reg [7:0] d_in_;
  wire [7:0] d_out_;
  
  reg [7:0] exp_mem [7:0];
  reg [7:0] exp_out;
  integer errors,i;
  
  RAM dut( rst_,clk_,w_enb_,w_addr_,r_addr_,d_in_,d_out_);
  
  initial begin
    {clk_,w_enb_,w_addr_,r_addr_,d_in_} = 0;
    $dumpfile("RAM.vcd");
    $dumpvars(0,RAM_TB);
  end
  initial clk_ = 0;
  always #5 clk_ = ~clk_ ;
  //task for checking 
  task check;
    begin
      if( exp_out !== d_out_ )
        begin
        errors = errors +1;
          $display("FAILED AT t = %0t , expected = %b but got = %b", $time, exp_out , d_out_);
        end
     end
  endtask
  //task for writing 
  task write(input [2:0]a, input [7:0]d);
    begin
      @(negedge clk_);
      w_enb_ = 1;
      w_addr_ = a;
      d_in_ = d;
      @(posedge clk_);
      exp_mem[a] = d ;
      #1;
      check;
      end
  endtask
  //task for reading
  task read(input [2:0]a);
    begin
      @(negedge clk_);
      w_enb_ = 0;
      r_addr_ = a;
      @(posedge clk_);
      exp_out = exp_mem[a];
      #1;
      check;
    end
  endtask
  //test sequence
  initial begin
    exp_out = 0;
    for (i = 0; i < 8; i = i + 1) exp_mem[i] = 0;
    errors = 0;
    rst_ = 1;
    #1;
    for(i = 0; i < 8 ;i = i+1) read(i);
    #20;
    rst_ = 0;
    w_enb_ = 1;
    for(i=0; i<8;i = i+1) write(i,8'hA0 + i);
    #1;
    for(i=0; i<8;i = i+1) read(i);
    #10;
    write( 3, 8'b 01001010);
    read(3);
    if( errors)
      $display("FAIL with %b errors", errors);
    else
      $display("PASS");
    $finish;
  end
endmodule
