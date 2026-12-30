function gnb --description="alias gnb=git checkout -b" --wraps="git checkout -b"
    git checkout -b $argv
end
