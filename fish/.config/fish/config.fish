if status is-interactive
    # Commands to run in interactive sessions can go here

    set fish_greeting ""

    set -g fish_key_bindings fish_vi_key_bindings
    set -x SHELL /usr/bin/fish
    set -x EDITOR emacsclient -t
    set -x VISUAL emacsclient -c -a emacs
    # set -x MANPAGER "nvim +Man!"

    set fish_cursor_default block
    set fish_cursor_insert line
    set fish_cursor_replace_one underscore
    set fish_cursor_replace underscore
    set fish_cursor_external line

    alias rg "rg --hyperlink-format=kitty"
	alias edit '$EDITOR'
	#alias nvim ":"

    function mkcd
        mkdir -p $argv[1] && cd $argv[1]
    end

    fzf --fish | source
    zoxide init fish --cmd cd | source
    starship init fish | source
end
