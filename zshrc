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
