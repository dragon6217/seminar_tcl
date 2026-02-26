proc cleanup_and_check_design {design_name} {
    file delete -force "./tmp"
    return [check_design_only $design_name]
}

proc check_design_only {design_name} {
    if {[string match "*_err" $design_name]} { return "ERROR" }
    return "OK"
}