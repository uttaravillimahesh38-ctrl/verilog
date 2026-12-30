module register_enable_tb;

reg clk, rst, en;
reg [3:0] data_in;
wire [3:0] data_out;

register_enable uut(
    .clk(clk),
    .rst(rst),
    .en(en),
    .data_in(data_in),
    .data_out(data_out)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    $dumpfile("register_enable.vcd");
    $dumpvars(0, register_enable_tb);

    $monitor("TIME=%0t EN=%b IN=%b OUT=%b",
              $time, en, data_in, data_out);

    rst = 1;
    en = 0;
    data_in = 0;

    #12 rst = 0;

    @(negedge clk) begin
        en = 1;
        data_in = 4'b1010;
    end

    @(negedge clk) begin
        en = 0;
        data_in = 4'b1111;
    end

    @(negedge clk) begin
        en = 1;
        data_in = 4'b0101;
    end

    @(negedge clk) begin
        en = 0;
        data_in = 4'b0000;
    end

    #10;
    $finish;
end

endmodule