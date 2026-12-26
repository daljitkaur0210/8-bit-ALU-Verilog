module alu_test;
 reg[7:0]a;
 reg[7:0]b;
 reg [3:0] sel;
 wire [15:0] alu;
 wire [15:0] lu;
 wire [15:0] remainder;
 wire [15:0] result;
 wire carry,overflow,zero,sign,div_zero;
ALU_8bit uut(a,b,sel,alu,lu,result,carry,remainder,overflow,zero,sign,div_zero);
initial begin
    $dumpfile("alu_output.vcd");
    $dumpvars(0,alu_test);
    $monitor($time,"select=%b,a=%d,b=%d,result=%d,remainder=%d,carry=%b,overflow=%b,zero=%b,sign=%b,div_zero=%b",sel,a,b,result,remainder,carry,overflow,zero,sign,div_zero);
    #5 a=8'd25; b=8'd15; sel=4'b0000;
    #5 a=8'd125; b=8'd1; sel=4'b0000;
    #5 a=8'd50; b=8'd20; sel=4'b0001;
  #5 a=8'd20; b=8'd20; sel=4'b0001;
     #5 a=8'd20; b=8'd15; sel=4'b0010;
     #5 a=8'd20; b=8'd0; sel=4'b0011;
     #5 a=8'b10000110; b=8'd0; sel=4'b0101;
     #5 a=8'd127; b=8'd0; sel=4'b0110;

   #5 sel=4'b1000; a=8'b11001010; b=8'b10101100;
     #5 sel=4'b1001;
     #5 sel=4'b1010;
     #5 sel=4'b1011;
     #5 sel=4'b1100;
     #5 sel=4'b1101;
    #5 sel=4'b1110;
    #5 sel=4'b1111;
     #5 $finish;
end


endmodule


