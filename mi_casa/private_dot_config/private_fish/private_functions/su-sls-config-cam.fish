function su-sls-config-cam
  set project $argv[1] xczimi
  scripts/common/create-serverless-config.sh -p $project -w cam -aws cam
end
