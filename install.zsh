#!/bin/zsh

repo_dir=${0:A:h}

for name in zprofile zshrc; do
    target="$repo_dir/$name"
    destination="$HOME/.$name"

    if [[ ! -f "$target" ]]; then
        print -ru2 -- "Missing startup file: $target"
        exit 1
    fi
    if [[ -L "$destination" && "$destination" -ef "$target" ]]; then
        continue
    fi
    if [[ -e "$destination" || -L "$destination" ]]; then
        print -ru2 -- "Startup file already exists: $destination"
        exit 1
    fi
done

for name in zprofile zshrc; do
    target="$repo_dir/$name"
    destination="$HOME/.$name"
    if [[ -L "$destination" && "$destination" -ef "$target" ]]; then
        continue
    fi
    /bin/ln -sh "$target" "$destination" || exit 1
done
