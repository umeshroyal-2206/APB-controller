// Code your testbench here
module tb;
  reg clk = 0;
  reg reset;
  reg w_r;
  reg [7:0] addr;
  reg [7:0] data;
  wire [7:0] out_data;
  wire [6:0] segment1;
  wire [6:0] segment2;
  
  
  top_apb dut (.clk(clk),.reset(reset),.w_r(w_r),.addr(addr),.data(data),.out_data(out_data),.segment1(segment1),.segment2(segment2));
  
  
  always #5 clk = ~clk;
  
  
  initial 
    begin
      $dumpfile("test.vcd");
      $dumpvars( );
      reset = 0; 
      #10
      reset = 1;
      w_r = 0;
      addr = 8'b0000_0101;//TIMER
      data = 8'b0001_0010;
      #100
      addr = 8'b1110_0011;//SEGMENT
      data = 8'b1010_0011;
//       #100
//       reset = 0;
    end
  
endmodule


