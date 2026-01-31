module pipeline_reg #(parameter WIDTH=32)(
    clk, rst,
    in,
    out
);
input clk, rst;
input [WIDTH-1:0] in;
output reg [WIDTH-1:0] out;

always @(posedge clk or posedge rst) begin
    if(rst)
        out <= 0;
    else
        out <= in;
end

endmodule
