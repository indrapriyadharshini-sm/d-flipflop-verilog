// testbench code 
module d_flipflop_tb;
 reg d, clk, rst;
   wire q;
  wire q_bar;
  d_flipflop dut(
    .d(d),
    .clk(clk),
    .rst(rst),
    .q(q),
    .q_bar(q_bar));
  always #5 clk=~clk;
   initial begin
     clk=0;
      $monitor(" time=%0t clk =%b d =%b rst=%b q=%b", $time ,clk, d,rst,q);
      $dumpfile("dump.vcd");
  $dumpvars(0, d_flipflop_tb);
     rst=1; d=0;
      #6 rst=0;
  @(negedge clk) d=1;
  @(negedge clk) d=0;
      @(negedge clk) d=1;  
     @(posedge clk);
 #2 rst=1;
  #5 rst=0;
     #18  $finish;
    end 
endmodule