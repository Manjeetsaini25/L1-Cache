module cache_control_unit(
     hit,
     write,
     mem_read,
     mem_write,
     cache_update
);
input hit,write;
output reg mem_read,mem_write,cache_update;
always @(*) begin
    mem_read = 0;
    mem_write = 0;
    cache_update = 0;
    if(hit) begin
        // cache hit
        cache_update = write; // update cache if write
    end else begin
        // cache miss
        mem_read = 1;         // fetch from memory
        mem_write = write;    // write-back if needed
        cache_update = 1;     // update cache after memory fetch
    end
end

endmodule
