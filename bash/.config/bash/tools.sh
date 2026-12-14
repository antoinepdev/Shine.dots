# Integraciones de herramientas (solo si están instaladas)

# Prompt
command -v starship >/dev/null 2>&1 && eval "$(starship init bash)"

# Navegación rápida de directorios
command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init bash)"
