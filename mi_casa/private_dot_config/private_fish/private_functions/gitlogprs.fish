function gitlogprs
git logline --merges --color --first-parent|egrep -v dependabot
end
