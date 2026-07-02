module CPU_2(
    input pc_clk,
    input alu_clk,
    input rst,
    input cpu_en,
    input Y_en,
    input we,
    input [3:0] write_addr,
    input [3:0] write_data,
    output [3:0] Y,
    output [7:0] Mul_Y,
    output Cout,
    output [3:0] pc_out,
    output [3:0] instruction_out
);
wire [3:0] pc;
wire [3:0] instruction;
wire [3:0] mem_addr;
wire [3:0] operand;
assign mem_addr = (we) ? write_addr : pc;
data_memory dm1(.clk(pc_clk),.we(1'b0),.addr(pc),.data_in(4'b0000),.data_out(operand));
program_counter pc1(.clk(pc_clk),.rst(rst),.E(cpu_en),.pc(pc));
instruction_memory_2 mem1(.clk(pc_clk),.E(cpu_en),.we(we),.addr(mem_addr),.data_in(write_data),.data_out(instruction));
ALU alu1(.clk(alu_clk),.rst(rst),.E(Y_en),.load(1'b1),.Control(instruction),.A(operand),.Y(Y),.Mul_Y(Mul_Y),.Cout(Cout));
assign pc_out = pc;
assign instruction_out = instruction;
endmodule

