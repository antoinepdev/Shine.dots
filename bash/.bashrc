[[ $- != *i* ]] && return # don't load config in non-interactive shells (ssh, scripts)

# Load shell modules in this order. Each one is optional, so a missing module is skipped.
# - paths before tools: `command -v` needs PATH already set
# - local last: lets ~/.bashrc.local override the rest
for _module in paths aliases tools local; do
  _file="$HOME/.config/bash/$_module.sh"
  [ -r "$_file" ] && . "$_file"
done
unset _module _file
