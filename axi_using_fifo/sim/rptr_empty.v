
module rptr_empty #(parameter ASIZE = 4) (
    input   rclk,
    input   rrst_n,
    input  rinc,
    input   [ASIZE:0] rq2_wptr,
    output reg       rempty,
    output  [ASIZE-1:0] raddr,
    output reg  [ASIZE:0]   rptr
);
    reg  [ASIZE:0] rbin;
    wire [ASIZE:0] rgraynext, rbinnext;
    wire           rempty_val;

    always @(posedge rclk or negedge rrst_n) begin
        if (!rrst_n) begin
            rbin   <= 0;
            rptr   <= 0;
            rempty <= 1'b1;
        end else begin
            rbin   <= rbinnext;
            rptr   <= rgraynext;
            rempty <= rempty_val;
        end
    end

    
    assign raddr = rbin[ASIZE-1:0];
    assign rbinnext = rbin + (rinc & ~rempty);
    assign rgraynext = (rbinnext >> 1) ^ rbinnext;
    assign rempty_val = (rgraynext == rq2_wptr);

endmodule