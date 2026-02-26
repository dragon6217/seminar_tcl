proc report_timing_to_file {data} {
    set f [open "output_report.log" a]
    puts $f "\[TIMING\] [clock format [clock seconds]]"
    puts $f "Data: $data"
    close $f
}

proc report_power_to_file {data} {
    set f [open "output_report.log" a]
    puts $f "\[POWER\] [clock format [clock seconds]]"
    puts $f "Data: $data"
    close $f
}