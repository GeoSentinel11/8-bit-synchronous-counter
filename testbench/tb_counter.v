`timescale 1ns/1ps

module tb_counter;

reg clk;
reg reset;
wire [7:0] count;

integer expected;
integer pass_count;
integer fail_count;

// DUT: Design Under Test
counter uut(
    .clk(clk),
    .reset(reset),
    .count(count)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Simulation control and waveform generation
initial begin
    $dumpfile("counter.vcd");
    $dumpvars(0, tb_counter);

    reset = 1;
    #20;
    reset = 0;

    #2700;
    $finish;
end

// Display signal changes
initial begin
    $monitor("Time=%0t Reset=%b Count=%d",
             $time, reset, count);
end

// Self-checking verification
initial begin

    expected = 0;
    pass_count = 0;
    fail_count = 0;

    // TEST 1: Initial reset
    @(posedge clk);
    #1;

    if (count !== 8'd0) begin
        $display("FAIL: Initial reset");
        fail_count = fail_count + 1;
    end
    else begin
        $display("PASS: Initial reset");
        pass_count = pass_count + 1;
    end

    // TEST 2: Normal counting and overflow
    wait(reset == 0);

    repeat(260) begin
        @(posedge clk);
        #1;

        expected = expected + 1;

        if (count !== expected[7:0]) begin
            $display("FAIL: Expected=%d Actual=%d",
                     expected, count);
            fail_count = fail_count + 1;
        end
        else begin
            $display("PASS: Expected=%d Actual=%d",
                     expected, count);
            pass_count = pass_count + 1;
        end
    end

    // TEST 3: Reset during operation
    @(negedge clk);
    reset = 1;

    @(posedge clk);
    #1;

    if (count !== 8'd0) begin
        $display("FAIL: Reset did not clear counter");
        fail_count = fail_count + 1;
    end
    else begin
        $display("PASS: Reset cleared counter");
        pass_count = pass_count + 1;
    end

    // TEST 4: Counting resumes after reset
    @(negedge clk);
    reset = 0;

    @(posedge clk);
    #1;

    if (count !== 8'd1) begin
        $display("FAIL: Counter did not resume");
        fail_count = fail_count + 1;
    end
    else begin
        $display("PASS: Counter resumed");
        pass_count = pass_count + 1;
    end

    // FINAL TEST SUMMARY
    $display("--------------------------------");
    $display("       TEST SUMMARY");
    $display("--------------------------------");
    $display("Total PASS = %d", pass_count);
    $display("Total FAIL = %d", fail_count);
    $display("--------------------------------");

    if (fail_count == 0)
        $display("ALL TESTS PASSED!");
    else
        $display("VERIFICATION FAILED!");

end

endmodule
