#!/usr/bin/env bash
set -euo pipefail
umask 022

archive_url="${CSCI476_ARCHIVE_URL:-https://msu.github.io/csci476-www/csci476-site.tar.gz}"
: "${CSCI476_DEST_DIR:?Set CSCI476_DEST_DIR to the server directory for /revelle/csci476}"
dest="$CSCI476_DEST_DIR"

case "$dest" in
  /*/www/csci476) ;;
  *) echo "Destination must be an absolute path ending in /www/csci476" >&2; exit 64 ;;
esac
if [[ -L "$dest" || ( -e "$dest" && ! -d "$dest" ) ]]; then
  echo "Expected a directory at $dest" >&2
  exit 64
fi

parent="$(cd -- "$(dirname -- "$dest")" && pwd -P)"
lock="$parent/.csci476.deploy.lock"
if ! mkdir -- "$lock"; then
  echo "Cannot acquire deployment lock at $lock" >&2
  exit 1
fi

work=""
backup=""
cleanup() {
  if [[ -n "$backup" && -d "$backup/site" && ! -e "$dest" ]]; then
    if ! mv -- "$backup/site" "$dest"; then
      echo "Restore the previous site from $backup/site" >&2
      backup=""
    fi
  fi
  if [[ -n "$backup" ]]; then
    rm -rf -- "$backup"
  fi
  if [[ -n "$work" ]]; then
    rm -rf -- "$work"
  fi
  rmdir -- "$lock"
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

work="$(mktemp -d "$parent/.csci476.download.XXXXXX")"
fetch() {
  curl -fsSL --proto '=https' --proto-redir '=https' \
    --retry 3 --connect-timeout 15 --max-time 180 "$1" -o "$2"
}

fetch "${archive_url%/*}/deploy-version.txt" "$work/deploy-version.txt"
version="$(< "$work/deploy-version.txt")"
if [[ ! "$version" =~ ^[0-9a-f]{40}$ ]]; then
  echo "Invalid GitHub Pages deployment version" >&2
  exit 65
fi
if cmp -s "$work/deploy-version.txt" "$dest/deploy-version.txt"; then
  echo "CSCI 476 mirror is already current"
  exit 0
fi

fetch "$archive_url" "$work/csci476-site.tar.gz"
fetch "$archive_url.sha256" "$work/csci476-site.tar.gz.sha256"
(
  cd "$work"
  read -r expected _ < csci476-site.tar.gz.sha256
  [[ "$expected" =~ ^[0-9a-f]{64}$ ]]
  actual="$(sha256sum csci476-site.tar.gz)"
  [[ "${actual%% *}" == "$expected" ]] || {
    echo "Site archive checksum mismatch" >&2
    exit 65
  }
)

# A MkDocs site needs only directories and regular files.
tar -tvzf "$work/csci476-site.tar.gz" | awk 'substr($0, 1, 1) !~ /^[-d]$/ { bad = 1 } END { exit bad }'
tar -tzf "$work/csci476-site.tar.gz" > "$work/members.txt"
while IFS= read -r member; do
  case "$member" in
    /*|..|../*|*/../*|*/..) echo "Unsafe path in site archive" >&2; exit 65 ;;
  esac
done < "$work/members.txt"

mkdir "$work/site"
tar -xzf "$work/csci476-site.tar.gz" -C "$work/site"
if [[ ! -f "$work/site/index.html" ]] || \
   ! cmp -s "$work/deploy-version.txt" "$work/site/deploy-version.txt"; then
  echo "The downloaded site is incomplete or Pages changed during the download" >&2
  exit 65
fi
chmod -R a+rX "$work/site"

if [[ -d "$dest" ]]; then
  backup="$(mktemp -d "$parent/.csci476.previous.XXXXXX")"
  mv -- "$dest" "$backup/site"
fi
mv -- "$work/site" "$dest"
echo "Deployed CSCI 476 version $version"
