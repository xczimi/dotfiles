function tf-redeploy
    pushd infrastructure
    terraform apply -auto-approve
    popd
end
function tf-redeploy-init
    pushd infrastructure
    terraform init
    terraform apply -auto-approve
    popd
end
