caffeinate -i bash -c '\
  badge(){ printf "\033]1337;SetBadgeFormat=%s\007" "$(printf %s "$1" | base64)" > /dev/tty; }; \
  clear_badge(){ printf "\033]1337;SetBadgeFormat=\007" > /dev/tty; }; \
  trap clear_badge EXIT INT TERM; \
  start=$(date +%s); \
  while :; do \
    now=$(date +%s); \
    dur=$((now - start)); \
    d=$((dur/86400)); \
    h=$(( (dur%86400)/3600 )); \
    m=$(( (dur%3600)/60 )); \
    s=$((dur%60)); \
    out=""; \
    [ $d -gt 0 ] && out="${out}${d}d "; \
    [ $h -gt 0 ] && out="${out}${h}h "; \
    out="${out}${m}m ${s}s"; \
    badge "$out"; \
    sleep 1; \
  done'
