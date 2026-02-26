set log_list [get_logs]

foreach file $log_list {
    if {[string match "err*" $file]} {
        puts "Error log: $file"
    }
}