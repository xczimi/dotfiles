function ghrlbr --wraps='gh run list --branch (git branch --show-current)' --description 'alias ghrlbr gh run list --branch (git branch --show-current)'
  gh run list --branch (git branch --show-current) $argv
        
end
