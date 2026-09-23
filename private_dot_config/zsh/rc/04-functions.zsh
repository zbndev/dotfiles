function exists() {
  command -v "$1" >/dev/null 2>&1
}

function with-pass-env() {
  if (( $# < 3 )); then
    print -u2 'usage: with-pass-env ENV_NAME pass/entry command [args...]'
    return 2
  fi

  local env_name=$1 pass_entry=$2
  shift 2

  local secret
  secret=$(pass show "$pass_entry") || return
  local -x "$env_name=$secret"
  command "$@"
}

function oc() {
  OPENCODE_PORT=4096 command opencode --port 4096 "$@"
}

function pi-glm() {
  PI_DIALECT=glm command pi "$@"
}

function rip() {
  (( $# == 1 )) || {
    print -u2 'usage: rip URL'
    return 2
  }

  yt-dlp \
    -f bestaudio \
    --extract-audio \
    --audio-format mp3 \
    --audio-quality 0 \
    --yes-playlist \
    --add-metadata \
    "$1"
}

function video-to-gif() {
  if (( $# < 2 || $# > 3 )); then
    print -u2 'usage: video-to-gif INPUT OUTPUT [FPS]'
    return 2
  fi

  local fps=${3:-10}
  local filter="[0:v]setpts=0.5*PTS,fps=${fps},scale=800:-1:flags=lanczos,split[s0][s1];[s0]palettegen[p];[s1][p]paletteuse"

  ffmpeg \
    -i "$1" \
    -filter_complex "$filter" \
    -filter:a 'atempo=1,atempo=1' \
    -loop 0 \
    "$2"
}
