function su-destroy-tst
    set module $argv[2] .
    scripts/plan.sh -p $argv[1] -w tst -aws tst -c $module $argv[3..-1]
    pushd infrastructure;terraform destroy;popd
end
