`timescale 1ns / 1ps

module tb_axi4_cdc_bridge();

    reg s_axi_aclk;
    reg s_axi_aresetn;
    reg m_axi_aclk;
    reg m_axi_aresetn;


    reg  [31:0] s_axi_awaddr;
    reg         s_axi_awvalid;
    reg  [31:0] s_axi_wdata;
    reg         s_axi_wvalid;
    reg         s_axi_bready;
    reg  [31:0] s_axi_araddr;
    reg         s_axi_arvalid;
    reg         s_axi_rready;

    reg         m_axi_awready;
    reg         m_axi_wready;
    reg  [1:0]  m_axi_bresp;
    reg         m_axi_bvalid;
    reg         m_axi_arready;
    reg  [31:0] m_axi_rdata;
    reg  [1:0]  m_axi_rresp;
    reg         m_axi_rvalid;

   
    wire        s_axi_wready;
    wire [31:0] m_axi_wdata;
    wire        m_axi_wvalid;

    wire        s_axi_awready;
    wire [31:0] m_axi_awaddr;
    wire        m_axi_awvalid;
    wire [1:0]  s_axi_bresp;
    wire        s_axi_bvalid;
    wire        s_axi_arready;
    wire [31:0] m_axi_araddr;
    wire        m_axi_arvalid;
    wire [31:0] s_axi_rdata;
    wire [1:0]  s_axi_rresp;
    wire        s_axi_rvalid;

    
    reg  [7:0]  pmu_addr;
    wire [31:0] pmu_data;

    axi4_cdc_bridge #(
        .ADDR_WIDTH(32), .DATA_WIDTH(32), .FIFO_DEPTH(4)
    ) DUT (
        .s_axi_aclk(s_axi_aclk), .s_axi_aresetn(s_axi_aresetn),
        .m_axi_aclk(m_axi_aclk), .m_axi_aresetn(m_axi_aresetn),
        
        .s_axi_awaddr(s_axi_awaddr), .s_axi_awvalid(s_axi_awvalid), .s_axi_awready(s_axi_awready),
        .m_axi_awaddr(m_axi_awaddr), .m_axi_awvalid(m_axi_awvalid), .m_axi_awready(m_axi_awready),
        
        .s_axi_wdata(s_axi_wdata), .s_axi_wvalid(s_axi_wvalid), .s_axi_wready(s_axi_wready),
        .m_axi_wdata(m_axi_wdata), .m_axi_wvalid(m_axi_wvalid), .m_axi_wready(m_axi_wready),
        
        .s_axi_bresp(s_axi_bresp), .s_axi_bvalid(s_axi_bvalid), .s_axi_bready(s_axi_bready),
        .m_axi_bresp(m_axi_bresp), .m_axi_bvalid(m_axi_bvalid), .m_axi_bready(m_axi_bready),
        
        .s_axi_araddr(s_axi_araddr), .s_axi_arvalid(s_axi_arvalid), .s_axi_arready(s_axi_arready),
        .m_axi_araddr(m_axi_araddr), .m_axi_arvalid(m_axi_arvalid), .m_axi_arready(m_axi_arready),
        
        .s_axi_rdata(s_axi_rdata), .s_axi_rresp(s_axi_rresp), .s_axi_rvalid(s_axi_rvalid), .s_axi_rready(s_axi_rready),
        .m_axi_rdata(m_axi_rdata), .m_axi_rresp(m_axi_rresp), .m_axi_rvalid(m_axi_rvalid), .m_axi_rready(m_axi_rready)
    );

    axi_pmu #(
        .COUNTER_WIDTH(32)
    ) W_CHANNEL_PMU (
        .clk(s_axi_aclk),
        .resetn(s_axi_aresetn),
        .snoop_valid(s_axi_wvalid),
        .snoop_ready(s_axi_wready),
        .pmu_rd_addr(pmu_addr),
        .pmu_rd_data(pmu_data)
    );

    always #10 s_axi_aclk = ~s_axi_aclk; 
    always #25 m_axi_aclk = ~m_axi_aclk; 

   initial begin
        
        s_axi_aclk = 0; m_axi_aclk = 0;
        s_axi_aresetn = 0; m_axi_aresetn = 0;
        s_axi_wvalid = 0; s_axi_wdata = 0;
        m_axi_wready = 0;
        pmu_addr = 0;
        
        s_axi_awaddr = 0; s_axi_awvalid = 0;
        s_axi_araddr = 0; s_axi_arvalid = 0;
        s_axi_bready = 0; s_axi_rready = 0;
        m_axi_awready = 0; m_axi_arready = 0;
        m_axi_rdata = 0; m_axi_rresp = 0; m_axi_rvalid = 0;
        m_axi_bresp = 0; m_axi_bvalid = 0;

        
        force s_axi_bresp   = 0;
        force s_axi_bvalid  = 0;
        force s_axi_arready = 0;
        force m_axi_araddr  = 0;
        force m_axi_arvalid = 0;
        force s_axi_rdata   = 0;
        force s_axi_rresp   = 0;
        force s_axi_rvalid  = 0;
        
       
        #100;
        s_axi_aresetn = 1; m_axi_aresetn = 1;
        #100;

      
        @(posedge s_axi_aclk);
        s_axi_awaddr  = 32'hC000_0000;
        s_axi_awvalid = 1;
        s_axi_wdata   = 32'hAAAA_1111;
        s_axi_wvalid  = 1;
        
        m_axi_awready = 1;
        m_axi_wready  = 1;
        
        repeat(5) @(posedge s_axi_aclk);
        s_axi_awvalid = 0;
        s_axi_wvalid = 0;
        #200;

    
        m_axi_wready = 0;
        m_axi_awready = 0;
        
        s_axi_awaddr  = 32'hC000_0000; 
        s_axi_awvalid = 1;
        s_axi_wvalid  = 1;
        
        repeat(25) begin
            @(posedge s_axi_aclk);
            
            s_axi_awaddr = s_axi_awaddr + 4; 
            s_axi_wdata  = s_axi_wdata + 1;  
        end
        
        s_axi_awvalid = 0;
        s_axi_wvalid  = 0;
        #100;
        
       
        pmu_addr = 8'h00;
        #20;
        $display("----------------------------------");
        $display("Stall Count: %0d cycles", pmu_data);
        
        pmu_addr = 8'h04;
        #20;
        $display("Throughput: %0d packets", pmu_data);
        $display("----------------------------------");

        #500;
        $stop;
    end

endmodule
