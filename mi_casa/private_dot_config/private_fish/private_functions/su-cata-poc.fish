function su-cata-poc
	scripts/plan-catalog.sh -p $argv[1] -w poc -aws poc -c up-catalogs -deploy $argv[2..-1]
end
