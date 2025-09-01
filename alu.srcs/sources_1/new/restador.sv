`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.08.2025 14:27:57
// Design Name: 
// Module Name: restador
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


module restador(
input logic   a, b, BIN, 
output logic  resta, Borrow);
  assign resta = a ^ b ^ BIN;
  assign Borrow = (~a & b) | (~(a ^ b) & BIN );
endmodule
