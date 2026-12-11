# Recursive
pbs-recursive() {
  local root_ns="${1:-PVE-BACKUPS}"
  for ns in $(proxmox-backup-client namespace list "$root_ns" --output-format json | jq -r '.. | .ns? // empty'); do
    echo "=== Namespace: $ns ==="
    proxmox-backup-client snapshot list --ns "$ns"
  done
}

# Autocomplite
_pbs_recursive_completion() {
  local -a namespaces
  namespaces=(${(f)"$(proxmox-backup-client namespace list --output-format json 2>/dev/null | jq -r '.. | .ns? // empty')"})
    
  _describe 'namespaces' namespaces
}

# Add complite
compdef _pbs_recursive_completion pbs-recursive
