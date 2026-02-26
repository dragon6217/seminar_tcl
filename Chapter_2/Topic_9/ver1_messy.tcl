proc get_logs {} { return {a.log b.log} }

proc fetch_reports {} { return {rep1.txt rep2.txt} }


set logs [get_logs]
set reports [fetch_reports]