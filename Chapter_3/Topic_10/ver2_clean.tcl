proc write_log {type data} {
    set f [open "output_report.log" a]
    puts $f "\[$type\] [clock format [clock seconds]]"
    puts $f "Data: $data"
    close $f
}

proc report_timing {data} { write_log "TIMING" $data }
proc report_power  {data} { write_log "POWER"  $data }