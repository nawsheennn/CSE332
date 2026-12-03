// file: datapath.v

`include "adder.v"
`include "alu32.v"
`include "flopr_param.v"
`include "mux2.v"
`include "mux4.v"
`include "regfile32.v"
`include "signext.v"
`include "sl2.v"

`timescale 1ns/1ns

module Datapath(input clk,
                input reset,
                input RegDst,
                input RegWrite,
                input ALUSrc,
                input Jump,
                input MemtoReg,
                input PCSrc,
                input [3:0] ALUControl,
                input [31:0] ReadData,
                input [31:0] Instr,
                output [31:0] PC,
                output ZeroFlag,
                output [31:0] datatwo, 
                output [31:0] ALUResult,
                input JR);


wire [31:0] PCNext, PCplus4, PCbeforeBranch, PCBranch;
wire [31:0] extendedimm, extendedimmafter, MUXresult, dataone, aluop2;
wire [4:0] writereg;
wire [4:0] writeopmux_output; 
wire [31:0] resultmux_output;
wire [31:0] jumpmux_output;
wire sel_writeregfinal;

assign sel_writeregfinal = Jump & Instr [26];

// PC 
flopr_param #(32) PCregister(clk,reset, PC,PCNext);
adder #(32) pcadd4(PC, 32'd4 ,PCplus4);
sll2 shifteradd2(extendedimm,extendedimmafter);
adder #(32) pcaddsigned(extendedimmafter,PCplus4,PCbeforeBranch);
mux2 #(32) branchmux(PCplus4 , PCbeforeBranch, PCSrc, PCBranch);
mux2 #(32) jumpmux(PCBranch, {PCplus4[31:28],Instr[25:0],2'b00 }, Jump, jumpmux_output);

// Register File 

registerfile32 RF(clk,RegWrite, reset, Instr[25:21], Instr[20:16], writereg, MUXresult, dataone,datatwo); 
mux2 #(5) writeopmux(Instr[20:16],Instr[15:11],RegDst, writeopmux_output);
mux2 #(32) resultmux(ALUResult, ReadData, MemtoReg, resultmux_output);

// ALU

alu32 alucomp(dataone, aluop2, ALUControl, Instr[10:6], ALUResult, ZeroFlag);
signext immextention(Instr[15:0],extendedimm);
mux2 #(32) aluop2sel(datatwo,extendedimm, ALUSrc, aluop2);

mux2 #(5) writeregfinal (writeopmux_output, {5{1'b1}}, sel_writeregfinal, writereg);
mux2 #(32) writedatasel (resultmux_output, PCplus4, sel_writeregfinal, MUXresult);

mux2 #(32) PCfinal (jumpmux_output, dataone, JR, PCNext);

endmodule

