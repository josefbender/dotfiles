# zsh settings
ZSH_THEME="robbyrussell"
HYPHEN_INSENSITIVE="true"
COMPLETION_WAITING_DOTS="true"

plugins=(
  git
  git-flow-completion
  zsh-autosuggestions
  zsh-syntax-highlighting
  vi-mode
  web-search
)

# init oh-my-zsh
[ -d $HOME/.oh-my-zsh ]&& export ZSH="$HOME/.oh-my-zsh"
source $ZSH/oh-my-zsh.sh


# git aliases
alias gco.="gco ."
alias gcom="gco master"
alias gpu='git push -u origin HEAD'
alias gxo='git checkout'
alias gbm='git branch -m'

# tig aliases
alias td='tig status'
alias tiga='tig --all'
alias tst='tig status'

# vim aliases
export EDITOR='nvim'
alias v=nvim
alias vd='v $(git diff --name-only)'
alias vim=nvim
alias vrc='vim ~/.vimrc'
alias vzsh='vim ~/.zshrc'

# other aliases
alias i="idea ."
alias md='mkdir'
alias npmi='npm i'
code () { VSCODE_CWD="$PWD" open -n -b "com.microsoft.VSCode" --args $* ;}

export PATH="$PATH:node_modules/.bin"
export PATH="$PATH:/Users/youssefbenlemlih/.nvm/versions/node/v20.10.0/bin"

# init nvm
export NVM_DIR="$HOME/.nvm"
export PATH="$PATH:$HOME/.nvm/current/bin/node"
export NVM_SYMLINK_CURRENT=true
initnvm(){
  [ -s "$(brew --prefix)/opt/nvm/nvm.sh" ] && \. "$(brew --prefix)/opt/nvm/nvm.sh" # This loads nvm
  # uncomment for nvm auto completion
  # [ -s "$(brew --prefix)/opt/nvm/etc/bash_completion.d/nvm" ] && \. "$(brew --prefix)/opt/nvm/etc/bash_completion.d/nvm" # This loads nvm bash_completion
}
initnvm

# homebrew settings
export HOMEBREW_NO_ANALYTICS=1              # disables the homebrew analytics tool
export HOMEBREW_CASK_OPTS=--require-sha
export HOMEBREW_NO_INSECURE_REDIRECT=1

p() {
  if [[ -f "package-lock.json" ]]; then
    echo "Using npm..."
    npm "$@"
    return
  fi

  if [[ -f "yarn.lock" ]]; then
    echo "Using yarn..."
    yarn "$@"
    return
  fi

  if [[ -f "Bunfile.lock" ]]; then
    echo "Using bun..."
    bun "$@"
    return
  fi

  if [[ -f "pnpm-lock.yaml" ]]; then
    echo "Using pnpm..."
    pnpm "$@"
    return
  fi

  # If no lockfile found, provide a message
  echo "No lockfile found. Please use npm, yarn, or bun with the appropriate lockfile in the current directory."
}

alias pi="p install"

# ----- personal ------source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# pnpm
export PNPM_HOME="/Users/youssefbenlemlih/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

export PATH=/usr/local/share/python:$PATH


# bun completions
[ -s "/Users/youssefbenlemlih/.bun/_bun" ] && source "/Users/youssefbenlemlih/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

convert_mov_to_mp4() {
  mkdir -p originals
  for file in *.mov; do
    if [[ -f "$file" ]]; then
      echo "Converting ${file}..."
      ffmpeg -i "$file" "${file%.mov}.mp4" -hide_banner -loglevel error
      mv "$file" originals/
    fi
  done
}
svg2png() {
  for svg in *.svg; do
    png="${svg%.svg}.png"
    if [[ ! -f "$png" ]]; then
      rsvg-convert -w 500 -o "$png" "$svg"
      echo "Converted: $svg -> $png"
    else
      # echo "Skipped: $png already exists"
    fi
  done
}
rmbg(){
  source ~/rembg-env/bin/activate
  for file in *.png; do
    rembg i "$file" "${file%.png}-no-bg.png"
  done
  deactivate
}
nvm use v22




















export PATH="$PATH:$HOME/workspace/asano-apex/scripts"

alias gbb="git rev-parse --abbrev-ref HEAD"

rmbg_batch() {
  setopt localoptions nullglob

  for img in *.png; do
    # skip if no files matched
    [ -e "$img" ] || continue

    # skip files that already contain -bg
    if [[ "$img" == *-bg* ]]; then
      continue
    fi

    # build output filename: name.ext -> name-bg.ext
    base="${img%.*}"
    ext="${img##*.}"
    out="${base}-bg.${ext}"

    if [[ -f "$out" ]]; then
      echo "Skipping $img, $out exists already"
      continue
    fi
    echo "Processing $img -> $out"

    docker run --rm --platform linux/amd64 \
      -v ~/.u2net:/root/.u2net \
      -v "$(pwd)":/data \
      danielgatis/rembg i -m isnet-general-use "/data/$img" "/data/$out"
  done
}

# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/youssefbenlemlih/google-cloud-sdk/path.zsh.inc' ]; then . '/Users/youssefbenlemlih/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/Users/youssefbenlemlih/google-cloud-sdk/completion.zsh.inc' ]; then . '/Users/youssefbenlemlih/google-cloud-sdk/completion.zsh.inc'; fi


# Load Angular CLI autocompletion.
source <(ng completion script)

c() {
  claude --add-dir /Users/youssefbenlemlih/p/workspace/skills "$@"
}
