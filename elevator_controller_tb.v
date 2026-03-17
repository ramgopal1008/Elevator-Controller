`timescale 1ns / 1ps

module elevator_controller_tb;

	// Inputs
	reg rst;
	reg clk;
	reg [3:0] req_floor;
	reg emergency;

	// Outputs
	wire [3:0] p_floor;
	wire doors_opened;
	wire [1:0] direction;

	// Instantiate the Unit Under Test (UUT)
	elevator_controlller uut (
		.rst(rst), 
		.clk(clk), 
		.req_floor(req_floor), 
		.emergency(emergency), 
		.p_floor(p_floor), 
		.doors_opened(doors_opened), 
		.direction(direction)
	);
always #5 clk= ~clk;
	initial begin
		// Initialize Inputs
		rst = 0;
		clk = 0;
		req_floor = 0;
		emergency = 0;

		// Wait 100 ns for global reset to finish
		#10;
		rst=1;
		req_floor=10;
		 
		#20;
		rst=0;
		#30;
		emergency=1;
		#10;
		emergency=0;
		#50;
		req_floor=14;		
		#70;
		req_floor=10;
		#70;
		req_floor=13;
		#50;
		req_floor=3;
        
		// Add stimulus here

	end
	initial
		begin
			$monitor("time=%t, requested floor=%b, present state=%b, doors opened=%b", $time,req_floor,p_floor,doors_opened);
		end
      
endmodule

