dex() {
  if [[ $# -eq 1 ]]; then
    docker exec -it "$1" sh
  else
    docker exec -it "$@"
  fi
}

y() {
  local tmp cwd

  tmp="$(mktemp -t yazi-cwd.XXXXXX)"

  command yazi "$@" --cwd-file="$tmp"

  IFS= read -r -d '' cwd < "$tmp"

  if [[ "$cwd" != "$PWD" && -d "$cwd" ]]; then
    builtin cd -- "$cwd"
  fi

  rm -f -- "$tmp"
}

installed() {
    case "${1:-}" in
        java|gradle)
            local dir="${SDKMAN_DIR:-$HOME/.sdkman}/candidates/$1"
            if [[ -d "$dir" ]]; then
                ls -1 "$dir"
            else
                printf 'No installed %s versions found.\n' "$1"
            fi
            ;;
        *)
            printf 'Usage: installed {java|gradle}\n' >&2
            return 1
            ;;
    esac
}
