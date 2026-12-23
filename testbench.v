
module testbench;

reg reset, enable, input_a, input_b;
wire output_y;

digital_controller dut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);

initial begin

    reset = 0;
    enable = 1;
    input_a = 1;
    input_b = 1;
    #10;
    $display("T08 Expected=1 Observed=%b", output_y);

    reset = 1;
    enable = 1;
    input_a = 1;
    input_b = 1;
    #10;
    $display("T16 Expected=0 Observed=%b", output_y);

    reset = 0;
    enable = 0;
    input_a = 1;
    input_b = 1;
    #10;
    $display("T04 Expected=0 Observed=%b", output_y);

    $finish;
end

endmodule
