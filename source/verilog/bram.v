module bram #(
	parameter ADDR_WIDTH = 10, 	
	parameter DATA_WIDTH = 12)
	(
	input clk, we,
	input [ADDR_WIDTH-1:0] addr_in,
	input [DATA_WIDTH-1:0] data_in,
	output reg [DATA_WIDTH-1:0] data_out);

reg [DATA_WIDTH-1:0] ram [2**ADDR_WIDTH-1:0];

always @(posedge  clk)
begin
	if(we)
	begin
		ram[addr_in] <= data_in;
	end
	data_out <= ram[addr_in];

end

endmodule
