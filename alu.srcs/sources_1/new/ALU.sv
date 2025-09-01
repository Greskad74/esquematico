`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 31.08.2025 13:06:36
// Design Name: 
// Module Name: alu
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


module ALU #(
  parameter Width = 4
) (
 
  input  logic [2:0]       select,
  input logic  [3:0] A,B,
  output logic [Width-1:0] dataOut,
  output logic flag_carry,flag_borrow,flag_zero,flag_negative
);
// salida del sumador
logic [3:0] suma, restaAB,restaBA;
logic Cout,Borrow,BorrowBA;
sumador4bits SA (.a(A), .b(B), .suma(suma), .Cout(Cout));
restador4bits AB (.a(A), .b(B), .resta(restaAB), .borrow(Borrow));
restador4bits BA (.a(B), .b(A), .resta(restaBA), .borrow(BorrowBA));
 
  always_comb begin
    unique case (select)
      3'b000: dataOut = A;
      3'b001: dataOut = suma;
      3'b010: dataOut = restaAB;
      3'b011: dataOut = restaBA;
      3'b100: dataOut = ( ~A);
      3'b101: dataOut = (A & B);
      3'b110: dataOut = (A | B );
      3'b111: dataOut = (A ^ B);
    endcase
  end
assign flag_carry = (Cout & (select == 3'b001)) ;    
assign flag_borrow = (Borrow &  (select == 3'b010) ) | ( BorrowBA & (select == 3'b011))  ; // 

// bandera zero: si el resultado es todo 0
assign flag_zero = (dataOut == 0);

// bandera negativa: si el bit más significativo es 1
assign flag_negative = (   ((select == 3'b010) | (select == 3'b011)) 
                       & dataOut[Width-1]);
                       

// bandera overflow (para suma/resta signed)
assign flag_overflow = ( (select == 3'b001) & (A[Width-1] == B[Width-1]) & (dataOut[Width-1] != A[Width-1]) ) |
                       ( (select == 3'b010) & (A[Width-1] != B[Width-1]) & (dataOut[Width-1] != A[Width-1]) );
endmodule