module pipo_tb;

reg clk, rst;
reg [3:0] parallel_in;
wire [3:0] parallel_out;

pipo uut(
    .clk(clk),
    .rst(rst),
    .parallel_in(parallel_in),
    .parallel_out(parallel_out)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    $dumpfile("pipo.vcd");
    $dumpvars(0, pipo_tb);

    $monitor("TIME=%0t PIN=%b POUT=%b",
              $time, parallel_in, parallel_out);

    rst = 1;
    parallel_in = 4'b0000;

    #12 rst = 0;

    @(negedge clk) parallel_in = 4'b1010;
    @(negedge clk) parallel_in = 4'b1100;
    @(negedge clk) parallel_in = 4'b1111;
    @(negedge clk) parallel_in = 4'b0101;

    #10;
    $finish;
end

endmodule