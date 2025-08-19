module seven_segment(
  input clk,
  input seven_reset,
  input seven_select,
  input seven_enabel,
  input [7:0] seven_data,
  output reg seven_ready,
  output reg [6:0] seg_high,
  output reg [6:0] seg_low
);
  
  
  reg [3:0] high_nibble, low_nibble;
  
  parameter s_ready = 2'b00, decode = 2'b01;
  
  reg [1:0] s_pres = s_ready ,s_next = s_ready;
  
  reg [2:0] s_count;
  
  initial 
    begin
      s_count = 0;
      seven_ready = 0;
    end
  
  
  always@(posedge clk)
    begin
      if(!seven_reset)
        begin
          high_nibble = 0;
          low_nibble = 0;
        end
      else
        begin
          case(s_pres)
            
            s_ready:
              begin
                if(seven_select & seven_enabel)
                  begin
                    seven_ready = 1;
                    high_nibble = seven_data[7:4];
                    low_nibble = seven_data[3:0];
                    s_count = 0;
                    seven_ready = 0;
                    s_next = decode;
                  end
                else
                  s_next = s_ready;
              end
            
            
            decode:
              begin
                
                case (high_nibble)
                  4'h0: seg_high = 7'b1111110;
                  4'h1: seg_high = 7'b0110000;
                  4'h2: seg_high = 7'b1101101;
                  4'h3: seg_high = 7'b1111001;
                  4'h4: seg_high = 7'b0110011;
                  4'h5: seg_high = 7'b1011011;
                  4'h6: seg_high = 7'b1011111;
                  4'h7: seg_high = 7'b1110000;
                  4'h8: seg_high = 7'b1111111;
                  4'h9: seg_high = 7'b1111011;
                  4'hA: seg_high = 7'b1110111;
                  4'hB: seg_high = 7'b0011111;
                  4'hC: seg_high = 7'b1001110;
                  4'hD: seg_high = 7'b0111101;
                  4'hE: seg_high = 7'b1001111;
                  4'hF: seg_high = 7'b1000111;
                  default: seg_high = 7'b0000000;
                endcase
                
                case (low_nibble)
                  4'h0: seg_low = 7'b1111110;
                  4'h1: seg_low = 7'b0110000;
                  4'h2: seg_low = 7'b1101101;
                  4'h3: seg_low = 7'b1111001;
                  4'h4: seg_low = 7'b0110011;
                  4'h5: seg_low = 7'b1011011;
                  4'h6: seg_low = 7'b1011111;
                  4'h7: seg_low = 7'b1110000;
                  4'h8: seg_low = 7'b1111111;
                  4'h9: seg_low = 7'b1111011;
                  4'hA: seg_low = 7'b1110111;
                  4'hB: seg_low = 7'b0011111;
                  4'hC: seg_low = 7'b1001110;
                  4'hD: seg_low = 7'b0111101;
                  4'hE: seg_low = 7'b1001111;
                  4'hF: seg_low = 7'b1000111;
                  default: seg_low = 7'b0000000;
                endcase
                s_next = s_ready;
              end
          endcase
          s_pres = s_next;
        end
    end
endmodule

            