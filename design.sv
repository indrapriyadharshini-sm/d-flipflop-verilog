// design code 
module d_flipflop(output reg q, output wire q_bar, input wire clk,input wire rst, input wire d);
  assign q_bar=~q;
  always @(posedge clk or posedge rst  )begin
    if (rst)
      q<=1'b0;
  else 
    q<=d;
  end 
endmodule