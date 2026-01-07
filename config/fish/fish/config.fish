if test -f /usr/share/cachyos-fish-config/cachyos-config.fish
    source /usr/share/cachyos-fish-config/cachyos-config.fish
end

alias nv=nvim

set -gx EDITOR nvim

if status is-interactive
    eval (zellij setup --generate-auto-start fish | string collect)
end

starship init fish | source

source /home/rockyj/.config/fish/functions/git_helpers.fish

# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end
