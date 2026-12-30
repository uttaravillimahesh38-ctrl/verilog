module d_ff_enable_tb;

reg clk,rst,en,d;
wire q;

d_ff_enable uut(
    .clk(clk),
    .rst(rst),
    .en(en),
    .d(d),
    .q(q)
);

initial begin
    clk=0;
    forever #5 clk=~clk;
end

initial begin 
    $monitor("Time=%0t EN=%b D=%b Q=%b",
              $time,en,d,q);

    rst=1; en=0; d=0;
    #10 rst=0;

    #10 en=1; d=1;
    #10 en=0; d=0;
    #10 en=1; d=0;
    #10 en=1; d=1;

    #20 $finish;
end

endmodule