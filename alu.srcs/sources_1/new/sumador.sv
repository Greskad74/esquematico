`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.08.2025 19:53:05
// Design Name: 
// Module Name: sumador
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


module sumador(
input logic  a,b,CIN,
output logic  suma,COUT
    );
    assign suma = a ^ b ^ CIN;
    assign COUT = (a & b)|(a & CIN) | (b & CIN) ;
endmodule
