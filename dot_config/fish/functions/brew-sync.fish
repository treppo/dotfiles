function brew-sync --description 'Sync Homebrew packages from the managed Brewfile'
    /opt/homebrew/bin/brew bundle --file="$HOME/.config/homebrew/Brewfile" $argv
end
