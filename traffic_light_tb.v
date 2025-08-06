module traffic_tb();
	reg clk, rst, c;
	wire h_green, h_yellow, h_red, f_green, f_yellow, f_red;

traffic_light dut(clk, rst, c, h_green, h_yellow, h_red, f_green, f_yellow, f_red);

initial begin
	$dumpfile("wave_traffic_light.vcd");
	$dumpvars();
end

always #5 clk = ~clk;

initial begin
	clk=0; rst=0; c=0;
	#10 rst=1;
	#70 c=1;
	//#10 c=0;
	#520 c=0;
	#200 $finish;
end

always @(dut.state) #1 $display("rst=%b, c=%b | h_green=%b, h_yellow=%b, h_red=%b, f_green=%b, f_yellow=%b, f_red=%b", rst, c, h_green, h_yellow, h_red, f_green, f_yellow, f_red);

endmodule
