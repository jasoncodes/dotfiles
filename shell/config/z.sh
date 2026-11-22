_Z_CMD=j

_z_exclude_file="${XDG_CONFIG_HOME:-$HOME/.config}/z/exclude-dirs.txt"
if [ -f "$_z_exclude_file" ]; then
  while IFS= read -r _z_exclude_dir || [ -n "$_z_exclude_dir" ]; do
    case "$_z_exclude_dir" in
      ''|\#*) continue ;;
      '~/'*) _z_exclude_dir="$HOME/${_z_exclude_dir#\~/}" ;;
    esac
    _Z_EXCLUDE_DIRS+=("$_z_exclude_dir")
  done < "$_z_exclude_file"
fi
unset _z_exclude_file _z_exclude_dir
