proc check_log {file_path} {
    if {![file exists $file_path]} {
        puts "Error: File not found"
        return
    }

    set content [read_file_content $file_path]
    print_errors_from_text $content
}

proc read_file_content {file} {
    set f [open $file r]
    set data [read $f]
    close $f
    return $data
}

proc print_errors_from_text {text} {
    foreach line [split $text "\n"] {
        if {[string match "*ERROR*" $line]} {
            puts "Found Error: $line"
        }
    }
}