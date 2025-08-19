`include "apb_controller.v"
`include "timer.v"
`include "segment_decoder.v"

module top_apb(
  input clk,
  input reset,
  input w_r,
  input [7:0] addr,
  input [7:0] data,
  output wire [7:0] out_data,
  output wire [6:0] segment1, segment2
);
  
  
  wire [7:0] w_data ,w_addr;
  
  wire [2:0] w_select;
  
  wire w_enabel ,w_w_r ,w_ready ,w_timer_ready ,w_segment_ready;
  
  wire w_timer_data;
  
  wire w_timer_raw;
  
  wire [6:0] w_segmnet1_raw, w_segment2_raw;
  
  wire timer_reset = (w_select[1]) ? reset : 1'b0;
  
  wire segment_reset = (w_select[2]) ? reset : 1'b0;
  
  
  APB_controller controller(.clk(clk),
                            .reset(reset),
                            .pready(w_ready),
                            .w_r(w_r),
                            .apb_addr(addr),
                            .in_data(data),
                            .pselect(w_select),
                            .penabel(w_enabel),
                            .write_data(w_data),
                            .write_addr(w_addr),
                            .out_w_r(w_w_r),//read or write signal
                            .buzzer(w_timer_raw),//output from timer module
                            .segment1(w_segmnet1_raw),
                            .segment2(w_segment2_raw),//out data from seven segment
                            .peripheral2(w_timer_data),//timer
                            .peripheral4_1(segment1),
                            .peripheral4_2(segment2)
                           );
  
  
  timer timer(.clk(clk),
              .treset(timer_reset),
              .tselect(w_select[1]),
              .tenabel(w_enabel),
              .tready(w_timer_ready),
              .load_time(w_data),
              .buzzer(w_timer_raw)//buzzer from timer
             );
  
  
  
  seven_segment seven(.clk(clk),
                      .seven_reset(segment_reset),
                      .seven_select(w_select[2]),
                      .seven_enabel(w_enabel),
                      .seven_data(w_data),
                      .seven_ready(w_segment_ready),
                      .seg_high(w_segment2_raw),//reading the data from seven_segment 1
                      .seg_low(w_segmnet1_raw)//reading seven segment 2
                     );
  
  
  
  assign out_data = (w_select[1]) ? w_timer_data:
                    8'd0;
  
  assign w_ready = (w_select[1]) ? w_timer_ready :
                   (w_select[2]) ? w_segment_ready:
                    1'b0;
  
  
                     
endmodule