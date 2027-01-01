#!/usr/bin/env fish

function last_history_item
    echo $history[1]
end
function multicd
    echo cd (string repeat -n (math (string length -- $argv[1]) - 1) ../)
end
abbr -a !! --position anywhere --function last_history_item
abbr --add dotdot --regex '^\.\.+$' --function multicd
# abbr -a --command git clone --set-cursor 'clone git@github.com:%'
abbr -a hc herbstclient
abbr -a '-' 'cd -'
abbr -a cls "clear && ls"
if status is-interactive
	alias ls "eza -lh --icons --git --group-directories-first"
	alias lf "eza -lh --icons --git --group-directories-first --total-size"
	alias la "eza -lha --icons --git --group-directories-first"
	alias l "eza --icons --git --group-directories-first"
	alias hx "helix"
	alias please "doas (string split ' ' (history --max 1))"
end


abbr -a reboot doas /sbin/reboot

abbr -a --position anywhere nivm "nvim"

