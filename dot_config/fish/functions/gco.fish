function gco --description="alias gco=git checkout" --wraps="git checkout"
    git checkout $argv
end
