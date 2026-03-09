function su-plan-hud
    set module $argv[2] .
    scripts/plan.sh -p $argv[1] -w hud -aws hud -c $module $argv[3..-1]
end
