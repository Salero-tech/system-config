if status is-interactive
    # Commands to run in interactive sessions can go here

    # Zoxide Initialization
    zoxide init fish | source
    alias cd="z"
    alias cdi="zi"
    
    #lazygit
    alias lazy="lazygit"
    alias lg="lazygit"

    #nvim
    alias vim="nvim"
    alias vi="nvim"
    alias v="nvim"

    #tmux
    alias t="tmux"

    #normal
    alias ..="cd .."

    #clipboard
    alias clip="wl-copy"

    #nix
    alias hmb="home-manager switch --flake ~/configuration/nix/#(hostname)"
    alias nixb="sudo nixos-rebuild switch --flake /home/jan/configuration/nix/"
    alias nixboot="sudo nixos-rebuild boot --flake /home/jan/configuration/nix/"
    alias nixu="nix flake update --flake ~/configuration/nix/"
    alias conf="cd ~/configuration/"
    alias dot="cd ~/.config/"

    #scripts
    bind \ct 'command "$HOME/configuration/scripts/scripts"; commandline -f execute'


    # FZF Configuration
    set -gx FZF_DEFAULT_OPTS "--height 40% --layout=reverse --border"
    set -g fzf_preview_dir_cmd eza --all --color=always
    set -g fzf_fd_opts --hidden --max-depth 5
    
    if set -q TMUX
      set -gx NVIM_SOCK /tmp/nvim-(string split , $TMUX)[3].sock
    end

    # FZF Bindings (requires fzf-fish plugin)
    # Ctrl+f: Search Directory
    # Ctrl+l: Search Git Log
    # Ctrl+s: Search Git Status
    # Ctrl+h Search History
    #- Ctrl+v: Search Variables
    # Ctrl+p: Search Processes
    #fzf_configure_bindings --directory=\cf --git_log=\cl --git_status=\cs --history=\cr --variables=\cv --processes=\cp
    fzf_configure_bindings --directory=\cf --git_log=\cl --git_status=\cs --history=\ch --processes=\cp
    
end
