module register_4bit_tb;

reg clk, rst;
reg [3:0] data_in;
wire [3:0] data_out;

register_4bit uut(
    .clk(clk),
    .rst(rst),
    .data_in(data_in),
    .data_out(data_out)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    $dumpfile("register_4bit.vcd");
    $dumpvars(0, register_4bit_tb);

    $monitor("TIME=%0t RESET=%b IN=%b OUT=%b",
              $time, rst, data_in, data_out);

    rst = 1;
    data_in = 4'b0000;

    #12 rst = 0;

    @(negedge clk) data_in = 4'b1010;
    @(negedge clk) data_in = 4'b1100;
    @(negedge clk) data_in = 4'b1111;
    @(negedge clk) data_in = 4'b0101;

    #10;
    $finish;
end

endmodule