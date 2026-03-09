function su-cata-ops
scripts/plan-catalog.sh -p $argv[1] -w ops -aws ops -c up-catalogs -deploy $argv[2..-1]
end
