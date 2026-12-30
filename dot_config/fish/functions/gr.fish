function gr --description="alias gr git rebase" --wraps="git rebase"
    git rebase $argv
end
