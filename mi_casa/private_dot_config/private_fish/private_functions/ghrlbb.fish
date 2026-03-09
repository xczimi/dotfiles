function ghrlbb
	gh run list --branch (git branch --show-current) --workflow build.yml $argv
end
