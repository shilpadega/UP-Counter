`timescale 1ns/1ps

module up_counter_tb;

    parameter WIDTH = 4;

    reg clk;
    reg reset;
    wire [WIDTH-1:0] count;

    up_counter #(
        .WIDTH(WIDTH)
    ) uut (
        .clk(clk),
        .reset(reset),
        .count(count)
    );

    // Clock generation: 10 ns period
    always #5 clk = ~clk;

    initial begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, up_counter_tb);

        clk = 0;
        reset = 1;

        // Keep reset active for two clock cycles
        #12;
        reset = 0;

        // Allow counter to count
        #180;

        $finish;
    end

    // Display counter values
    always @(posedge clk) begin
        $display("Time = %0t ns | Reset = %b | Count = %b (%0d)",
                 $time, reset, count, count);
    end

endmodule