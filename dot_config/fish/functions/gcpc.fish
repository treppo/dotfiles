function gcpc --description="alias gcpc git cherry-pick --continue" --wraps="git cherry-pick --continue"
    git cherry-pick --continue $argv
end
