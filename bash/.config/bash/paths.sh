# Entorno y PATH base
export PATH="$HOME/.local/bin:$HOME/.local/share/npm/bin:$PATH"
export NODE_OPTIONS="--dns-result-order=ipv4first"

# Rust (just if is installed)
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

# Bun (only if exists)
if [ -d "$HOME/.bun" ]; then
  export BUN_INSTALL="$HOME/.bun"
  export PATH="$BUN_INSTALL/bin:$PATH"
fi
[ -d "$HOME/.cache/.bun/bin" ] && export PATH="$HOME/.cache/.bun/bin:$PATH"

# Node (nvm)
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && . "$NVM_DIR/bash_completion"

# --- opencode ---
[ -d "$HOME/.opencode/bin" ] && export PATH="$HOME/.opencode/bin:$PATH"
