set logs [get_logs]
set i 0


foreach file $logs {
    incr i
    if {$i > 5} {
        puts "Limit reached."
        break
    }
}