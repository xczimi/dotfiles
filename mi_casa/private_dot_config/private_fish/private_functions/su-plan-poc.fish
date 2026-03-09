function su-plan-poc
	set module $argv[2] .
	scripts/plan.sh -p $argv[1] -w poc -aws poc -c $module $argv[3..-1]
end
