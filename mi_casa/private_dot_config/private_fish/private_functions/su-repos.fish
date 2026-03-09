function su-repos --wraps='yq . ~/Projects/SensorUp-deploy/release/master-deploy-config/product/components.yml -o json|jq .components[].source -r|cut -f2 -d/' --description 'alias su-repos yq . ~/Projects/SensorUp-deploy/release/master-deploy-config/product/components.yml -o json|jq .components[].source -r|cut -f2 -d/'
  yq . ~/Projects/SensorUp-deploy/release/master-deploy-config/product/components.yml -o json|jq .components[].source -r|cut -f2 -d/ $argv
        
end
