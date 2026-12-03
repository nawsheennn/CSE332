//file: MIPS_SCP.v
`include "rom.v"
`include "ram.v"
`include "control.v"
`include "datapath.v"

`timescale 1ns/1ns

module MIPS_SCP (input clk, input reset);

wire [31:0] PC;
wire [31:0] Instr;

wire MemtoReg, MemWrite, ALUSrc, RegDst, RegWrite, Jump, PCSrc, JR;
wire [3:0] ALUControl; 

wire [31:0] ReadData, ALUResult, datatwo;
wire ZeroFlag;

rom #(depth = 256, bits = 8, width = 32) rom1 (PC, Instr);

Controlunit control1 (Instr[31:26], Instr[5:0], ZeroFlag, MemtoReg, MemWrite, ALUSrc, RegDst, RegWrite, Jump, PCSrc, ALUControl, JR);

Datapath datapath1 (clk, reset, RegDst, RegWrite, ALUSrc, Jump, MemtoReg, PCSrc, ALUControl, ReadData, Instr, PC, ZeroFlag, datatwo, ALUResult, JR);

ram #(128, 32, 32) ram1 (clk, MemWrite, ALUResult, datatwo, ReadData);

endmodule 

