module siso_tb;

reg clk, rst, serial_in;
wire serial_out;

siso uut(
    .clk(clk),
    .rst(rst),
    .serial_in(serial_in),
    .serial_out(serial_out)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    $dumpfile("siso.vcd");
    $dumpvars(0, siso_tb);

    $monitor("TIME=%0t IN=%b OUT=%b",
              $time, serial_in, serial_out);

    rst = 1;
    serial_in = 0;

    #12 rst = 0;

    @(negedge clk) serial_in = 1;
    @(negedge clk) serial_in = 0;
    @(negedge clk) serial_in = 1;
    @(negedge clk) serial_in = 1;

    @(negedge clk) serial_in = 0;
    @(negedge clk) serial_in = 0;

    #10;
    $finish;
end

endmodule