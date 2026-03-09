function gfa --wraps='git fetch --all --prune' --description 'alias gfa git fetch --all --prune'
  git fetch --all --prune $argv; 
end
