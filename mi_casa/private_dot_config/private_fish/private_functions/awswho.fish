function awswho --wraps='aws sts  get-caller-identity' --description 'alias awswho aws sts  get-caller-identity'
  aws sts  get-caller-identity $argv
        
end
