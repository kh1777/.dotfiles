for file in ~/.config/zsh/*.zsh; do
  [[ -r "$file" ]] && source "$file"
done











# GCMS Sideloader
. "$HOME/.gcms-sideloader/bin/init-sideloader.sh"
