function gcpa --description="alias gcpa git cherry-pick --abort" --wraps="git cherry-pick --abort"
    git cherry-pick --abort $argv
end
