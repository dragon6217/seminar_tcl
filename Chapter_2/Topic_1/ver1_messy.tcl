set l [get_logs]

foreach x $l {
    if {[string match "err*" $x]} {
        puts "Found: $x"
    }
}