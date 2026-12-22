#!/usr/bin/env bash
# Links dotfiles from this repository into $HOME. Safe to re-run: existing
# correct links are left alone, and any real file in the way is reported,
# never overwritten.
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

LINKS=(
  .gitconfig
  .gitignore
  .npmrc
  .p10k.zsh
  .tigrc
  .tmux.conf
  .vimrc
  .zshrc
  .aws/config
  .config/bat
  .local/share/devbox/global/default/devbox.json
  .local/share/devbox/global/default/devbox.lock
  .oh-my-zsh/custom/cliproxyapi.zsh
)

failed=0
for path in "${LINKS[@]}"; do
  src="$DOTFILES/$path"
  dst="$HOME/$path"
  parent="$(dirname "$dst")"

  if [ "$dst" -ef "$src" ]; then
    echo "ok      $path"
    continue
  fi
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    echo "blocked $path (something else is already there; move it away and re-run)" >&2
    failed=1
    continue
  fi
  if [ ! -d "$parent" ]; then
    # oh-my-zsh's installer refuses to run when ~/.oh-my-zsh already exists,
    # so never create it here.
    case "$path" in
      .oh-my-zsh/*)
        echo "skipped $path (install oh-my-zsh first, then re-run)" >&2
        failed=1
        continue
        ;;
    esac
    mkdir -p "$parent"
  fi
  ln -s "$src" "$dst"
  echo "linked  $path"
done

exit "$failed"
