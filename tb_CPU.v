`timescale 1ns/1ps

module CPU_2_tb;

    // Inputs
    reg pc_clk;
    reg alu_clk;
    reg rst;
    reg cpu_en;
    reg Y_en;
    reg we;
    reg [3:0] write_addr;
    reg [3:0] write_data;

    // Outputs
    wire [3:0] Y;
    wire [7:0] Mul_Y;
    wire Cout;
    wire [3:0] pc_out;
    wire [3:0] instruction_out;

    // Instantiate DUT
    CPU_2 uut (
        .pc_clk(pc_clk),
        .alu_clk(alu_clk),
        .rst(rst),
        .cpu_en(cpu_en),
        .Y_en(Y_en),
        .we(we),
        .write_addr(write_addr),
        .write_data(write_data),
        .Y(Y),
        .Mul_Y(Mul_Y),
        .Cout(Cout),
        .pc_out(pc_out),
        .instruction_out(instruction_out)
    );

    // PC Clock (20 ns period)
    initial begin
        pc_clk = 0;
        forever #10 pc_clk = ~pc_clk;
    end

    // ALU Clock (10 ns period)
    initial begin
        alu_clk = 0;
        forever #5 alu_clk = ~alu_clk;
    end

    // Stimulus
    initial begin

        // Initialize
        rst = 1;
        cpu_en = 0;
        Y_en = 0;
        we = 0;
        write_addr = 4'd0;
        write_data = 4'd0;

        #20;
        rst = 0;

        // -----------------------------
        // Load Instructions
        // -----------------------------
        we = 1;

        write_addr = 4'd0; write_data = 4'b0000; #20;
        write_addr = 4'd1; write_data = 4'b0001; #20;
        write_addr = 4'd2; write_data = 4'b0010; #20;
        write_addr = 4'd3; write_data = 4'b0011; #20;
        write_addr = 4'd4; write_data = 4'b0100; #20;
        write_addr = 4'd5; write_data = 4'b0101; #20;
        write_addr = 4'd6; write_data = 4'b0110; #20;
        write_addr = 4'd7; write_data = 4'b0111; #20;

        we = 0;

        // -----------------------------
        // Run CPU
        // -----------------------------
        cpu_en = 1;
        Y_en = 1;

        #300;

        $finish;
    end

    // Monitor Signals
    initial begin
        $monitor("Time=%0t | PC=%d | Instr=%b | Y=%d | Mul_Y=%d | Cout=%b",
                 $time, pc_out, instruction_out, Y, Mul_Y, Cout);
    end

endmodule