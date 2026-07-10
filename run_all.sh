#!/bin/bash

set -euo pipefail

print_usage() {
  cat <<'EOF'
Usage: ./run_all.sh [-u USERNAME] [-p PASSWORD] [-h HOST] [-P PORT]

Runs the MySQL setup scripts defined in setup.sql.

Options:
  -u USERNAME   MySQL username (default: current user)
  -p PASSWORD   MySQL password
  -h HOST       MySQL host (default: localhost)
  -P PORT       MySQL port (default: 3306)
  --help        Show this help message
EOF
}

if ! command -v mysql >/dev/null 2>&1; then
  echo "Error: mysql command not found. Install MySQL client and retry." >&2
  exit 1
fi

MYSQL_USER=""
MYSQL_PASSWORD=""
MYSQL_HOST="localhost"
MYSQL_PORT="3306"

while [[ $# -gt 0 ]]; do
  case "$1" in
    -u)
      MYSQL_USER="$2"
      shift 2
      ;;
    -p)
      MYSQL_PASSWORD="$2"
      shift 2
      ;;
    -h)
      MYSQL_HOST="$2"
      shift 2
      ;;
    -P)
      MYSQL_PORT="$2"
      shift 2
      ;;
    --help)
      print_usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      print_usage
      exit 1
      ;;
  esac
done

MYSQL_CMD=(mysql)
if [ -n "$MYSQL_USER" ]; then
  MYSQL_CMD+=("-u" "$MYSQL_USER")
fi
if [ -n "$MYSQL_PASSWORD" ]; then
  MYSQL_CMD+=("-p$MYSQL_PASSWORD")
fi
MYSQL_CMD+=("-h" "$MYSQL_HOST" "-P" "$MYSQL_PORT")

if [ ! -f setup.sql ]; then
  echo "Error: setup.sql not found in current folder." >&2
  exit 1
fi

"${MYSQL_CMD[@]}" < setup.sql
