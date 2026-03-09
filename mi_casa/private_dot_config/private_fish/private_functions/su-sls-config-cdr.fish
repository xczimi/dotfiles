function su-sls-config-cdr
  set project $argv[1] sandesh
  scripts/common/create-serverless-config.sh -p $project -w cdr -aws cdr
end
