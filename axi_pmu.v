module axi_pmu #(
    parameter COUNTER_WIDTH = 32
)(
    input clk,
    input resetn,
    input snoop_valid,
    input snoop_ready,
    input [7:0] pmu_rd_addr,
    output reg [COUNTER_WIDTH-1:0]   pmu_rd_data
);

    reg [COUNTER_WIDTH-1:0] stall_count;
    reg [COUNTER_WIDTH-1:0] throughput_count;

    always @(posedge clk or negedge resetn) begin
        if (!resetn) begin
            stall_count      <= 0;
            throughput_count <= 0;
        end else begin
            
    
            if (snoop_valid && !snoop_ready) begin
                stall_count <= stall_count + 1;
            end

            
            if (snoop_valid && snoop_ready) begin
                throughput_count <= throughput_count + 1;
            end
            
        end
    end

    
    always @(*) begin
        case (pmu_rd_addr)
            8'h00: pmu_rd_data = stall_count;
            8'h04: pmu_rd_data = throughput_count;
            default: pmu_rd_data = 0;
        endcase
    end

endmodule
