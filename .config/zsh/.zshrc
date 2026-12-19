# Keep startup dependencies explicit: bootstrap first, CA overrides last.
#for file in \
#  ~/.config/zsh/devtools.zsh \
#  ~/.config/zsh/aliases.zsh \
#  ~/.config/zsh/completions.zsh \
#  ~/.config/zsh/env.zsh \
#  ~/.config/zsh/functions.zsh \
#  ~/.config/zsh/history.zsh \
#  ~/.config/zsh/keybinds.zsh \
#  ~/.config/zsh/prompt.zsh \
#  ~/.config/zsh/tools.zsh \
#  ~/.config/zsh/wsl.zsh \
#  ~/.config/zsh/certificates.zsh \
#  ~/.config/zsh/codex.zsh
#do
#  [[ -r "$file" ]] && source "$file"
#done

for file in ~/.config/zsh/*.zsh; do
  [[ -r "$file" ]] && source "$file"
done

# GCMS Sideloader
. "$HOME/.gcms-sideloader/bin/init-sideloader.sh"
