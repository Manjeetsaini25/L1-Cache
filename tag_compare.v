module tag_compare(
    tag_cache,
    tag_cpu,
    valid,
    hit
);
    input [3:0] tag_cache,
    input [3:0] tag_cpu,
    input valid,
    output hit


assign hit = valid & (tag_cache == tag_cpu);
endmodule
