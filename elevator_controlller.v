`timescale 1ns / 1ps

module elevator_controlller(rst,clk,req_floor,emergency,p_floor,doors_opened,direction);
input rst,clk,emergency;
input[3:0]req_floor;
output reg[3:0]p_floor;
output reg doors_opened;
output reg [1:0]direction;
reg [1:0]pstate,nstate;
localparam idle=2'b00,
up_direction=2'b01,
down_direction=2'b10;
initial
	p_floor<=0;
always@(posedge clk or posedge rst)
	begin
		if(rst)
			pstate<=idle;
		else 
			begin
				if(pstate==up_direction && p_floor<req_floor)
					begin
						p_floor=p_floor+1;
					end
				else if(pstate==down_direction && p_floor>req_floor)
					begin
						p_floor=p_floor-1;
					end
				else
					pstate<=nstate;
			end
	end
always@(pstate or p_floor or req_floor)
	begin
		case(pstate)
			idle:
			begin
				direction<=2'b00;
				if(emergency)
					doors_opened<=1;
				else if(p_floor<req_floor)
					nstate<=up_direction;
				else if(p_floor>req_floor)
					nstate<=down_direction;
				else 
					nstate<=idle;
			end
			up_direction:
			begin
				direction<=2'b01;
				if(emergency)
					doors_opened<=1;
				else if(p_floor==req_floor)
					begin
						doors_opened<=1;
						nstate<=idle;
					end
				else 
					nstate<=up_direction;
			end
			down_direction:
			begin
				direction<=2'b10;
				if(emergency)
					doors_opened<=1;
				else if(p_floor==req_floor)
					begin
						doors_opened<=1;
						nstate<=idle;
					end
				else
					nstate<=down_direction;
			end
			default:
				nstate<=idle;
		endcase
	doors_opened<= (emergency==1 |p_floor==req_floor)?1:0 ;
	end




endmodule
