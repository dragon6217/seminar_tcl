set logs [get_logs]
set current_processing_index_count 0
set maximum_allowed_number_of_logs_to_process_at_once 5

foreach file $logs {
    incr current_processing_index_count
    if {$current_processing_index_count > $maximum_allowed_number_of_logs_to_process_at_once} {
        puts "Stop: Maximum processing limit has been reached."
        break
    }
}