function ghrlb
  gh run list --workflow (gh workflow list --json name --jq '.[]|select(.name | contains("Build")).name') $argv      
end
