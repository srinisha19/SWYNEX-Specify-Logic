module digital_controller_tb;
reg clk, reset, enable, input_a, input_b;
wire output_y;

digital_controller dut (
    .clk(clk),
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);

initial clk = 0;
always #5 clk = ~clk;

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, digital_controller_tb);

    // T01: Normal input
    @(negedge clk);
    reset = 0;
    enable = 1;
    input_a = 1;
    input_b = 1;

    @(posedge clk);
    #1;
    $display("T01: Expected=1, Observed=%b", output_y);

    // T02: Missing input (X)
    @(negedge clk);
    input_a = 1'bx;
    input_b = 1;

    @(posedge clk);
    #1;
    $display("T02: Expected=x, Observed=%b", output_y);

    // T03: High-impedance input (Z)
    @(negedge clk);
    input_a = 1;
    input_b = 1'bz;

    @(posedge clk);
    #1;
    $display("T03: Expected=x, Observed=%b", output_y);

    $finish;
end

endmodule
