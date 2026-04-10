`timescale 1ns/1ps

module tb_digital_dice;
    reg clk;
    reg btn;
    wire [6:0] led;

    // Instantiate the design under test
    digital_dice uut (
        .clk(clk),
        .btn(btn),
        .led(led)
    );

    // Clock generation (10ns period)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Stimulus: button press simulation
    initial begin
        btn = 0;
        #20 btn = 1;  // Press button (roll dice)
        #10 btn = 0;  // Release
        #40 btn = 1;  // Press again
        #10 btn = 0;  // Release
        #40 btn = 1;  // Press again
        #10 btn = 0;  // Release
        #40 $finish;
    end

    // Monitor output in console
    initial begin
        $monitor("Time: %0t | btn=%b | led=%b", $time, btn, led);
    end

    // 🔹 Dump waveform for GTKWave
    initial begin
        $dumpfile("dice_wave.vcd");       // waveform file name
        $dumpvars(0, tb_digital_dice);    // dump all variables in testbench
        $display("VCD waveform file generated: dice_wave.vcd");
    end
endmodule