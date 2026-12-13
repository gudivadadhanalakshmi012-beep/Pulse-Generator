`timescale 1ns / 1ps

module pulse_generator_tb;

    reg clk;
    reg reset;

    wire pulse1;
    wire pulse2;
    wire pulse3;

    integer i;
    integer errors;

    pulse_generator #(
        .PULSE_DURATION(3),
        .PULSE_PERIOD(8)
    ) dut1 (
        .clk(clk),
        .reset(reset),
        .pulse(pulse1)
    );

    pulse_generator #(
        .PULSE_DURATION(4),
        .PULSE_PERIOD(10)
    ) dut2 (
        .clk(clk),
        .reset(reset),
        .pulse(pulse2)
    );

    pulse_generator #(
        .PULSE_DURATION(2),
        .PULSE_PERIOD(5)
    ) dut3 (
        .clk(clk),
        .reset(reset),
        .pulse(pulse3)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        reset = 1;
        errors = 0;

        repeat (2) begin
            @(posedge clk);
            #1;

            if ({pulse1, pulse2, pulse3} !== 3'b000)
                errors = errors + 1;
        end

        @(negedge clk);
        reset = 0;

        for (i = 0; i < 80; i = i + 1) begin

            @(posedge clk);
            #1;

            if (pulse1 !== ((i % 8) < 3)) begin
                $display("DUT1 FAILED at cycle %0d", i);
                errors = errors + 1;
            end

            if (pulse2 !== ((i % 10) < 4)) begin
                $display("DUT2 FAILED at cycle %0d", i);
                errors = errors + 1;
            end

            if (pulse3 !== ((i % 5) < 2)) begin
                $display("DUT3 FAILED at cycle %0d", i);
                errors = errors + 1;
            end

        end

        if (errors == 0)
            $display("ALL THREE TEST CASES PASSED");
        else
            $display("TEST FAILED: %0d errors", errors);

        $finish;
    end
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, pulse_generator_tb);
end

endmodule
