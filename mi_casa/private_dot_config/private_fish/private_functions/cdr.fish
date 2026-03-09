function cdr --wraps='cd (realpath (pwd))' --description 'alias cdr cd (realpath (pwd))'
  cd (realpath (pwd))/$argv
end
