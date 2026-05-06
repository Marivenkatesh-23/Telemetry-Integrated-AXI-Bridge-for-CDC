# ####################################################################

#  Created by Genus(TM) Synthesis Solution 21.14-s082_1 on Wed Apr 15 17:50:17 IST 2026

# ####################################################################

set sdc_version 2.0

set_units -capacitance 1000fF
set_units -time 1000ps

# Set the current design
current_design axi4_cdc_bridge

create_clock -name "clk_fast" -period 20.0 -waveform {0.0 10.0} [get_ports s_axi_aclk]
create_clock -name "clk_slow" -period 50.0 -waveform {0.0 25.0} [get_ports m_axi_aclk]
set_clock_groups -name "clock_groups_clk_fast_to_clk_slow" -asynchronous -group [get_clocks clk_fast] -group [get_clocks clk_slow]
set_clock_gating_check -setup 0.0 
set_wire_load_mode "enclosed"
