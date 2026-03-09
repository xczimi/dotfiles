function su-plan-cdr
set project $argv[1] xczimi
set module $argv[2] .
scripts/plan.sh -p $project -w cdr -aws cdr -c $module $argv[3..-1]
end
