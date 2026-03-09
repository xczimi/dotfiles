function taskmux-start
    tmux -CC new-session -t $(basename $(pwd))
end
