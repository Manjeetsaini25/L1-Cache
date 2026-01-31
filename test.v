module tb_l1_cache;
reg clk, rst;
reg [31:0] addr, data_in;
reg read, write;
wire [31:0] data_out;
wire hit;

l1_cache_top cache(clk, rst, addr, data_in, read, write, data_out, hit);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    rst = 1; read = 0; write = 0; addr = 0; data_in = 0; #10;
    rst = 0;

    // Read address 0 (miss)
    addr = 32'd0; read = 1; write = 0; #10;

    // Read address 4 (miss)
    addr = 32'd4; read = 1; write = 0; #10;

    // Write to address 0 (hit)
    addr = 32'd0; data_in = 32'd999; read = 0; write = 1; #10;

    // Read address 0 (hit)
    addr = 32'd0; read = 1; write = 0; #10;

    $finish;
end

initial begin
    $monitor("Time=%0t addr=%h data_in=%h data_out=%h hit=%b", $time, addr, data_in, data_out, hit);
end

endmodule
