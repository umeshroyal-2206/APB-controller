module timer(
  input clk,
  input treset,
  input tselect,
  input tenabel,
  input [7:0] load_time,
  output reg tready,
  output reg buzzer
);
  
  reg [7:0] counter;
  
  parameter s_ready = 2'b00 ,s_count = 2'b01;
  
  reg [1:0] pres_s = s_ready ,next_s = s_ready;
  
  initial
    begin
      buzzer = 0;
    end
  
  
  always@(posedge clk)
    begin
      if(!treset)
        begin
          counter = 0;
          buzzer = 0;
          tready = 0;
        end
      else 
        begin
          case(pres_s)
            
            s_ready:
              begin
                if(tselect & tenabel)
                  begin
                    tready = 1;
                    counter = load_time;
                    next_s = s_count;
                  end
                else
                  next_s = s_ready;
              end
            
            s_count:
              begin
                if(counter == 0)
                  begin
                    buzzer = 1;
                    counter = 0;
                    next_s = s_ready;
                  end
                else
                  begin
                    counter = counter-1;
                  end
              end
          endcase
          pres_s = next_s;
        end
    end
endmodule

          