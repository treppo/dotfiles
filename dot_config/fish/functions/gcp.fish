function gcp --description="alias gcp=git cherry-pick" --wraps="git cherry-pick"
    git cherry-pick $argv
end
