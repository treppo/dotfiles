function gst --description="alias gst=git stash" --wraps="git stash"
    git stash $argv
end
