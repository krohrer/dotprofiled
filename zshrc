# Initialize completions before opam registers its own.
autoload -Uz compinit
compinit

# OCaml and opam
if [[ -r "$HOME/.opam/opam-init/init.zsh" ]]; then
    source "$HOME/.opam/opam-init/init.zsh"
fi

alias ocaml-libdir='ocamlc -where'
alias obuild='ocamlbuild -use-ocamlfind'

# CD wishlist
alias cdwish='echo >> ~/Documents/Persoenliches/cd-wishlist.txt'
alias cdmore='cat ~/Documents/Persoenliches/cd-wishlist.txt'
alias cdgrep='cdmore | grep -i'

# General shortcuts
alias preview='open -a /Applications/Preview.app'
alias mydate='date "+%y%m%d-%H%M"'
alias timestamp='date +%Y%m%d%H%M'
alias gst='git status'
alias gff='git diff'

# Enable color in macOS ls.
export CLICOLOR=1

# Blue status line above the command input.
if [[ $TERM != dumb ]]; then
    setopt prompt_subst
    autoload -Uz vcs_info
    zstyle ':vcs_info:*' enable git
    zstyle ':vcs_info:git:*' formats ' (%b)'
    zstyle ':vcs_info:git:*' actionformats ' (%b)'

    function prompt_header() {
        local identity="  [%n@%M $CPUTYPE] : "
        local timestamp='[%D{%Y-%m-%d %H:%M:%S}]'
        local directory='%1~'
        local visible padding vcs_info_msg_0_ branch directory_display
        local -i width=$(( COLUMNS - 1 ))
        local -i left_width=$width

        if vcs_info; then
            branch=${vcs_info_msg_0_//\%/%%}
        fi

        if (( width > 25 )); then
            (( left_width -= 22 ))
        else
            timestamp=''
        fi

        visible=${(%)identity}
        if (( ${(m)#visible} + 4 > left_width )); then
            identity=''
            visible=''
        fi
        local -i directory_width=$(( left_width - ${(m)#visible} ))
        if (( directory_width > 0 )); then
            directory_display="%${directory_width}<…<${directory}%F{cyan}${branch}%<<"
            directory="%${directory_width}<…<${directory}${branch}%<<"
        else
            directory=''
        fi

        visible=${(%):-${identity}${directory}${timestamp}}
        printf -v padding '%*s' "$(( width > ${(m)#visible} ? width - ${(m)#visible} : 0 ))" ''
        print -r -- "%K{blue}%B%F{white}${identity}%F{green}${directory_display}%F{white}${padding}${timestamp}"$'%{\e[K%}%f%b%k'
    }

    PROMPT='$(prompt_header)'$'\n]] '
fi

PROMPT=$'\n'$PROMPT
