`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.08.2025 14:53:41
// Design Name: 
// Module Name: restador4bits
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module restador4bits(
input logic [3:0] a,b,
output logic [3:0] resta,
output logic borrow
    );
 logic  b0,b1,b2;
 restador r0 (.a(a[0]), .b(b[0]), .BIN(1'b0), .resta(resta[0]),.Borrow(b0));
 restador r1 (.a(a[1]), .b(b[1]), .BIN(b0), .resta(resta[1]),.Borrow(b1));
 restador r2 (.a(a[2]), .b(b[2]), .BIN(b1), .resta(resta[2]),.Borrow(b2));

 restador r3 (.a(a[3]), .b(b[3]), .BIN(b2), .resta(resta[3]),.Borrow(borrow));

endmodule
