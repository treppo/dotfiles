function gcm --description="alias gcm=git commit --message" --wraps="git commit --message"
    git commit --message $argv
end
