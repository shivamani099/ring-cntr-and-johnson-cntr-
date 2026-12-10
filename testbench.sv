module tb;
  reg clk,rst;
  wire [3:0]ring_q;
  wire [3:0]johnson_q;
  
  ring_cntr r1(clk,rst,ring_q);
  johnson_cntr j1(clk,rst,johnson_q);
  
  always #5 clk=~clk;
  
  initial begin
    clk=0;
    rst=1;
  
    #10 rst=0;
    
    #100 $finish;
  end
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0,tb);
  end
  initial begin;
    $monitor("Time=%0t,clk=%b,rst=%b,ring_q=%b,johnson_q=%b",$time,clk,rst,ring_q,johnson_q);
  end
endmodule 
