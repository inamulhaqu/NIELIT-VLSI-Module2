`timescale 1ns / 1ps

module shift_reg_tb;

    reg clk;
    reg rst;
    reg [7:0] data_in;
    wire [7:0] q;

    shift_reg uut (
        .clk(clk),
        .rst(rst),
        .data_in(data_in),
        .q(q)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("gls_dump.vcd");
        $dumpvars(0, shift_reg_tb);

        rst = 1;
        data_in = 8'b00000000;
        #12;
        
        rst = 0;
        data_in[7] = 1; #10;
        data_in[7] = 0; #10;
        data_in[7] = 1; #10;
        data_in[7] = 1; #10;
        data_in[7] = 0; #10;
        data_in[7] = 0; #10;
        data_in[7] = 1; #10;
        data_in[7] = 0; #10;

        #20;
        $finish;
    end

endmodule
