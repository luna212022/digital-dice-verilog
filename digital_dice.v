module digital_dice(
    input clk,
    input btn,
    output reg [6:0] led    // 7-segment style dice display LEDs (a-g)
);
    reg [2:0] dice_value = 3'b001;  // holds dice number 1-6
    reg btn_prev = 0;

    // Dice roll on button press (rising edge detect)
    always @(posedge clk) begin
        btn_prev <= btn;
        if (btn && !btn_prev) begin
            if (dice_value == 3'b110)
                dice_value <= 3'b001;
            else
                dice_value <= dice_value + 1;
        end
    end

    // Combinational logic to map dice_value to 7-seg LED patterns
    always @(*) begin
        case(dice_value)
            3'b001: led = 7'b1000000; // 1 (center dot)
            3'b010: led = 7'b1111001; // 2
            3'b011: led = 7'b0100100; // 3
            3'b100: led = 7'b0001001; // 4
            3'b101: led = 7'b0010010; // 5
            3'b110: led = 7'b0000010; // 6
            default: led = 7'b1111111; // all LEDs off
        endcase
    end
endmodule