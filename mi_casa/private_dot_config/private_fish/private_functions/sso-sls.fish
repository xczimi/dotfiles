function sso-sls
    aws sso login --sso-session sup $argv
    
    set ps sbx tst cdr cam poc hud
    
    for p in $ps
        ~/bin/sls-awsp.sh $p
    end
end
