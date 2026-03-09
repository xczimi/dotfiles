function sls-config
	scripts/common/create-serverless-config.sh -p $argv[2] -w $argv[1] -aws $argv[1]
end
