# Misc.
export API=http://localhost:8080/api/v1
export WORKSPACE="/home/u341529/Codex_0_1_5/Workspace"
export WORKTREE="$WORKSPACE/.herdr/worktrees"
export LAB="$WORKSPACE/work-lab"
export DOWNLOADS="$WINHOME/Downloads"

# Certificates
export CA_CERTS="$WORKSPACE/projects/ca-toolkit/certs"

# Editors
export EDITOR=nvim
export VISUAL=nvim

# Host-specific locations
export NVM_DIR="$HOME/.nvm"
export SDKMAN_DIR="$HOME/.sdkman"

# Ghostty
export GHOSTTY_SHELL_FEATURES="title,sudo"

# Deduplicate PATH
typeset -U path PATH

for dir in \
    "$HOME/.local/bin" \
    "$HOME/bin" \
    "$HOME/go/bin" \
    "/usr/local/bin" \
    "/usr/local/go/bin"
do
    [[ -d "$dir" ]] && path=("$dir" $path)
done

for dir in \
    "$HOME/neovim/bin" \
    "$HOME/local/nvim/bin" \
    "$HOME/opt/neovim/bin"
do
    [[ -d "$dir" ]] && path=("$dir" $path) && break
done

export BUN_INSTALL="$HOME/.bun"
[[ -d "$BUN_INSTALL/bin" ]] && path=("$BUN_INSTALL/bin" $path)

export PATH
