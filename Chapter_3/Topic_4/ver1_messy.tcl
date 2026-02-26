proc check_design {design_name} {
    if {[file exists "./tmp"]} {
        file delete -force "./tmp"
    }
    
    if {[string match "*_err" $design_name]} {
        return "ERROR"
    }
    return "OK"
}

set status [check_design "TOP_MODULE"]