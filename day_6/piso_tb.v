module piso_tb;

reg clk, rst, load;
reg [3:0] parallel_in;
wire serial_out;

piso uut(
    .clk(clk),
    .rst(rst),
    .load(load),
    .parallel_in(parallel_in),
    .serial_out(serial_out)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    $dumpfile("piso.vcd");
    $dumpvars(0, piso_tb);

    $monitor("TIME=%0t LOAD=%b PIN=%b SOUT=%b",
              $time, load, parallel_in, serial_out);

    rst = 1;
    load = 0;
    parallel_in = 4'b0000;

    #12 rst = 0;

    @(negedge clk) begin
        load = 1;
        parallel_in = 4'b1011;
    end

    @(negedge clk) load = 0;

    repeat (5)
        @(negedge clk);

    #10;
    $finish;
end

endmodule