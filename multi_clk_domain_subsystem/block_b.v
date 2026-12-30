`timescale 1ns/1ps
module block_b (
    input rd_clk, rd_rst, rd_empty,
    input [7:0] rd_data,
    output reg rd_en
);
    wire _unused_ok = &{1'b0, rd_data};
    always @(posedge rd_clk or posedge rd_rst) begin
        if (rd_rst) rd_en <= 1'b0;
        else        rd_en <= !rd_empty;
    end
endmodule
