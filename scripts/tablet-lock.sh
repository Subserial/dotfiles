#!/usr/bin/env bash
width=
height=
x=
y=

# Wacom tablet bounds by default b/c I can't figure out how get the values dynamically 
TABLET_MAX_WIDTH="${TABLET_MAX_WIDTH:-152.0}"
TABLET_MAX_HEIGHT="${TABLET_MAX_HEIGHT:-95.0}"


popup() {
  dunstify -u normal -r 421178002 "$@"
}

translate_slurp_xy() {
awk -v w="$1" \
    -v h="$2" \
    -v x="$3" \
    -v y="$4" \
    'BEGIN {
			  new_x = x + w / 2
				new_y = y + h / 2
        printf "%.3f %.3f", new_x, new_y
    }'
}

get_translated_bounds() {
awk -v dw="$1" \
    -v dh="$2" \
    -v mw="$3" \
    -v mh="$4" \
    'BEGIN {
        disp_ratio = dw / dh
        tblt_ratio = mw / mh

        if (disp_ratio > tblt_ratio) {
            # constrained by width
            tw = mw
						th = (mw * dh) / dw
        } else {
            # constrained by height
            th = mh
						tw = (mh * dw) / dh
        }

        # get box center
        tx = mw / 2.0
        ty = mh / 2.0

        printf "%.3f %.3f %.3f %.3f", tw, th, tx, ty
    }'
}

TABLET_NAME=$(otd getallsettings 2>/dev/null | grep -oP "^--- Profile for '\K[^']+" | head -n 1)

if [[ -z "$TABLET_NAME" ]]; then
	popup "No tablet connected."
	exit 1
fi

read -r width height x y < <(slurp -f "%w %h %x %y ") >&2

if [[ -z "$width" || -z "$height" || -z "$x" || -z "$y" ]]; then
	popup "Missing selection parameters."
	exit 1
fi

read -r x y < <(translate_slurp_xy "$width" "$height" "$x" "$y")

if ! otd setdisplayarea "$TABLET_NAME" "$width" "$height" "$x" "$y"; then
  popup "Failed to set screen region for tablet."
	exit 1
fi

echo test $width $height $x $y

read -r tab_w tab_h tab_x tab_y < <(get_translated_bounds "$width" "$height" "$TABLET_MAX_WIDTH" "$TABLET_MAX_HEIGHT") >&2

echo "otd settabletarea $TABLET_NAME $tab_w $tab_h $tab_x $tab_y 0"

if ! otd settabletarea "$TABLET_NAME" "$tab_w" "$tab_h" "$tab_x" "$tab_y" 0; then
	popup "Failed to set tablet region."
  exit 1
fi

popup "Reconfigured area for $TABLET_NAME."
