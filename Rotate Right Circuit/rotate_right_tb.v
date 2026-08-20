`timescale 1ns/1ps

module rotate_right_tb;

    reg  [7:0] data_in;
    reg  [2:0] rotate_amount;

    wire [7:0] data_out;

    rotate_right uut (
        .data_in(data_in),
        .rotate_amount(rotate_amount),
        .data_out(data_out)
    );

    initial begin

        $display("================================================");
        $display("             8-BIT ROTATE RIGHT CIRCUIT");
        $display("================================================");
        $display(" Time    Input       Rotate    Output");
        $display("-----------------------------------------------");

        // Test 1
        data_in = 8'b00000001;
        rotate_amount = 3'd1;
        #10;

        $display("%4t    %b       %d        %b",
                 $time, data_in, rotate_amount, data_out);

        // Test 2
        data_in = 8'b10000001;
        rotate_amount = 3'd1;
        #10;

        $display("%4t    %b       %d        %b",
                 $time, data_in, rotate_amount, data_out);

        // Test 3
        data_in = 8'b10110001;
        rotate_amount = 3'd2;
        #10;

        $display("%4t    %b       %d        %b",
                 $time, data_in, rotate_amount, data_out);

        // Test 4
        data_in = 8'b11001100;
        rotate_amount = 3'd3;
        #10;

        $display("%4t    %b       %d        %b",
                 $time, data_in, rotate_amount, data_out);

        // Test 5
        data_in = 8'b11110000;
        rotate_amount = 3'd4;
        #10;

        $display("%4t    %b       %d        %b",
                 $time, data_in, rotate_amount, data_out);

        // Test 6
        data_in = 8'b01010101;
        rotate_amount = 3'd5;
        #10;

        $display("%4t    %b       %d        %b",
                 $time, data_in, rotate_amount, data_out);

        // Test 7 - Rotate by zero
        data_in = 8'b10101010;
        rotate_amount = 3'd0;
        #10;

        $display("%4t    %b       %d        %b",
                 $time, data_in, rotate_amount, data_out);

        $display("================================================");

        $finish;
    end

endmodule
