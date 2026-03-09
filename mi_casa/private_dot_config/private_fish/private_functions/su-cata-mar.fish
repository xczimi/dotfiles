function su-cata-mar
    scripts/plan-catalog.sh -p $argv[1] -w mar -aws mar -c up-catalogs -deploy $argv[2..-1]
end
