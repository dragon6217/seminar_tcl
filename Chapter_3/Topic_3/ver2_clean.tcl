set report_config {
    path      "/proj/out"
    clock     "sys_clk"
    margin    0.5
    format    "html"
    check_drc true
}

proc set_timing_report {config} {
    set path [dict get $config path]
    set clk  [dict get $config clock]
    
    puts "Report Path: $path"
    puts "Target Clock: $clk"
}

set_timing_report $report_config