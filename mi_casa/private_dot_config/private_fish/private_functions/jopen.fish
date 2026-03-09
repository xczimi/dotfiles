function jopen --wraps='open https://sensorup.atlassian.net/browse/MAR-1562' --description 'alias jira open https://sensorup.atlassian.net/browse/$TICKET'
  set ticket (echo $argv (git branch --show-current)|gsed -r 's;([A-Za-z]{3}\-[0-9]{,5}).*;\1;')
  open https://sensorup.atlassian.net/browse/$ticket
end
