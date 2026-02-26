proc check_log {file_path} {
    if {[file exists $file_path]} {
        set f [open $file_path r]
        set data [read $f]
        close $f
        foreach line [split $data "\n"] {
            if {[string match "*ERROR*" $line]} {
                puts "Found Error: $line"
            }
        }
    } else {
        puts "Error: File not found"
    }
}