source ~/.profile

# [ "$(tty)" = "/dev/tty1" ] && dbus-run-session niri --session
# [ "$(tty)" = "/dev/tty1" ] && dbus-run-session sway
# [ "$(tty)" = "/dev/tty1" ] && dbus-run-session mango
[ "$(tty)" = "/dev/tty1" ] && startx
[ "$(tty)" = "/dev/tty2" ] && btop

SHELL=/usr/bin/fish exec /usr/bin/fish
