`timescale 1ns / 1ps

module ALU_tb;

    // Parámetros
    parameter Width = 4;
    
    // Señales de estímulo
    logic [2:0] select;
    logic [3:0] A, B;
    
    // Señales de salida
    logic [Width-1:0] dataOut;
    logic Cout, Borrow, BorrowBA;
    
    // Instanciar la ALU
    alu #(.Width(Width)) uut (
        .select(select),
        .A(A),
        .B(B),
        .dataOut(dataOut),
        .Cout(Cout),
        .Borrow(Borrow),
        .BorrowBA(BorrowBA)
    );
    
    // Generar estímulos
    initial begin
        // Inicializar
        select = 3'b000;
        A = 4'b0000;
        B = 4'b0000;
        #10;
        
        // Test 1: Pass A
        $display("=== Test 1: Pass A ===");
        select = 3'b000;
        A = 4'b1100;  // 12
        B = 4'b0011;  // 3
        #10;
        $display("A=%b, B=%b, dataOut=%b", A, B, dataOut);
        
        // Test 2: Suma A + B
        $display("=== Test 2: Suma A + B ===");
        select = 3'b001;
        A = 4'b1001;  // 9
        B = 4'b0111;  // 7
        #10;
        $display("A=%b, B=%b, dataOut=%b, Cout=%b", A, B, dataOut, Cout);
        
        // Test 3: Resta A - B
        $display("=== Test 3: Resta A - B ===");
        select = 3'b010;
        A = 4'b1001;  // 9
        B = 4'b0111;  // 7
        #10;
        $display("A=%b, B=%b, dataOut=%b, Borrow=%b", A, B, dataOut, Borrow);
        
        // Test 4: AND lógico
        $display("=== Test 4: AND A & B ===");
        select = 3'b101;
        A = 4'b1100;
        B = 4'b1010;
        #10;
        $display("A=%b, B=%b, dataOut=%b", A, B, dataOut);
        
        // Test 5: Caso especial con acarreo
        $display("=== Test 5: Suma con acarreo ===");
        select = 3'b001;
        A = 4'b1111;  // 15
        B = 4'b0001;  // 1
        #10;
        $display("A=%b, B=%b, dataOut=%b, Cout=%b", A, B, dataOut, Cout);
        
        // Finalizar simulación
        #10;
        $display("=== Simulación completada ===");
        $finish;
    end
    
endmodule