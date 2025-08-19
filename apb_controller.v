 // Code your design here
module APB_controller#(parameter data = 8)(
  input clk,
  input reset,
  input pready,
  input w_r,
  input [data-1 : 0] apb_addr,
  input [data-1 : 0] in_data,
  
  //output's of apb controller
  output reg [2:0] pselect,
  output reg penabel,
  output reg [data-1 : 0] write_data,
  output reg [data-1 : 0] write_addr,
  output reg out_w_r,
  
  //read data from peripherals
  input buzzer,
  
  //output from the apb controller after reading a data from peripheral
  output reg peripheral2,
  
  //segemnt output 
  input [6:0] segment1, segment2,
  output reg [6:0] peripheral4_1, peripheral4_2
);
  
  
  parameter ideal = 0 ,decode = 1 ,timer_access = 2 ,timer_read = 3 ,timer_setup = 4 ,s_decoder_access = 5 ,s_decoder_read = 6 , s_decoder_setup = 7;
  
  
  reg [3:0] p_state = ideal , n_state = ideal;
  
  reg [2:0] wait_count;
  
  reg sel ;
  
  initial 
    begin
      sel = 0;
      peripheral2 = 0;
      wait_count = 0;
    end
  
  
  parameter ss1min=8'h00;//0
  parameter ss1max=8'h82;//130
  parameter ss2min=8'h83;//131
  parameter ss2max=8'hFF;//255

  
  always@(posedge clk)
    
    begin
      case(p_state)
        
        ideal:
          begin
            if(reset) 
              begin
                penabel = 0;
                sel = 0;
                out_w_r = w_r;
                n_state = decode;
              end
            else
              n_state = ideal;
          end
        
        decode:
          begin
            if(apb_addr >= ss1min & apb_addr <= ss1max)
              begin
                pselect = 3'b010;
                sel = 1;
                n_state = timer_setup;
              end
            else if (apb_addr >= ss2min & apb_addr <= ss2max)
              begin
                pselect = 3'b100;
                sel = 1;
                n_state = s_decoder_setup;
              end
            else
              pselect = 3'b000;
          end
        
        
        timer_setup:
          begin
            if(sel)
              begin
                penabel = 1;
                write_data = in_data;
                n_state = timer_access;
              end
            else
              n_state = ideal;
          end
        
        
        timer_access:
          begin
            if (penabel & pready)
              begin
                n_state = timer_read;
              end
            else
              n_state = timer_access;
          end
        
        
        timer_read:
          begin
            if(buzzer)
              begin
                peripheral2 = buzzer;
                n_state = ideal;
              end
            else
              n_state = timer_read;
          end
        
        
        s_decoder_setup:
          begin
            if(sel)
              begin
                penabel = 1;
                write_data = in_data;
                n_state = s_decoder_access;
              end
            else
              n_state = s_decoder_setup;
          end
        
        
        s_decoder_access:
          begin
            if(penabel & pready)
              begin
                n_state = s_decoder_read;
              end
            else
              n_state = s_decoder_access;
          end
        
        
        s_decoder_read:
          begin
            if(wait_count == 5)
              begin
                peripheral4_1 = segment1;
                peripheral4_2 = segment2;
                wait_count = 0;
                n_state = ideal;
              end
            else
              wait_count = wait_count + 1;
          end
        
      endcase
      p_state = n_state;
    end
  
endmodule

            
  
  

