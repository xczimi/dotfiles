function su-plan-dta
set module $argv[2] .
scripts/plan.sh -p $argv[1] -w dta -aws sbx-dta -c $module $argv[3..-1]
end
