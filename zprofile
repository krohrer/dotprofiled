# Homebrew environment and Zsh completion path.
if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv zsh)"
fi

# Give Swiftly's toolchain shims precedence on PATH.
if [[ -r "$HOME/.swiftly/env.sh" ]]; then
    source "$HOME/.swiftly/env.sh"
fi
