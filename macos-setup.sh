# Exclude workspace from spotlight search: Settings->Spotlight->Privacy

# Install command line tools (includes git)
xcode-select --install

# rm -rf ~/Library/Application\ Support/Code/User/settings.json
# ln ./vscode.json ~/Library/Application\ Support/Code/User/settings.json

# rm -rf ~/.gitconfig
# ln ./.gitconfig ~/.gitconfig

# ln ./.default-npm-packages ~/.default-npm-packages
# ln -s ('./.agents' | path expand) ~/.agents

# mkdir -p ~/.config/zed
# ln ./zed-settings.json ~/.config/zed/settings.json

# Use git-credential-manager instead
# git config --global credential.helper osxkeychain

# ln -s ~/workspace/dotfiles/.zshrc ~/.zshrc

git config --global core.editor "code --wait"

# Show hidden files in finder
defaults write com.apple.finder AppleShowAllFiles True
# defaults write com.apple.finder AppleShowAllFiles YES

/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# https://stackoverflow.com/a/44719239
# brew install docker --cask

## Not managed by homebrew, self updating
brew install --cask \
  obsidian \
  visual-studio-code \
  iterm2 \
  google-chrome \
  spotify

mkdir ~/.nvm


nu -c '
  let line = "source ~/workspace/dotfiles/config.nu"
  let cfg = $nu.config-path
  if not ($cfg | path exists) or ($line not-in (open --raw $cfg | lines)) {
    mkdir ($cfg | path dirname)
    $"\n($line)\n" | save --append $cfg
  }
'

# Packages from flake.nix, after installing Nix (https://docs.determinate.systems)
nix profile add ~/workspace/dotfiles
