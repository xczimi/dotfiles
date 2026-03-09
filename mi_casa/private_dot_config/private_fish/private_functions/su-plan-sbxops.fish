function su-plan-sbxops
	set module $argv[2] .
	scripts/plan.sh -p $argv[1] -w ops -aws ops -c $module $argv[3..-1]
end
