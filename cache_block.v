module cache_block(
    clk, rst,
    data_in,
    tag_in,
    write_enable,
    data_out,
    tag_out,
    valid
);
input clk, rst;
input [31:0] data_in;
input [3:0] tag_in;
input write_enable;
output reg [31:0] data_out;
output reg [3:0] tag_out
output reg valid;


always @(posedge clk or posedge rst) begin
    if(rst) begin
        data_out <= 0;
        tag_out <= 0;
        valid <= 0;
    end else if(write_enable) begin
        data_out <= data_in;
        tag_out <= tag_in;
        valid <= 1;
    end
end

endmodule
