module cronometru(input clk, rst_n,
		  input [2:0]command,
		  output dot,
		  output[13:0] out_m, out_s
		  );

assign dot = 0;

wire[7:0] btd_seconds, btd_minutes;
wire[5:0] minutes, seconds;
wire sec;
wire we;
wire [1:0]state;
wire [1023:0]addr;

timer alex1 (.clk(clk),.rst_n(rst_n),.sec(sec));

cronos alex2 (.command(command),.rst_n(rst_n),.clk(sec),.we(we),.state(state),.minutes(minutes),.seconds(seconds));

bintodec alex3 (.bin(seconds),.bcd(btd_seconds));
bintodec alex4 (.bin(minutes),.bcd(btd_minutes));

sevenseg alex5 (.in(btd_seconds[3:0]),.out(out_s[6:0]));
sevenseg alex6 (.in(btd_seconds[7:4]),.out(out_s[13:7]));
sevenseg alex7 (.in(btd_minutes[3:0]),.out(out_m[6:0]));
sevenseg alex8 (.in(btd_minutes[7:4]),.out(out_m[13:7]));

bram #(.DATA_WIDTH(3)) alex9 (.clk(sec),.we(we),.addr_in(addr),.data_in(state),.data_out(state));
bram alex10 (.clk(sec),.we(~we),.addr_in(addr),.data_in({minutes,seconds}),.data_out[11:6](minutes),.data_out[5:0](seconds));

always @(we)
begin
	addr = addr + 1;
end

endmodule
