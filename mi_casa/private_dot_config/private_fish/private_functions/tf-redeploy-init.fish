function tf-redeploy-init
    pushd infrastructure
    terraform init
    terraform apply -auto-approve
    popd
end
