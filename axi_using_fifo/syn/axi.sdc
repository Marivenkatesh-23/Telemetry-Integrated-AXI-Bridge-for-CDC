
create_clock -name clk_fast -period 20.000 [get_ports s_axi_aclk]


create_clock -name clk_slow -period 50.000 [get_ports m_axi_aclk]


set_clock_groups -asynchronous \
    -group [get_clocks clk_fast] \
    -group [get_clocks clk_slow]


set_property PULLDOWN true [get_ports -filter {DIRECTION == IN}]
