
module digital_controller (
    input clk,
    input reset,
    input enable,
    input input_a,
    input input_b,
    output reg output_y
);

always @(posedge clk)
begin
    if (reset)
        output_y <= 1'b0;

    else if (enable)
        output_y <= input_a & input_b;

    else
        output_y <= 1'b0;
end

endmodule
