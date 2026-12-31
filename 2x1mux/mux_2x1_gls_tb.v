module mux_2x1_gls_tb;

    reg a;
    reg b;
    reg sel;
    wire out;

    // Instantiate the synthesized gate-level netlist
    mux_2x1 uut (
        .a(a),
        .b(b),
        .sel(sel),
        .out(out)
    );

    initial begin
        $dumpfile("mux_2x1_gls.vcd");
        $dumpvars(0, mux_2x1_gls_tb);

        // Test all 8 combinations of {sel, b, a}
        {sel, b, a} = 3'b000; #10;
        {sel, b, a} = 3'b001; #10;
        {sel, b, a} = 3'b010; #10;
        {sel, b, a} = 3'b011; #10;
        {sel, b, a} = 3'b100; #10;
        {sel, b, a} = 3'b101; #10;
        {sel, b, a} = 3'b110; #10;
        {sel, b, a} = 3'b111; #10;

        $finish;
    end

endmodule
