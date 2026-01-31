module l1_cache_top(
    clk, rst,
    cpu_addr,
    cpu_data_in,
    read, write,
    cpu_data_out,
    hit_flag
);
input clk, rst, read, write;
input [31:0] cpu_addr,cpu_data_in;
output reg [31:0] cpu_data_out;
output reg hit_flag;


    // Split address: 4-bit tag, 2-bit index, 2-bit word offset
    wire [3:0] tag = cpu_addr[31:28];
    wire [1:0] index = cpu_addr[3:2]; 
    wire [1:0] offset = cpu_addr[1:0];  

    // Cache memories (4 blocks)
    reg [31:0] cache_data [0:3];
    reg [3:0] cache_tag [0:3];
    reg valid [0:3];

    wire hit;
    assign hit = valid[index] & (cache_tag[index] == tag);

    // Control signals
    wire mem_read, mem_write, cache_update;
    cache_control_unit cu(hit, write, mem_read, mem_write, cache_update);

    // Simulate simple main memory (for miss)
    reg [31:0] main_memory [0:15]; // 16 words
    integer i;

    initial begin
        for(i=0;i<16;i=i+1) main_memory[i] = i*10; // example memory values
    end

    // Pipeline registers
    reg [31:0] IF_ID_addr, IF_ID_data;
    reg IF_ID_read, IF_ID_write;

    always @(posedge clk or posedge rst) begin
        if(rst) begin
            IF_ID_addr <= 0;
            IF_ID_data <= 0;
            IF_ID_read <= 0;
            IF_ID_write <= 0;
        end else begin
            IF_ID_addr <= cpu_addr;
            IF_ID_data <= cpu_data_in;
            IF_ID_read <= read;
            IF_ID_write <= write;
        end
    end

    // EX Stage: Hit/Miss check
    reg [31:0] EX_data_out;
    reg EX_hit_flag;
    always @(posedge clk or posedge rst) begin
        if(rst) begin
            EX_data_out <= 0;
            EX_hit_flag <= 0;
        end else begin
            EX_hit_flag <= hit;
            if(hit) begin
                EX_data_out <= cache_data[index]; // hit, read from cache
            end else begin
                EX_data_out <= main_memory[IF_ID_addr[3:0]]; // miss, read from memory
            end
        end
    end

    // MEM Stage: Write-back to cache if needed
    always @(posedge clk) begin
        if(cache_update) begin
            cache_data[index] <= EX_data_out;
            cache_tag[index] <= tag;
            valid[index] <= 1;
        end
    end

    // WB Stage: Write to CPU output
    always @(posedge clk) begin
        cpu_data_out <= EX_data_out;
        hit_flag <= EX_hit_flag;
    end

endmodule
