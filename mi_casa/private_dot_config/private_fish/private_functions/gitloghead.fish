function gitloghead
	git logline --merges (git desc|cut -f1 -d-)..HEAD
end
