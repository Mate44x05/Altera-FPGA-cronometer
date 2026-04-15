module cronos (input rst_n, clk,
	input [2:0]command,
	output reg we,
	output reg[1:0] state,
	output reg[5:0] minutes, seconds);

reg[5:0] next_minutes, next_seconds;
reg[1:0] state_next;
reg next_we;

always@(posedge clk or negedge rst_n)
begin
	if(!rst_n)
	begin
		seconds <= 0;
		minutes <= 0;
		state <= 0;
		we <= 0;
	end
	else
	begin
		seconds <= next_seconds;
		minutes <= next_minutes;
		state <= state_next;
		we <= next_we;
	end
end

always @(seconds, state, command)
begin
	state_next = state;
	case(state)
	2'b00:
	begin
		next_we = 0;
		next_seconds = 0;
		next_minutes = 0;
		state_next = 2'b11;
	end
	2'b01:
	begin
		next_we = 1;
		next_seconds = seconds;
		next_minutes = minutes;
		if(command == 3'b001)
		begin
			state_next = 2'b00;
		end
	end
	2'b10:
	begin
		next_we = 1;
		next_seconds = seconds;
		next_minutes = minutes;
		if(command == 3'b001)
		begin
			state_next = 2'b11;
		end
	end
	2'b11:
	begin
		next_we = 0;
		next_seconds = seconds + 1;
		next_minutes = minutes;
		if(next_seconds == 60)
		begin
			next_minutes = minutes + 1;
			next_seconds = 0; 
		end
		if(command == 3'b010)
		begin
			state_next = 2'b10;
		end
		if(command == 3'b100)
		begin
			state_next = 2'b01;
		end
	end
	endcase
end

endmodule
