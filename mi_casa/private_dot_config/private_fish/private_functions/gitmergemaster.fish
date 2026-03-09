function gitmergemaster
	git merge (git desc origin/master 2>/dev/null || git desc origin/main) $argv;
end
