set -gx PATH "$HOME/.local/bin" $PATH

set -gx EDITOR nvim
set -gx VISUAL nvim
set -gx TERMINAL foot

set -gx XDG_CONFIG_HOME "$HOME/.config"
set -gx XDG_CACHE_HOME "$HOME/.cache"
set -gx XDG_DATA_HOME "$HOME/.local/share"
set -gx XDG_STATE_HOME "$HOME/.local/state"


if status is-interactive
    # prompt
    set -g __fish_git_prompt_showdirtystate 1
    set -g __fish_git_prompt_char_dirtystate "*"
    set -g __fish_git_prompt_char_stagedstate "+"
    set -g __fish_git_prompt_char_stateseparator ""
    set -g __fish_git_prompt_showuntrackedfiles 0
    set -g __fish_git_prompt_showupstream none

    function fish_prompt
        printf "\n"

        set_color A6ADC8
        printf "%s" (prompt_pwd)

        set_color F5C2E7
        printf "%s" (fish_vcs_prompt)

        set_color CBA6F7
        printf " » "

        set_color normal
    end

    function fish_greeting
        fastfetch
    end


    # alias
    alias y="yazi"
    alias t="tmux"
    alias v="nvim"
    alias vs="sudo nvim"
    alias lg="lazygit"
    alias ff="fastfetch"
    alias vi="nvim"
    alias vim="nvim"
    alias ls="eza --icons --group-directories-first -l"
    alias la="eza --icons --group-directories-first -lah"
    alias ln="ln -sfnv"
    alias tree="eza --tree --icons -a -L 2"
    alias cat="bat --plain --no-paging"
    alias bat="bat --plain --no-paging"
    alias ping="ping -c 3"
    alias df="df -h"
    alias du="du -sh"
    alias free="free -h"
    alias psg="ps aux | grep -i"

    # new
    alias now="date '+%d/%m/%Y %H:%M:%S'"
    alias mount-pendrive="sudo mount -o uid=$(id -u),gid=$(id -g) /dev/sda1 /mnt"
    # alias record="ffmpeg -f x11grab -framerate 60 -video_size 1366x768 -i :0 -f pulse -i default -c:v libx264 -preset ultrafast -c:a aac"
    # alias camera="ffplay -f v4l2 /dev/video0 -vf hflip"

    # git
    # alias ga="git add ."
    # alias gs="git status --short --branch"
    # alias gc="git commit -m"
    # alias gp="git push"
    # alias gP="git pull"
    # alias gl="git log --all --oneline --graph"
    # alias gd="git diff --staged"
    # alias gsd="git switch --detach"
    # alias gsm="git switch master"
    # alias gdu="git restore ."
    # alias gua="git restore --staged ."
    # alias gcl="git clone"

    # mango
    alias vmango="nvim ~/dotfiles/mango/config.toml"

    # nix
    alias vnix="nvim ~/dotfiles/nixos/home.nix"
    alias vpkgs="nvim ~/dotfiles/nixos/modules/pkgs.nix"
    alias nrs="sudo nixos-rebuild switch --flake ~/dotfiles/nixos#nixos"
    alias nrb="sudo nixos-rebuild boot --flake ~/dotfiles/nixos#nixos"
    alias nfu="cd ~/dotfiles/nixos; sudo nix flake update; cd -"
    alias ncg="sudo nix-collect-garbage -d"

    # pacman
    # alias pi="sudo pacman -S"
    # alias pr="sudo pacman -Rns"
    # alias pu="sudo pacman -Syu"
    # alias ps="pacman -Ss"
    # alias pq="pacman -Qe"
    # alias prm="sudo pacman -Rns $(pacman -Qtdq)"

    # portage
    # alias ec="sudo emerge -qav"
    # alias er="sudo emerge -qavC"
    # alias es="emerge -s"
    # alias eS="emerge -S"
    # alias eu="sudo emerge --sync"
    # alias ep="emerge -pvuDN @world"
    # alias ew="sudo emerge -qavuDN @world"
    # alias eq="cat /var/lib/portage/world"
    # alias erm="sudo emerge --depclean"
    # alias vmake="sudo nvim /etc/portage/make.conf"
end
