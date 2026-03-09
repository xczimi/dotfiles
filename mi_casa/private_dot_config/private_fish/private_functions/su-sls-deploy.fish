function su-sls-deploy --wraps='sls deploy --serviceName kovacs --serviceEnvironment sbx --aws deploy-sbx'
  set -f serviceName $argv[1] xczimi
  sls deploy --serviceName $serviceName[1] --serviceEnvironment sbx --aws deploy-sbx $argv[2..-1]
end
