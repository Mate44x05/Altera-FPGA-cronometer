module bintodec(input [5:0]bin,
		output [7:0]bcd);

integer i;
reg [7:0] bcd_next;

always @(bin)
begin
	bcd_next = 8'b00000000;
	for(i=0; i<=5; i=i+1)
	begin
		bcd_next = {bcd_next[6:0], bin[5-i]};
		if((bcd_next[3:0]>4) & (i!=5))
		begin
			bcd_next[3:0] = bcd_next[3:0]+4'b11;
		end
	end
end

assign bcd = bcd_next;

endmodule
