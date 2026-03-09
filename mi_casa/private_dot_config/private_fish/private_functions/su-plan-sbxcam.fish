function su-plan-sbxcam
  set project $argv[1] xczimi
  set module $argv[2] .
  scripts/plan.sh -p $project -w cam -aws cam -c $module $argv[3..-1]
end
