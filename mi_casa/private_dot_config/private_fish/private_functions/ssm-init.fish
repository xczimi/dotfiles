function ssm-init
    aws ssm put-parameter --name $argv[1] --value '{}' --type String
end
