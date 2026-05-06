module axi4_cdc_bridge #(
    parameter ADDR_WIDTH = 32,
    parameter DATA_WIDTH = 32,
    parameter FIFO_DEPTH = 4 
)(
    input  wire                  s_axi_aclk,
    input  wire                  s_axi_aresetn,
    input  wire                  m_axi_aclk,
    input  wire                  m_axi_aresetn,

    
    input  wire [ADDR_WIDTH-1:0] s_axi_awaddr,
    input  wire                  s_axi_awvalid,
    output wire                  s_axi_awready,
    output wire [ADDR_WIDTH-1:0] m_axi_awaddr,
    output wire                  m_axi_awvalid,
    input  wire                  m_axi_awready,

   
    input  wire [DATA_WIDTH-1:0] s_axi_wdata,
    input  wire                  s_axi_wvalid,
    output wire                  s_axi_wready,
    output wire [DATA_WIDTH-1:0] m_axi_wdata,
    output wire                  m_axi_wvalid,
    input  wire                  m_axi_wready,

   
    output wire [1:0]            s_axi_bresp,
    output wire                  s_axi_bvalid,
    input  wire                  s_axi_bready,
    input  wire [1:0]            m_axi_bresp,
    input  wire                  m_axi_bvalid,
    output wire                  m_axi_bready,

 
    input  wire [ADDR_WIDTH-1:0] s_axi_araddr,
    input  wire                  s_axi_arvalid,
    output wire                  s_axi_arready,
    output wire [ADDR_WIDTH-1:0] m_axi_araddr,
    output wire                  m_axi_arvalid,
    input  wire                  m_axi_arready,

    
    output wire [DATA_WIDTH-1:0] s_axi_rdata,
    output wire [1:0]            s_axi_rresp,
    output wire                  s_axi_rvalid,
    input  wire                  s_axi_rready,
    input  wire [DATA_WIDTH-1:0] m_axi_rdata,
    input  wire [1:0]            m_axi_rresp,
    input  wire                  m_axi_rvalid,
    output wire                  m_axi_rready
);


    wire aw_full, aw_empty;
    
    fifo_top #(
        .DSIZE(ADDR_WIDTH), .ASIZE(FIFO_DEPTH)
    ) aw_fifo (
        .wclk(s_axi_aclk),
        .wrst_n(s_axi_aresetn),
        .winc(s_axi_awvalid & s_axi_awready),
        .wdata(s_axi_awaddr),
        .wfull(aw_full),

        .rclk(m_axi_aclk),
        .rrst_n(m_axi_aresetn),
        .rinc(m_axi_awvalid & m_axi_awready),
        .rdata(m_axi_awaddr),
        .rempty(aw_empty)
    );

    assign s_axi_awready = ~aw_full;
    assign m_axi_awvalid = ~aw_empty;


    wire w_full, w_empty;
    
    fifo_top #(
        .DSIZE(DATA_WIDTH), .ASIZE(FIFO_DEPTH)
    ) w_fifo (
        .wclk(s_axi_aclk),
        .wrst_n(s_axi_aresetn),
        .winc(s_axi_wvalid & s_axi_wready),
        .wdata(s_axi_wdata),
        .wfull(w_full),

        .rclk(m_axi_aclk),
        .rrst_n(m_axi_aresetn),
        .rinc(m_axi_wvalid & m_axi_wready),
        .rdata(m_axi_wdata),
        .rempty(w_empty)
    );

    assign s_axi_wready = ~w_full;
    assign m_axi_wvalid = ~w_empty;

endmodule
