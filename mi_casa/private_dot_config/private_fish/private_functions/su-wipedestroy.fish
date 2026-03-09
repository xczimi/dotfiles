function su-wipedestroy
  git commit -m "ci: destroy "(date +'%Y-%m-%d')" by "(id -un) --allow-empty
  git push || gpr && git push
end
