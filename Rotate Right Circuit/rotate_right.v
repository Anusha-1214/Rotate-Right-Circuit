`timescale 1ns/1ps

module rotate_right (
    input  [7:0] data_in,
    input  [2:0] rotate_amount,
    output [7:0] data_out
);

    // Rotate Right
    assign data_out = (data_in >> rotate_amount) |
                      (data_in << (8 - rotate_amount));

endmodule
