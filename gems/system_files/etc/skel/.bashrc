[[ $- != *i* ]] && return

if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

export XDG_DATA_DIRS="$XDG_DATA_DIRS:$HOME/.nix-profile/share"
if [ -z "${CONTAINER_ID-}" ]; then
    new_path=$(printf '%s' "$PATH" | awk -v RS=: '
        /nix/ { nix = nix (nix ? ":" : "") $0; next }
        { other = other (other ? ":" : "") $0 }
        END {
            if (other != "" && nix != "") print other ":" nix
            else print other nix
        }
    ')
    export PATH="$new_path"
fi

eval "$(zoxide init bash)"

alias cd="z"
alias ls='eza --icons=always'
alias cat="batcat --style=plain"
alias grep='grep --color=auto'
alias fetch="clear ; fastfetch"
alias hfetch="clear ; hyfetch"

# bashrc
alias reload="source ~/.bashrc ; echo Reloaded"
alias shedit="$EDITOR ~/.bashrc"

export PS1='\[\e[92m\]\u\[\e[0m\]@\[\e[94m\]\H\[\e[0m\] \w 󰘧 '
