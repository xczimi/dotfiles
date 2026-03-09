function slsdgql --wraps='sls deploy -f graphqlApi --verbose' --description 'alias slsdgql sls deploy -f graphqlApi --verbose'
  sls deploy -f graphqlApi --verbose $argv
        
end
