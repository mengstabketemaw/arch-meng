#!/usr/bin/env bash
# Toggle the cava strip (right edge) or the dancing GIF beside it.
#   visualizer.sh cava    -> toggle cava bars     (SUPER + [)
#   visualizer.sh dancer  -> toggle anime dancer  (SUPER + ])
# Window placement lives in conf/windowrule.lua. Swap the dancer by replacing
# ~/.config/cava/dancer.gif (or set DANCER_GIF).

DANCER_GIF="${DANCER_GIF:-$HOME/.config/cava/dancer.gif}"
KITTY_CONF="$HOME/.config/kitty/cava.conf"

# The [k] keeps pgrep/pkill from matching their own command line.
toggle() {
    local class="$1"; shift
    if pgrep -f "[k]itty --class $class " >/dev/null; then
        pkill -f "[k]itty --class $class "
    else
        setsid kitty --class "$class" --config "$KITTY_CONF" "$@" >/dev/null 2>&1 &
    fi
}

case "${1:-cava}" in
    cava)
        toggle cava cava
        ;;
    dancer)
        [[ -f "$DANCER_GIF" ]] || { notify-send "Dancer" "No GIF at $DANCER_GIF"; exit 1; }
        # Hide the cursor, scale the GIF to fill the window, then idle so it keeps animating.
        toggle cava-dancer sh -c \
            'printf "\033[?25l"; set -- "$1" $(stty size); kitten icat --stdin=no --scale-up --place "$3x$2@0x0" "$1"; exec sleep infinity' \
            _ "$DANCER_GIF"
        ;;
    *)
        echo "usage: $0 cava|dancer" >&2
        exit 2
        ;;
esac
