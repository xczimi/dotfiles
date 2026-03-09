function ghrl --wraps='gh run list --branch (git branch --show-current)'
  gh run list $argv      
end
