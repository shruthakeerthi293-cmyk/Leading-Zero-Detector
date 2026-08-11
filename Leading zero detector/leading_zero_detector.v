
---

# 2. `leading_zero_detector.v`

```verilog
module leading_zero_detector (
    input  [3:0] data,
    output reg [2:0] leading_zeros,
    output reg       all_zero
);

    always @(*) begin

        // Default values
        leading_zeros = 3'd0;
        all_zero = 1'b0;

        // Check from MSB to LSB
        if (data[3] == 1'b1) begin
            leading_zeros = 3'd0;
        end

        else if (data[2] == 1'b1) begin
            leading_zeros = 3'd1;
        end

        else if (data[1] == 1'b1) begin
            leading_zeros = 3'd2;
        end

        else if (data[0] == 1'b1) begin
            leading_zeros = 3'd3;
        end

        else begin
            // Input is 0000
            leading_zeros = 3'd4;
            all_zero = 1'b1;
        end

    end

endmodule