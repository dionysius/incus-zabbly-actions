#!/bin/sh
# Run the real virtiofsd without empty forbid-guest ranges (count 0).
for arg; do
  shift
  case "$arg" in
    --translate-?id=forbid-guest:*:0) ;;
    *) set -- "$@" "$arg" ;;
  esac
done
exec /opt/incus/bin/virtiofsd.real "$@"
