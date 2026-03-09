function awssso --wraps='aws sso login --sso-session sup' --description 'alias awssso aws sso login --sso-session sup'
  aws sso login --sso-session sup $argv
        
end
