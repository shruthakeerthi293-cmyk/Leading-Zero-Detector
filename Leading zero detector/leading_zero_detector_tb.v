`timescale 1ns/1ps

module leading_zero_detector_tb;

    reg [3:0] data;

    wire [2:0] leading_zeros;
    wire       all_zero;

    // Instantiate Leading Zero Detector
    leading_zero_detector uut (
        .data(data),
        .leading_zeros(leading_zeros),
        .all_zero(all_zero)
    );

    initial begin

        $display("---------------------------------------------");
        $display("       4-BIT LEADING ZERO DETECTOR");
        $display("---------------------------------------------");
        $display(" Data | Leading Zeros | All Zero");
        $display("---------------------------------------------");

        // Test 1
        data = 4'b0000;
        #10;
        $display(" %b   |       %d       |    %b",
                 data, leading_zeros, all_zero);

        // Test 2
        data = 4'b0001;
        #10;
        $display(" %b   |       %d       |    %b",
                 data, leading_zeros, all_zero);

        // Test 3
        data = 4'b0010;
        #10;
        $display(" %b   |       %d       |    %b",
                 data, leading_zeros, all_zero);

        // Test 4
        data = 4'b0011;
        #10;
        $display(" %b   |       %d       |    %b",
                 data, leading_zeros, all_zero);

        // Test 5
        data = 4'b0100;
        #10;
        $display(" %b   |       %d       |    %b",
                 data, leading_zeros, all_zero);

        // Test 6
        data = 4'b0101;
        #10;
        $display(" %b   |       %d       |    %b",
                 data, leading_zeros, all_zero);

        // Test 7
        data = 4'b0111;
        #10;
        $display(" %b   |       %d       |    %b",
                 data, leading_zeros, all_zero);

        // Test 8
        data = 4'b1000;
        #10;
        $display(" %b   |       %d       |    %b",
                 data, leading_zeros, all_zero);

        // Test 9
        data = 4'b1010;
        #10;
        $display(" %b   |       %d       |    %b",
                 data, leading_zeros, all_zero);

        // Test 10
        data = 4'b1111;
        #10;
        $display(" %b   |       %d       |    %b",
                 data, leading_zeros, all_zero);

        $display("---------------------------------------------");

        $finish;

    end

endmodule