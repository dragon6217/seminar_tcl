set MAX_LOGS 5
set logs [get_logs]
set i 0

foreach file $logs {
    incr i
    if {$i > $MAX_LOGS} {
        puts "Stop: Reached MAX_LOGS ($MAX_LOGS)"
        break
    }
}