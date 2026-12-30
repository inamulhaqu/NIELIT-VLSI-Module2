`timescale 1ns/1ps
module tb_top_multi_clk;
    reg wr_clk, rd_clk, wr_rst, rd_rst;
    top_multi_clk uut (.wr_clk(wr_clk), .rd_clk(rd_clk), .wr_rst(wr_rst), .rd_rst(rd_rst));

    always #5 wr_clk = ~wr_clk;
    always #12.5 rd_clk = ~rd_clk;

    initial begin
        wr_clk = 1'b0; rd_clk = 1'b0;
        wr_rst = 1'b1; rd_rst = 1'b1;
        $dumpfile("multi_clk.vcd");
        $dumpvars(0, tb_top_multi_clk);
        #30 wr_rst = 1'b0; rd_rst = 1'b0;
        #500 $finish;
    end
endmodule
