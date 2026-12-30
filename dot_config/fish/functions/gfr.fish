function gfr --description="alias gfr git fetch && git rebase" --wraps="git fetch && git rebase"
    git fetch && git rebase $argv
end
