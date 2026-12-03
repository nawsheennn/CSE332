// file: signext.v  
`timescale 1ns/1ns

module signext( input  [15:0] a, output [31:0] y);

    assign y = { {16{a[15]}} , a };
    
endmodule


SL2.V
// file: sl2.v
`timescale 1ns/1ns

module sll2(input [31:0] a,
            output [31:0] y);
            
assign y = a << 2;

endmodule
