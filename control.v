// file: control.v
`timescale 1ns/1ns

module Controlunit(input [5:0] Opcode, 
               input [5:0] Func,
               input Zero,
               output reg MemtoReg,
               output reg  MemWrite,
               output reg  ALUSrc,
               output reg  RegDst,
               output reg  RegWrite,
               output reg  Jump,
               output PCSrc,
               output reg  [3:0] ALUControl,
               output reg JR);
  

reg [8:0] temp;
reg Branch,B;

always @(*) begin 

    case (Opcode) 
        6'b000000: begin                          // R-type
                    
                   if (Func==6'b001000) temp <= 9'b010000000;     
                   else temp <= 9'b110000000; 

                    case (Func)
                    6'b100000: ALUControl <= 4'b0000;    // ADD
                    6'b100001: ALUControl <= 4'b0000;    // ADDU
                    6'b100010: ALUControl <= 4'b0001;    // SUB
                    6'b100011: ALUControl <= 4'b0001;    // SUBU
                    6'b100100: ALUControl <= 4'b0010;    // AND
                    6'b100101: ALUControl <= 4'b0011;    // OR
                    6'b100110: ALUControl <= 4'b0100;    // XOR
                    6'b100111: ALUControl <= 4'b1010;    // NOR
                    6'b101010: ALUControl <= 4'b1000;    // SLT
                    6'b101011: ALUControl <= 4'b1001;    // SLTU
                    6'b000000: ALUControl <= 4'b0101;    // SLL
                    6'b000010: ALUControl <= 4'b0110;    // SRL
                    6'b000011: ALUControl <= 4'b0111;    // SRA
                    6'b000100: ALUControl <= 4'b1011;    // SLLV
                    6'b000110: ALUControl <= 4'b1100;    // SRLV
                    6'b000111: ALUControl <= 4'b1101;    // SRAV
                    6'b001000: ALUControl <= 4'b0000;    // JR

                endcase

            end

        6'b100011: begin                          // LW — Opcode = 35
                        temp <= 9'b101001000;  
                        ALUControl <= 4'b0000;
                    end

        6'b101011: begin                          // SW — Opcode = 43
                         temp <= 9'b001010000;      
                         ALUControl <= 4'b0000;
                    end  

        6'b000100: begin                          // BEQ — Opcode = 4
                        temp <= 9'b000100000;      
                         ALUControl <= 4'b0001; 
                    end      

        6'b000101: begin                          // BNE — Opcode = 5
                        temp <= 9'b000100010;  
                        ALUControl <= 4'b0001; 
                    end

        6'b001000: begin                          // ADDI — Opcode = 8
                        temp <= 9'b101000000;  
                        ALUControl <= 4'b0000; 
                    end  

        6'b001001: begin                          // ADDIU — Opcode = 9
                        temp <= 9'b101000000;  
                        ALUControl <= 4'b0000; 
                    end  

        6'b001100: begin                          // ANDI — Opcode = 12
                        temp <= 9'b101000000;  
                        ALUControl <= 4'b0010; 
                    end 

        6'b001101: begin                          // ORI — Opcode = 13
                        temp <= 9'b101000000;  
                        ALUControl <= 4'b0011; 
                    end  

        6'b001110: begin                          // XORI — Opcode = 14
                        temp <= 9'b101000000;  
                        ALUControl <= 4'b0100; 
                    end       

        6'b001010: begin                          // SLTI — Opcode = 10
                        temp <= 9'b101000000;  
                        ALUControl <= 4'b1000; 
                    end 

        6'b001011: begin                          // SLTIU — Opcode = 11
                        temp <= 9'b101000000;  
                        ALUControl <= 4'b1001; 
                    end  

        6'b000010: begin                          // J — Opcode = 2
                        temp <= 9'b000000100;  
                        ALUControl <= 4'b0010; 
                    end 
                        
        6'b001111:  begin                         // LUI — Opcode = 15
                        temp <= 9'b101000000;  
                        ALUControl <= 4'b1110; 
                    end          

        6'b000011: begin                          // JAL — Opcode = 3
                        temp <= 9'b100000100;  
                        ALUControl <= 4'b0010; 
                    end 

        default:   temp <= 9'bxxxxxxxxx;      //NOP
        
    endcase
   

    {RegWrite,RegDst,ALUSrc,Branch,MemWrite,MemtoReg,Jump,B,JR} = temp;

end 

assign PCSrc = Branch & (Zero ^ B);

endmodule
