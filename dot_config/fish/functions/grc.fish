function grc --description="alias grc=git rebase --continue" --wraps="git rebase --continue"
    git rebase --continue $argv
end
