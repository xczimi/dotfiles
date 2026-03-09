function sso --wraps='aws sso login --sso-session sup' --description 'alias sso aws sso login --sso-session sup'
  aws sso login --sso-session sup $argv
end
