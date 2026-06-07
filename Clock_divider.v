`timescale 1ns / 1ps
module SPI_clock_divider#(parameter divider=100)(
   input clk,
   input rst,
   output reg sclk);
   
   reg [15:0]count;
   always@(posedge clk or posedge rst)
   begin
     if(rst)
      begin
       count<=0;
       sclk<=0;
      end
     else
      begin
       if(count==(divider/2)-1)
       begin
         count<=0;
         sclk<=~sclk;
       end
       else
       begin
        count<=count+1;
       end
      end
      end
endmodule
