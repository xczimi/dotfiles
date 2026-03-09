function su-cata-cdr
        scripts/plan-catalog.sh -p $argv[1] -w cdr -aws cdr -c up-catalogs -deploy $argv[2..-1]
end
