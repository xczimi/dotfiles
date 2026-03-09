function su-plan-mar
    set project $argv[1] xczimi
    set module $argv[2] .
    scripts/plan.sh -p $project -w mar -aws mar -c $module $argv[3..-1]
end
