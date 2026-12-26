module ALU_8bit (
    input [7:0] a,
    input [7:0] b,
    input [3:0] sel,
    output reg [15:0] alu, 
    output reg[15:0]lu, 
    output reg[15:0]result,
    output reg carry,output reg [15:0]remainder,
   output reg overflow,
   output reg zero, output reg sign, output reg div_zero

);
//arithematic_unit
always @(*)
begin
  alu=16'b0;
  remainder=16'b0;
  overflow=1'b0;
  carry=1'b0;
  div_zero=1'b0;
if(sel[3]==1'b0)
begin
  case (sel[2:0])
    3'b000:
      begin
        {carry,alu[7:0]}=a+b;//addition
        overflow=(a[7]&& b[7]&& ~alu[7])||(~a[7]&& ~b[7]&& alu[7]);
         sign=alu[7];
        
      end
    3'b001:
      begin
        {carry,alu[7:0]}=a-b;//subtraction
        overflow=(a[7]&& ~b[7]&& ~alu[7])||(~a[7]&& b[7]&& alu[7]);
         sign=alu[7];

      end
      3'b010:
      begin
        alu=a*b;//multiplication
        sign=alu[15];
      end  
    3'b011:
      begin
        if(b==8'b0)
         begin
          alu=16'b0;
          div_zero=1;
         end
        else
          begin
           alu=a/b;//division
           remainder=a%b;
          end
      end    
    3'b100:
      begin
        alu=a<<1;//left_shift
        carry=a[7]; 
        sign=alu[15];
      end   
    3'b101:
      begin
        alu=a>>1;//right_shift
        carry=a[0];
        sign=alu[7];
      end
    3'b110:
        begin
          {carry, alu[7:0]}=a+8'd1;//increment
          overflow=(~a[7]&& alu[7]);
         sign=alu[7];
        end
    3'b111:
      begin
       {carry, alu[7:0]}=a-8'd1;//decrement
       overflow=(a[7]&& ~alu[7]);
       sign=alu[7];
      end 
    default:
     alu=16'b0;  
  endcase
end  
end
//logical_unit
always@(*)
begin
    lu=16'b0;
if(sel[3]==1'b1)
begin
  case(sel[2:0])
    3'b000:lu=a&b;//bitwise_and
    3'b001:lu=a|b;//bitwise_or
    3'b010:lu=~(a&b);//bitwise_nand
    3'b011:lu=~(a|b);//bitwise_nor
    3'b100:lu=~(b);//bitwise_complement_of_b 
    3'b101:lu=(a^b);//bitwise_xor
    3'b110:lu=~(a^b);//bitwise_xnor
    3'b111:lu=~(a);//bitwise_complement_of_a
    default:lu=16'b0;
  endcase
    sign=lu[7];
end    
end
always@(*)
begin
    case(sel[3])
      1'b0:result=alu;
      1'b1:result=lu;
    endcase
    zero=~|result;
end  
endmodule


