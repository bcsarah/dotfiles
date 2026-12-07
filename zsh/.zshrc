# sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
# git clone https://github.com/zsh-users/zsh-autosuggestions.git $ZSH_CUSTOM/plugins/zsh-autosuggestions
# git clone https://github.com/zsh-users/zsh-syntax-highlighting.git $ZSH_CUSTOM/plugins/zsh-syntax-highlighting

# prompt
autoload -Uz vcs_info
zstyle ':vcs_info:git:*' check-for-changes true
zstyle ':vcs_info:git:*' unstagedstr '*'
zstyle ':vcs_info:git:*' formats '%b%u'
precmd() { vcs_info }

PROMPT='%F{245}%~%f %F{203}${vcs_info_msg_0_}%f %F{203}»%f '


# exports
export ZSH="$HOME/.oh-my-zsh"
export PATH="$HOME/.local/bin:$PATH"

export EDITOR="nvim"
export VISUAL="nvim"
export TERMINAL="alacritty"

export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"

# themes & plugins
plugins=(zsh-autosuggestions zsh-syntax-highlighting)
source $ZSH/oh-my-zsh.sh


# mini
alias x='startx'
alias r='ranger'
alias v='nvim'
alias vs='sudo nvim'

# existing
alias doas='sudo'
alias vi='nvim'
alias vim='nvim'
alias ls='ls --color=auto'
alias la='ls -lah'
alias ln='ln -sfnv'
alias cat='bat --plain --no-paging'
alias bat='bat --plain --no-paging'
alias ping='ping -c 3'
alias df='df -h'
alias du='du -sh'
alias free='free -h'
alias psg='ps aux | grep -i'
alias tree='tree -a -L 2'

# new
alias lg='lazygit'
alias now='date +"%d/%m/%Y %H:%M:%S"'
alias today='date +"%d/%m/%Y"'
alias clock='date +"%H:%M:%S"'
alias untar='tar -xvf'
alias targz='tar -czvf'

# git
alias ga='git add .'
alias gs='git status --short --branch'
alias gc='git commit -m'
alias gp='git push'
alias gP='git pull'
alias gl='git log --all --oneline --graph'
alias gd='git diff --staged'
alias gcl='git clone'
alias gsd='git switch --detach'
alias gsm='git switch master'
alias gdu='git checkout -- .'
alias gua='git restore --staged .'

# nix
alias nrs='sudo nixos-rebuild switch --flake ~/dotfiles/nixos#nixos'
alias nrb='sudo nixos-rebuild boot --flake ~/dotfiles/nixos#nixos'
alias nfu='sudo nix flake update'
alias ncg='sudo nix-collect-garbage -d'

# pacman
alias pi='sudo pacman -S'
alias pr='sudo pacman -Rns'
alias pu='sudo pacman -Syu'
alias ps='pacman -Ss'
alias pq='pacman -Qe'
alias prm='sudo pacman -Rns $(pacman -Qtdq)'

# portage
alias ec='sudo emerge -qav'
alias er='sudo emerge -qavC'
alias es='emerge -s'
alias eS='emerge -S'
alias eu='sudo emerge --sync'
alias ep='emerge -pvuDN @world'
alias ew='sudo emerge -qavuDN @world'
alias eq='cat /var/lib/portage/world'
alias erm='sudo emerge --depclean'
alias vmake='sudo nvim/etc/portage/make.conf'

# xbps
alias xi='sudo xbps-install'
alias xr='sudo xbps-remove -R'
alias xu='sudo xbps-install -Su'
alias xs='xbps-query -Rs'
alias xq='xbps-query -m'
alias xrm='sudo xbps-remove -Oo'
