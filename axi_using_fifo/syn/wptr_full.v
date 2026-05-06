//checks the full conditions
module wptr_full #(parameter ASIZE = 4) (
    input  wclk,
    input  wrst_n,
    input  winc,
    input   [ASIZE:0]   wq2_rptr,
    output reg   wfull,
    output [ASIZE-1:0] waddr,
    output reg  [ASIZE:0]   wptr
);
    reg  [ASIZE:0] wbin;
    wire [ASIZE:0] wgraynext, wbinnext;
    wire           wfull_val;

    always @(posedge wclk or negedge wrst_n) begin
        if (!wrst_n) begin
            wbin  <= 0;
            wptr  <= 0;
            wfull <= 1'b0;
        end else begin
            wbin  <= wbinnext;
            wptr  <= wgraynext;
            wfull <= wfull_val;
        end
    end

    assign waddr = wbin[ASIZE-1:0];
    assign wbinnext = wbin + (winc & ~wfull);
    assign wgraynext = (wbinnext >> 1) ^ wbinnext;
    assign wfull_val = (wgraynext == {~wq2_rptr[ASIZE:ASIZE-1], wq2_rptr[ASIZE-2:0]});

endmodule