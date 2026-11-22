# Push-to-talk dictation: first press starts recording, second press stops it,
# transcribes locally with whisper.cpp and types the text into the focused window.
# Bound to Mod+Shift+D in niri/config.kdl. WHISPER_MODEL is set by home/niri.nix.

dir="${XDG_RUNTIME_DIR:-/tmp}/dictate"
pidfile="$dir/pid"
wav="$dir/rec.wav"
mkdir -p "$dir"

if [[ -f "$pidfile" ]] && kill -0 "$(cat "$pidfile")" 2>/dev/null; then
  pid="$(cat "$pidfile")"
  rm -f "$pidfile"
  kill -INT "$pid"
  while kill -0 "$pid" 2>/dev/null; do sleep 0.05; done

  notify-send -a Dictation -t 1500 "Transcribing…"
  text="$(whisper-cli -m "$WHISPER_MODEL" -l en -nt -np -f "$wav" 2>/dev/null \
    | tr '\n' ' ' \
    | sed -E 's/\[[A-Z_ ]+\]//g; s/\([^)]*\)//g; s/ +/ /g; s/^ //; s/ $//')"
  rm -f "$wav"

  if [[ -n "$text" ]]; then
    wtype -- "$text"
  else
    notify-send -a Dictation -t 2000 "No speech detected"
  fi
else
  pw-record --rate 16000 --channels 1 --format s16 "$wav" &
  echo $! >"$pidfile"
  notify-send -a Dictation -t 1500 "Listening… (Mod+Shift+D to stop)"
fi
