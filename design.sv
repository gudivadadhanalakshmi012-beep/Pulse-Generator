module pulse_generator #(
    parameter PULSE_DURATION = 3,
    parameter PULSE_PERIOD = 8
)(
    input clk,
    input reset,
    output reg pulse
);

    localparam WIDTH = (PULSE_PERIOD > 1) ?
                       $clog2(PULSE_PERIOD) : 1;

    reg [WIDTH-1:0] count;

    always @(posedge clk) begin
        if (reset) begin
            count <= 0;
            pulse <= 0;
        end
        else begin
            if (count == PULSE_PERIOD - 1)
                count <= 0;
            else
                count <= count + 1'b1;

            if (count < PULSE_DURATION)
                pulse <= 1'b1;
            else
                pulse <= 1'b0;
        end
    end

endmodule
