`timescale 1ns/1ps
module traffic_light_tb;

    reg clk, reset, emergency;
    wire NS_R, NS_Y, NS_G, EW_R, EW_Y, EW_G;

    traffic_light uut(
        .clk(clk),
        .reset(reset),
        .emergency(emergency),
        .NS_R(NS_R), .NS_Y(NS_Y), .NS_G(NS_G),
        .EW_R(EW_R), .EW_Y(EW_Y), .EW_G(EW_G)
    );

    // Clock generation: 10ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Test sequence
    initial begin
        reset = 1; emergency = 0;
        #20 reset = 0;       // Release reset
        #100 emergency = 1;  // Emergency occurs
        #50 emergency = 0;   // Emergency clears
        #300 $finish;        // Stop simulation
    end

    // Dump for GTKWave (optimized)
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(1, traffic_light_tb); // Only top-level
        $dumpvars(1, uut);             // DUT signals
    end
endmodule
