set listOfAllLogFileNamesFromGlobalStorage [get_logs]

foreach individualLogFileNameThatWeNeedToCheck $listOfAllLogFileNamesFromGlobalStorage {
    if {[string match "err*" $individualLogFileNameThatWeNeedToCheck]} {
        puts "Error related log file has been found: $individualLogFileNameThatWeNeedToCheck"
    }
}