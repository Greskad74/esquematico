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


module ALU (
  input  logic [2:0]       select,
  input  logic [3:0] A,B,
  output logic  [3:0] dataOut,
  output logic flag_carry,flag_borrow,flag_zero, flag_negative,flag_overflow
);

 
  logic [4:0] tmp_sum;   // 5 bits para detectar carry en suma
  logic [4:0] tmp_sub;   // 5 bits para detectar borrow en resta
  logic [4:0] tmp_sub_inv; // Para B - A
 always_comb begin
  unique case (select) 
  3'b000: dataOut = A;
  3'b001:begin 
                tmp_sum = A + B;
                dataOut = tmp_sum[3:0];
                flag_carry = tmp_sum[4]; // Carry para suma sin signo
                // Overflow para suma con signo:
                // Si A y B tienen el mismo signo y el resultado tiene signo contrario
                flag_overflow = (~A[3] & ~B[3] & dataOut[3]) | (A[3] & B[3] & ~dataOut[3]);
                end
 3'b010: begin 
                tmp_sub = A - B;
                dataOut = tmp_sub[3:0];
                flag_borrow = tmp_sub[4]; // Borrow para resta sin signo
                // Overflow para resta con signo (A - B):
                // Si A y B tienen signos diferentes y el resultado tiene el signo de B
                flag_overflow = (~A[3] & B[3] & dataOut[3]) | (A[3] & ~B[3] & ~dataOut[3]);
              end
      3'b011: begin 
                tmp_sub_inv = B - A;
                dataOut = tmp_sub_inv[3:0];
                flag_borrow = tmp_sub_inv[4]; // Borrow para resta sin signo (B - A)
                // Overflow para resta con signo (B - A):
                flag_overflow = (~B[3] & A[3] & dataOut[3]) | (B[3] & ~A[3] & ~dataOut[3]);
              end
  3'b100: dataOut = ( ~A);
  3'b101: dataOut = (A & B);
  3'b110: dataOut = (A | B );
  3'b111: dataOut = (A ^ B); 
  endcase

    // Zero flag: activo si la salida es 0 (vale para todas las operaciones)
    flag_zero     = (dataOut == '0);

    // Negative flag: depende del bit más significativo (signo en complemento a 2)
    flag_negative = ((select == 3'b010 | select == 3'b011 ) & dataOut [3] )   ;
  
  end

endmodule