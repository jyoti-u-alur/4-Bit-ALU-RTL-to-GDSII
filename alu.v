module ALU (
 input [3:0] A, // 4-bit input A
 input [3:0] B, // 4-bit input B
 input [2:0] op, // 3-bit operation select
 output reg [3:0] result, // 4-bit result
 output reg carry_out, // Carry out flag
 output reg zero // Zero flag
 );
 // ALU operations based on op
 always @(*) begin
 carry_out = 0; // Clear carry out initially
 case(op)
 3'b000: {carry_out, result} = A + B; // Addition
 3'b001: result = A - B; // Subtraction
 3'b010: result = A & B; // AND
 3'b011: result = A | B; // OR
 3'b100: result = A ^ B; // XOR
 3'b101: result = ~(A | B); // NOR
 3'b110: result = A << 1; // Left shift A by 1
 3'b111: result = A >> 1; // Right shift A by 1
 default: result = 4'b0000; // Default case
 endcase
 
 // Zero flag is set if result is zero
 zero = (result == 4'b0000);
 end
endmodule
