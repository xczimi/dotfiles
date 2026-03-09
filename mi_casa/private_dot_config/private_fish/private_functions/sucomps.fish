function sucomps
	yq -o=json '.components|keys|.[]' -r </Users/xczimi/Projects/SensorUp-deploy/release/master-deploy-config/product/components.yml
end
