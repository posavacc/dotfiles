#!/usr/bin/env bash

dirs=(
  "$HOME/.local/share/applications"
  /usr/share/applications
  /usr/local/share/applications
  /var/lib/flatpak/exports/share/applications
  "$HOME/.local/share/flatpak/exports/share/applications"
)
declare -A cache

# resultado fica em $REPLY (sem subshell, pra o cache funcionar)
app_name() {
  local c="$1" d f n=""
  if [[ -n ${cache[$c]+x} ]]; then REPLY=${cache[$c]}; return; fi
  for d in "${dirs[@]}"; do
    [[ -d $d ]] || continue
    f=$(find "$d" -maxdepth 1 -iname "$c.desktop" 2>/dev/null | head -n1)
    [[ -z $f ]] && f=$(grep -ilx "StartupWMClass=$c" "$d"/*.desktop 2>/dev/null | head -n1)
    if [[ -n $f ]]; then
      n=$(grep -m1 '^Name=' "$f" | cut -d= -f2-)
      break
    fi
  done
  cache[$c]=${n:-$c}
  REPLY=${cache[$c]}
}

build() {
  local ws act clients map c
  ws=$(hyprctl activeworkspace -j | jq '.id')
  act=$(hyprctl activewindow -j | jq -r '.address // empty')
  clients=$(hyprctl clients -j)

  map='{}'
  while read -r c; do
    [[ -z $c ]] && continue
    app_name "$c"
    map=$(jq -c --arg k "$c" --arg v "$REPLY" '.[$k]=$v' <<<"$map")
  done < <(jq -r --argjson ws "$ws" \
    '.[] | select(.workspace.id == $ws and .mapped) | .class' <<<"$clients" | sort -u)

  jq -c --argjson ws "$ws" --arg act "$act" --argjson names "$map" '
    [ .[] | select(.workspace.id == $ws and .mapped) ]
    | sort_by(.at[0], .at[1])
    | map(
        ($names[.class] // .class | @html) as $n
        | if .address == $act then "<b>["+$n+"]</b>" else $n end
      )
    | { text: join("  ") }' <<<"$clients"
}

trig="$XDG_RUNTIME_DIR/waybar-windows.trigger"
touch "$trig"
sock="$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock"

last=""
render() {
  local out
  out=$(build)
  if [[ $out != "$last" ]]; then
    last=$out
    echo "$out"
  fi
}

render

exec 3< <(
  socat -U - "UNIX-CONNECT:$sock" | grep --line-buffered -E '^(activewindowv2|openwindow|closewindow|movewindowv2|workspacev2|focusedmonv2)>>' &
  exec tail -n0 -F "$trig"
)

while read -r -u 3 _; do
  # esvazia o que chegou nos próximos 30ms, vira um render só
  while read -r -t 0.03 -u 3 _; do :; done
  render
done
