/*
state   Highway   Farmroad
 s0      green     red		set = 0
 s1      green     red		set = 1
 s2      yellow    red
 s3      red       green	set = 0
 s4      red       green	set = 1
 s5      red       yellow
*/

module traffic_light(
	input clk,
	input rst,
	input c,
	output h_green, h_yellow, h_red, f_green, f_yellow, f_red );

	reg [2:0] state, next_state;
	reg SET, TL,TS;

	localparam long=10, short=3;
	integer counter, max_time=15;

	localparam s0=0, s1=1, s2=2, s3=3, s4=4, s5=5;

	always @(posedge clk) begin
		if(~rst) begin
			state <= s0;
			counter <= 1;
			SET <= 0;
			TL <= 0;
			TS <= 0;
		end else begin
			state <= next_state;
			counter <= (SET || state==s3) ? counter+1 : 1;
		end
	end

	always @(*) begin
		case(state)
			s0: next_state = c ? s1 : s0;
			s1: next_state = TL ? s2 : s1;
			s2: next_state = TS ? s3 : s2;
			s3: next_state = TL ? s5 : c ? s3 : s4;
			s4: next_state = TL ? s5 : s4;
			s5: next_state = TS ? s0 : s5;

		endcase
	end

	always @(*) begin
		case(state)
			s0: begin
				counter=0;
				TS=0;
			       	SET = 0;	       
			end

			s1: begin
				SET = 1;
				TL = (counter>=long) ? 1 : 0;
			end

			s2: begin
				if(counter>=long) counter=1;
				TL=0;
				TS = (counter >= short) ? 1 : 0;
			end

			s3: begin
				if(SET)counter=1;
				if (counter >= max_time)
					TL = 1;
				TS=0;
			       	SET = 0;
			end

			s4: begin
				SET = 1;
				TL = (counter >= long) ? 1 : 0;
			end

			s5: begin
				if(counter == max_time+1) SET = 1;
				if(counter>=long) counter=1;
				TL=0;
				TL=0;
				TS = (counter >= short) ? 1 : 0;
			end

		endcase
	end

	assign h_green = (state==s0) || (state==s1);
	assign h_yellow = (state==s2);
	assign h_red = (state==s3) || (state==s4) || (state==s5);
	assign f_green = (state==s3) || (state==s4);
	assign f_yellow = (state==s5);
	assign f_red = (state==s0) || (state==s1) || (state==s2);
endmodule

/*
state   Highway   Farmroad
 s0      green     red		set = 0
 s1      green     red		set = 1
 s2      yellow    red
 s3      red       green	set = 0
 s4      red       green	set = 1
 s5      red       yellow
*/
