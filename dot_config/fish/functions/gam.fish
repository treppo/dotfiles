function gam --description="alias gam=git commit --amend" --wraps="git commit --amend"
    git commit --amend $argv
end
