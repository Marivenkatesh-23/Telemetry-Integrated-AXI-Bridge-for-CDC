
read_libs /home/install/FOUNDRY/digital/90nm/dig/lib/slow.lib


read_hdl {
    fifomem.v 
    sync_r2w.v 
    sync_w2r.v 
    rptr_empty.v 
    wptr_full.v 
    fifo_top.v 
    axi_pmu.v 
    axi4_cdc_bridge.v
}


elaborate axi4_cdc_bridge

read_sdc axi.sdc

set_db syn_generic_effort medium
syn_generic
set_db syn_map_effort medium
syn_map
set_db syn_opt_effort medium
syn_opt

write_hdl > axi4_cdc_bridge_netlist.v
write_sdc > axi4_cdc_bridge_out.sdc

report_timing > bridge_timing_report.rep
report_area   > bridge_area_report.rep
report_gate   > bridge_gate_report.rep

report_power  > bridge_power_report.rep 

gui_show
