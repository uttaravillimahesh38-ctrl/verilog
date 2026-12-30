module shift_right_tb;

reg clk, rst, serial_in;
wire [3:0] q;

shift_right uut(
    .clk(clk),
    .rst(rst),
    .serial_in(serial_in),
    .q(q)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    $dumpfile("shift_right.vcd");
    $dumpvars(0, shift_right_tb);

    $monitor("TIME=%0t SERIAL_IN=%b Q=%b",
              $time, serial_in, q);

    rst = 1;
    serial_in = 0;

    #12 rst = 0;

    @(negedge clk) serial_in = 1;
    @(negedge clk) serial_in = 0;
    @(negedge clk) serial_in = 1;
    @(negedge clk) serial_in = 1;
    @(negedge clk) serial_in = 0;

    #10;
    $finish;
end

endmodule