
# Path management (prepend user bins safely)
path=(
  "$HOME/bin"
  "$HOME/.local/bin"
  $path
)
export PATH
