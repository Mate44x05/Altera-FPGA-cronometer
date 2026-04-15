module timer #(parameter N=25000000)
	(input clk, rst_n,
	output reg sec);

reg [24:0] count_reg, count_next;
reg sec_next;

always@(posedge clk or negedge rst_n)
begin
	if (!rst_n) 
	begin
	    count_reg <= 0;
	    sec <= 0;
        end
 	else 
	begin
        	count_reg <= count_next;
		sec <= sec_next;
    	end
end

always@(count_reg, sec)
begin
	if(count_reg==N)
	begin
		sec_next = ~sec;
		count_next = 0;
	end
	else 
	begin
		count_next = count_reg+1;
		sec_next = sec;
	end
end

endmodule

