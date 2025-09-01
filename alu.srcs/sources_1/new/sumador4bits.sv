`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.08.2025 14:03:55
// Design Name: 
// Module Name: sumador4bits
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


module sumador4bits(
input logic [3:0] a,b,
output logic [3:0] suma,
output logic Cout
);
logic c0,c1,c2;
sumador bit0 (.a(a[0]), .b(b[0]), .CIN(1'b0), .suma(suma[0]), .COUT(c0));
sumador bit1 (.a(a[1]), .b(b[1]), .CIN(c0), .suma(suma[1]), .COUT(c1));
sumador bit2 (.a(a[2]), .b(b[2]), .CIN(c1), .suma(suma[2]), .COUT(c2));
sumador bit3 (.a(a[3]), .b(b[3]), .CIN(c2), .suma(suma[3]), .COUT(Cout));

endmodule
