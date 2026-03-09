function gitlogheadprs
	git logline --merges --color --first-parent (git desc|cut -f1 -d-)..HEAD|egrep -v dependabot
end
