proc check_log {file_path} {
    if {[is_valid $file_path]} { process_log $file_path } else { report_missing }
}
proc is_valid {f} { return [file exists $f] }
proc report_missing {} { puts "Error: File not found" }
proc process_log {f} { scan_content [get_text $f] }
proc get_text {f} { 
    set c [read [open $f r]]
    return $c
}
proc scan_content {t} {
    foreach l [split $t "\n"] { check_line $l }
}
proc check_line {l} {
    if {[string match "*ERROR*" $l]} { puts "Found Error: $l" }
}