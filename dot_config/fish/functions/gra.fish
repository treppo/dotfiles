function gra --description="alias gra git rebase --abort" --wraps="git rebase --abort"
    git rebase --abort $argv
end
