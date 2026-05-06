//fifo memory module
module fifomem #(parameter DSIZE = 8, parameter ASIZE = 4) (
    input wclk,
    input wclken,
    input [ASIZE-1:0] waddr,
    input [DSIZE-1:0] wdata,
    input rclk,
    input [ASIZE-1:0] raddr,
    output[DSIZE-1:0] rdata
);

    // Memory array declaration: depth is 2^ASIZE
    localparam DEPTH = 1 << ASIZE;
    reg [DSIZE-1:0] mem [0:DEPTH-1];

    // Write operation
    always @(posedge wclk) begin
        if (wclken) begin
            mem[waddr] <= wdata;
        end
    end

   
    assign rdata = mem[raddr];

endmodule