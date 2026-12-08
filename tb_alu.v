module tb_ALU;
 // Testbench signals
 reg [3:0] A, B; // 4-bit inputs for A and B
 reg [2:0] op; // 3-bit operation selector
 wire [3:0] result; // 4-bit output from ALU
 wire carry_out; // Carry output
 wire zero; // Zero flag
 // Instantiate the ALU module
 ALU uut (
 .A(A),
 .B(B),
 .op(op),
 .result(result),
 .carry_out(carry_out),
 .zero(zero)
 );
 // Stimulus block to apply test vectors
 initial begin
 // Initialize inputs
 A = 4'b0000; B = 4'b0000; op = 3'b000; // Addition: 0 + 0
 #10;
 
 A = 4'b0101; B = 4'b0011; op = 3'b000; // Addition: 5 + 3
 #10;
 
 A = 4'b0101; B = 4'b0011; op = 3'b001; // Subtraction: 5 - 3
 #10;
 
 A = 4'b1010; B = 4'b1100; op = 3'b010; // AND: 10 & 12
 #10;
 
 A = 4'b1010; B = 4'b1100; op = 3'b011; // OR: 10 | 12
 #10;
 
 A = 4'b1010; B = 4'b1100; op = 3'b100; // XOR: 10 ^ 12
 #10;
 
 A = 4'b0001; B = 4'b1111; op = 3'b110; // Left shift A: 1 << 1
 #10;
 
 A = 4'b1000; B = 4'b0000; op = 3'b111; // Right shift A: 8 >> 1
 #10;
 
 // Display the results at the end of the simulation
 $finish;
 end
 // Monitor the signals for debugging
 initial begin
 $monitor("A = %b, B = %b, op = %b, result = %b, carry_out = %b, zero = %b", A, B, op, result, 
carry_out, zero);
 end
endmodule
