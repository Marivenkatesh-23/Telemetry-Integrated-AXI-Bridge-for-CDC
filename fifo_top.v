//our Top module of Asynchronous FIFO
module fifo_top #(parameter DSIZE = 8, parameter ASIZE = 4) (
    input  wire             wclk,
    input  wire             winc,
    input  wire             wrst_n,
    input  wire [DSIZE-1:0] wdata,
    output wire             wfull,
    
    input  wire             rclk,
    input  wire             rinc,
    input  wire             rrst_n,
    output wire [DSIZE-1:0] rdata,
    output wire             rempty
);

    wire [ASIZE-1:0] waddr, raddr;
    wire [ASIZE:0]   wptr, rptr, wq2_rptr, rq2_wptr;

    // Dual-Port RAM instantiation
    fifomem #(DSIZE, ASIZE) fifomem_inst (
        .wclk(wclk),
        .wclken(winc & ~wfull),
        .waddr(waddr),
        .wdata(wdata),
        .rclk(rclk),
        .raddr(raddr),
        .rdata(rdata)
    );

    // Synchronize rd_ptr_2_wd clock domain
    sync_r2w #(ASIZE) sync_r2w_inst (
        .wclk(wclk),
        .wrst_n(wrst_n),
        .rptr(rptr),
        .wq2_rptr(wq2_rptr)
    );

    // Synchronize wr_ptr_2_rd clock domain
    sync_w2r #(ASIZE) sync_w2r_inst (
        .rclk(rclk),
        .rrst_n(rrst_n),
        .wptr(wptr),
        .rq2_wptr(rq2_wptr)
    );

    // Write domain logic (Pointer, Gray code, Full flag)
    wptr_full #(ASIZE) wptr_full_inst (
        .wclk(wclk),
        .wrst_n(wrst_n),
        .winc(winc),
        .wq2_rptr(wq2_rptr),
        .wfull(wfull),
        .waddr(waddr),
        .wptr(wptr)
    );

    // Read domain logic (Pointer, Gray code, Empty flag)
    rptr_empty #(ASIZE) rptr_empty_inst (
        .rclk(rclk),
        .rrst_n(rrst_n),
        .rinc(rinc),
        .rq2_wptr(rq2_wptr),
        .rempty(rempty),
        .raddr(raddr),
        .rptr(rptr)
    );

endmodule