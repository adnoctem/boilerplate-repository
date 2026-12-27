# shellcheck shell=bash
# Load libsh. Scripts and the Makefile source this file and nobody runs it, so
# it has no shebang and is not executable.
#
# Resolve one physical release so a concurrent update cannot mix modules.
LIBSH_EXPECTED_VERSION=0.9.0
if [[ -z ${LIBSH_DIR:-} || ! -r $LIBSH_DIR/lib.sh ]]; then
  printf 'Set LIBSH_DIR to the directory containing lib.sh from libsh %s.\n' "$LIBSH_EXPECTED_VERSION" >&2
  exit 1
fi
# shellcheck source=/dev/null
if ! LIB_DIR=$(CDPATH='' cd -P -- "$LIBSH_DIR" && pwd) || ! source "$LIB_DIR/lib.sh"; then
  printf 'Could not load libsh %s from %s.\n' "$LIBSH_EXPECTED_VERSION" "$LIBSH_DIR" >&2
  exit 1
fi

#######################################
# Stop before work begins if a required function is absent.
# Globals:
#   LIB_DIR, LIBSH_EXPECTED_VERSION (read)
# Arguments:
#   1+ - Function names used by this script
# Outputs:
#   Missing function and expected release to stderr.
# Returns:
#   0 on success. Exits 1 for a missing function.
#######################################
function libsh::require() {
  local required
  for required in "$@"; do
    if ! declare -F -- "$required" >/dev/null; then
      printf 'Missing %s in %s. Install libsh %s.\n' "$required" "$LIB_DIR" "$LIBSH_EXPECTED_VERSION" >&2
      exit 1
    fi
  done
}
