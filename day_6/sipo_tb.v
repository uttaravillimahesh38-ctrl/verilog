module sipo_tb;

reg clk, rst, serial_in;
wire [3:0] parallel_out;

sipo uut(
    .clk(clk),
    .rst(rst),
    .serial_in(serial_in),
    .parallel_out(parallel_out)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    $dumpfile("sipo.vcd");
    $dumpvars(0, sipo_tb);

    $monitor("TIME=%0t SERIAL_IN=%b PARALLEL_OUT=%b",
              $time, serial_in, parallel_out);

    rst = 1;
    serial_in = 0;

    #12 rst = 0;

    @(negedge clk) serial_in = 1;
    @(negedge clk) serial_in = 0;
    @(negedge clk) serial_in = 1;
    @(negedge clk) serial_in = 1;

    #10;
    $finish;
end

endmodule