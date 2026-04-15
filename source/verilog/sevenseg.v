module sevenseg(
input [3:0] in,
output [6:0] out
);
reg [6:0] outreg;

always @(in) begin
case (in)
4'h0: outreg = 7'b1000000;
4'h1: outreg = 7'b1111001;
4'h2: outreg = 7'b0100100;
4'h3: outreg = 7'b0110000;
4'h4: outreg = 7'b0011001;
4'h5: outreg = 7'b0010010;
4'h6: outreg = 7'b0000010;
4'h7: outreg = 7'b1111000;
4'h8: outreg = 7'b0000000;
4'h9: outreg = 7'b0010000;
default: outreg = 7'b1111111; // toate segmentele stinse
endcase
end

assign out = outreg;

endmodule
