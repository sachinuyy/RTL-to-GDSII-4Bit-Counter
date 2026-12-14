`timescale 1ns/1ps

module counter_4bit_tb;

reg clk;
reg rst;
reg en;

wire [3:0] count;

counter_4bit uut (
    .clk(clk),
    .rst(rst),
    .en(en),
    .count(count)
);

// Clock generation: 10 ns period
always #5 clk = ~clk;

initial begin

    $dumpfile("simulation/counter_4bit.vcd");
    $dumpvars(0, counter_4bit_tb);

    clk = 0;
    rst = 1;
    en = 0;

    // Apply synchronous reset
    #10;
    rst = 0;
    en = 1;

    // Count from 0 to 15
    repeat (17) begin
        @(posedge clk);
        #1;
        $display("Time=%0t ns | Reset=%b | Enable=%b | Count=%d (%b)",
                 $time, rst, en, count, count);
    end

    // Disable counter and verify hold
    en = 0;
    repeat (3) begin
        @(posedge clk);
        #1;
        $display("Time=%0t ns | Enable=%b | Count=%d",
                 $time, en, count);
    end

    // Test reset priority over enable
    rst = 1;
    en = 1;

    @(posedge clk);
    #1;

    $display("Reset priority test | Count=%d", count);

    rst = 0;
    en = 0;

    #10;
    $display("Simulation completed.");

    $finish;

end

endmodule
