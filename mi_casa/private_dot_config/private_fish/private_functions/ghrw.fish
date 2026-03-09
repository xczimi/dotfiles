function ghrw --wraps='gh run watch' --wraps=gh\ run\ watch\ \(ghrlbb\ --json\ databaseId\ --jq\ \'.\[0\].databaseId\'\) --description alias\ ghrw\ gh\ run\ watch\ \(ghrlbb\ --json\ databaseId\ --jq\ \'.\[0\].databaseId\'\)
  gh run watch (ghrlbb --json databaseId --jq '.[0].databaseId') $argv
        
end
